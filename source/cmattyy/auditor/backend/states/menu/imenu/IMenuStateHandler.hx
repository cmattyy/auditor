package cmattyy.auditor.backend.states.menu.imenu;

import flixel.group.FlxSpriteGroup.FlxTypedSpriteGroup;

class IMenuStateHandler
{
	public var menu:IMenuState;

	public var controls(get, never):Controls;

	function get_controls():Controls return Controls.instance;

	public function new(menu:IMenuState)
	{
		this.menu = menu;
	}

	public function setup(sub:NBool = false)
	{
		if (menu == null) return;

		menu.params ??= {orientation: null};

		menu.params.orientation ??= VERTICAL;

		menu.params.menuCam ??= {};
		menu.params.menuCam.enabled ??= false;

		menu.params.optionText ??= {};
		menu.params.optionText.size ??= 24;
		menu.params.optionText.xOffset ??= 32;
		menu.params.optionText.yOffset ??= Game.dimensionMultiplication(Height, 0.5);
		menu.params.optionText.selectionDependentAlpha ??= false;
		menu.params.optionText.selectable ??= true;

		menu.params.selection ??= {};
		menu.params.selection.shift ??= {};
		menu.params.selection.shift.enabled ??= false;
		menu.params.selection.shift.amount ??= 2;

		menu.params.selectionPiece ??= {};

		menu.params.selectionPiece.width ??= 8;
		menu.params.selectionPiece.height ??= 48;

		final orientationMult = ((menu.params?.orientation == HORIZONTAL) ? -1 : 1);
		menu.params.selectionPiece.xOffset ??= 12 * orientationMult;

		menu.params.selectionPiece.yOffset ??= 0;

		menu.params.sounds ??= {};
		menu.params.sounds.enabled ??= true;

		menu.params.sounds.confirmSoundEnabled ??= true;
		menu.params.sounds.selectSoundEnabled ??= true;

		if (menu.params.sounds.confirmSoundEnabled) menu.params.sounds.confirmSoundData ??=
			{
				filename: 'UI_confirm'.uiSoundPath().audioExt(),
			};

		if (menu.params.sounds.selectSoundEnabled) menu.params.sounds.selectSoundData ??=
			{
				filename: 'UI_select'.uiSoundPath().audioExt(),
			};

		if (menu.params?.menuCam?.enabled)
		{
			if (menu.menuCam == null) FlxG.cameras.add(menu.menuCam = new FlxCamera(), false);
			if (menu.menuCamFollow == null) menu.menuCamFollow = new FlxObject();

			menu.menuCam.follow(menu.menuCamFollow, LOCKON, menu?.params?.menuCam?.lerp ?? 0.1);
			menu.menuCam.bgColor.alpha = 0;

			final dimensions = Game.dimensionMultiplications(0.5);
			menu.menuCamFollow.setPosition(dimensions[0], dimensions[1]);
		}

		if (menu.optionsTextGroup == null || !menu.optionsTextGroup?.exists) menu.optionsTextGroup = new FlxTypedSpriteGroup<MenuText>();

		menu.refreshOptions();

		menu.updateUI();

		if (menu.menuCam != null && menu.params?.menuCam?.enabled) menu.menuCam.snapToTarget();
	}

