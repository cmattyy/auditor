package cmattyy.auditor.backend.states.menu.interfce;

import flixel.group.FlxSpriteGroup.FlxTypedSpriteGroup;

class IMenuStateHandler
{
	public var initalized(default, null):Bool;

	public var menu(default, null):IMenuState;

	public var controls(get, never):Controls;

	function get_controls():Controls
		return Controls.instance;

	public function new(menu:IMenuState)
	{
		this.menu = menu;
		this.initalized = false;
	}

	public function setup(sub:Bool = false)
	{
		if (menu == null)
			return;

		if (!this.initalized)
		{
			var menutype = ((sub) ? 'Submenu' : 'Menu');

			FlxG.log.add('$menutype Params: ${menu.params}');
			FlxG.log.add('$menutype Options: ${menu.options}');
		}

		menu.params ??= {orientation: null};

		menu.params.orientation ??= VERTICAL;

		menu.params.menuCam ??= {};
		menu.params.menuCam.enabled ??= false;

		menu.params.optionText ??= {};
		menu.params.optionText.xOffset ??= null;
		menu.params.optionText.yOffset ??= null;

		menu.params.selectionPiece ??= {};
		menu.params.selectionPiece.xOffset ??= null;
		menu.params.selectionPiece.yOffset ??= null;

		if (menu.params?.menuCam?.enabled)
		{
			if (menu.menuCam == null)
				FlxG.cameras.add(menu.menuCam = new FlxCamera(), false);
			if (menu.menuCamFollow == null)
				menu.menuCamFollow = new FlxObject();

			menu.menuCam.follow(menu.menuCamFollow, LOCKON, 0.1);
			menu.menuCam.bgColor.alpha = 0;

			final dimensions = Game.dimensionMultiplications(0.5);
			if (menu.params?.orientation == VERTICAL)
				menu.menuCamFollow.x = dimensions[0];
			if (menu.params?.orientation == HORIZONTAL)
				menu.menuCamFollow.y = dimensions[1];
		}

		if (menu.optionsTextGroup == null || !menu.optionsTextGroup?.exists)
			menu.optionsTextGroup = new FlxTypedSpriteGroup<MenuText>();

		menu.refreshOptions();

		menu.updateUI();

		if (menu.menuCam != null && menu.params?.menuCam?.enabled)
			menu.menuCam.snapToTarget();

		this.initalized = true;
	}

	public function refreshOptions()
	{
		if (menu == null)
			return;

		if (menu.optionsTextGroup != null)
			for (text in menu.optionsTextGroup)
			{
				menu.optionsTextGroup.remove(text);
				text.destroy();
				text = null;
			}

		menu.optionsTextGroup.clear();

		if (menu.options != null)
			for (i => option in menu.options)
			{
				var optionText = new MenuText(menu, option, i);
				menu.optionsTextGroup.add(optionText);

				optionText.xOffset = menu.params?.optionText?.xOffset ?? 32;
				optionText.yOffset = menu.params?.optionText?.yOffset ?? Game.dimensionMultiplication(Height, 0.5);
			}

		if (menu.options.length > 0)
		{
			if (menu.selectionPiece == null || !menu.selectionPiece?.exists)
			{
				menu.selectionPiece = new MenuSelectionPiece(menu);

				menu.selectionPiece.x = -menu.selectionPiece.width * 2;
				menu.selectionPiece.y = -menu.selectionPiece.height * 2;
			}

			final orientationMult = ((menu.params?.orientation == HORIZONTAL) ? -1 : 1);
			menu.selectionPiece.xOffset = menu.params?.selectionPiece?.xOffset ?? 12 * orientationMult;
			menu.selectionPiece.yOffset = menu.params?.selectionPiece?.yOffset ?? 0;

			menu.updateUI();

			if (menu.params?.orientation == HORIZONTAL)
				menu.selectionPiece.snapTo(X);

			if (menu.params?.orientation == VERTICAL)
				menu.selectionPiece.snapTo(Y);
		}
		else
		{
			if (menu.selectionPiece != null && menu.selectionPiece?.exists)
			{
				if (menu.params?.orientation == HORIZONTAL)
					menu.selectionPiece.xOffset = -menu.selectionPiece.width * 2;

				if (menu.params?.orientation == VERTICAL)
					menu.selectionPiece.yOffset = -menu.selectionPiece.height * 2;
			}
		}
	}

	public function changeSelection(amount:Int)
	{
		if (menu == null)
			return;

		menu.selection += amount;

		final max = (menu.optionsTextGroup?.members?.length ?? 1) - 1;

		if (menu.selection < 0)
			menu.selection = max;
		if (menu.selection > max)
			menu.selection = 0;

		menu.updateUI();
	}

	public function updateUI()
	{
		if (menu == null)
			return;

		if (menu.optionsTextGroup != null)
		{
			for (optionText in menu.optionsTextGroup)
				if (optionText != null)
					optionText.updateText(); // camera updated in here

			if (menu.params?.menuCam?.enabled && menu.menuCam != null)
				menu.optionsTextGroup.cameras = [menu.menuCam];
		}

		if (menu.selectionPiece != null)
		{
			menu.selectionPiece.updatePiece();

			if (menu.params?.menuCam?.enabled && menu.menuCam != null)
				menu.selectionPiece.cameras = [menu.menuCam];
		}
	}

	public function handleControls()
	{
		if (menu.params?.orientation == VERTICAL)
		{
			if (controls.justReleased.UP)
				menu.changeSelection(-1);

			if (controls.justReleased.DOWN)
				menu.changeSelection(1);
		}

		if (menu.params?.orientation == HORIZONTAL)
		{
			if (controls.justReleased.LEFT)
				menu.changeSelection(-1);

			if (controls.justReleased.RIGHT)
				menu.changeSelection(1);
		}

		if (controls.justReleased.ACCEPT)
			menu.acceptSelection();

		if (controls.justReleased.LEAVE)
			menu.leave();
	}

	public function destroy()
	{
		if (menu.menuCam != null && menu.menuCam.exists && FlxG.cameras.list.indexOf(menu.menuCam) > -1)
			FlxG.cameras.remove(menu.menuCam);
	}
}