	public function refreshOptions()
	{
		if (menu == null) return;

		if (menu.optionsTextGroup != null) for (text in menu.optionsTextGroup)
		{
			menu.optionsTextGroup.remove(text);
			text.destroy();
			text = null;
		}

		menu.optionsTextGroup.clear();

		if (menu.options != null)
		{
			var offset = 0;

			for (i => option in menu.options)
			{
				if (option == null)
				{
					offset++;
					continue;
				}

				var optionText = new MenuText(menu, option, i - offset, menu.params?.optionText?.size ?? 24);
				menu.optionsTextGroup.add(optionText);

				optionText.xOffset = menu.params?.optionText?.xOffset;
				optionText.yOffset = menu.params?.optionText?.yOffset;
			}
		}

		if (menu.options.length > 0)
		{
			if (menu.selectionPiece == null || !menu.selectionPiece?.exists)
			{
				menu.selectionPiece = new MenuSelectionPiece(menu);

				menu.selectionPiece.x = -menu.selectionPiece.width * 2;
				menu.selectionPiece.y = -menu.selectionPiece.height * 2;
			}

			menu.selectionPiece.pieceWidth = menu.params?.selectionPiece?.width;
			menu.selectionPiece.pieceHeight = menu.params?.selectionPiece?.height;

			menu.selectionPiece.xOffset = menu.params?.selectionPiece?.xOffset;
			menu.selectionPiece.yOffset = menu.params?.selectionPiece?.yOffset;

			menu.updateUI();

			if (menu.params?.orientation == HORIZONTAL) menu.selectionPiece.snapTo(X);

			if (menu.params?.orientation == VERTICAL) menu.selectionPiece.snapTo(Y);
		}
		else
		{
			if (menu.selectionPiece != null && menu.selectionPiece?.exists)
			{
				if (menu.params?.orientation == HORIZONTAL) menu.selectionPiece.xOffset = -menu.selectionPiece.width * 2;

				if (menu.params?.orientation == VERTICAL) menu.selectionPiece.yOffset = -menu.selectionPiece.height * 2;
			}
		}

		if (menu.selectionPiece != null) menu.selectionPiece.visible = menu.options.length != 0
			&& (menu?.params?.optionText?.selectable ?? true);
	}

	public function changeSelection(amount:NInt)
	{
		if (menu == null) return;

		menu.selection += amount;

		final max = (menu.optionsTextGroup?.members?.length ?? 1) - 1;

		if (menu.selection < 0) menu.selection = max;
		if (menu.selection > max) menu.selection = 0;

		menu.updateUI();

		if (menu.params?.sounds?.enabled && menu.params?.sounds?.selectSoundEnabled) SoundManager.playSound(menu.params?.sounds?.selectSoundData);
	}

	public function updateUI()
	{
		if (menu == null) return;

		if (menu.optionsTextGroup != null)
		{
			for (optionText in menu.optionsTextGroup) if (optionText != null) optionText.updateText(); // camera updated in here

			if (menu.params?.menuCam?.enabled && menu.menuCam != null) menu.optionsTextGroup.cameras = [menu.menuCam];
		}

		if (menu.selectionPiece != null)
		{
			menu.selectionPiece.updatePiece();

			if (menu.params?.menuCam?.enabled && menu.menuCam != null) menu.selectionPiece.cameras = [menu.menuCam];
		}
	}

	public var selectionAmount(get, null):Int;

	function get_selectionAmount():Int
	{
		if (menu != null
			&& menu.params?.selection?.shift?.enabled
			&& FlxG.keys.pressed.SHIFT) return menu.params?.selection?.shift?.amount ?? 1;

		return 1;
	}

	public function handleControls()
	{
		if (menu.drawCount < 1) return;

		if (menu.params?.optionText?.selectable ?? true)
		{
			if (menu.params?.orientation == VERTICAL)
			{
				if (controls.justReleased.UP) menu.changeSelection(-selectionAmount);

				if (controls.justReleased.DOWN) menu.changeSelection(selectionAmount);
			}

			if (menu.params?.orientation == HORIZONTAL)
			{
				if (controls.justReleased.LEFT) menu.changeSelection(-selectionAmount);

				if (controls.justReleased.RIGHT) menu.changeSelection(selectionAmount);
			}
		}

		if (controls.justReleased.ACCEPT)
		{
			if (menu.params?.sounds?.enabled
				&& menu.params?.sounds?.confirmSoundEnabled) SoundManager.playPersistingSound(menu.params?.sounds?.confirmSoundData);

			menu.acceptSelection();
		}

		if (controls.justReleased.LEAVE) menu.leave();
	}

	public function destroy()
	{
		if (menu.menuCam != null && menu.menuCam.exists && FlxG.cameras.list.indexOf(menu.menuCam) > -1) FlxG.cameras.remove(menu.menuCam);
	}
}
