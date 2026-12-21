package cmattyy.auditor.backend.states.menu;

class IMenuStateHandler
{
	public var menu(default, null):IMenuState;

	public var controls(get, never):Controls;

	function get_controls():Controls
		return Controls.instance;

	public function new(menu:IMenuState)
	{
		this.menu = menu;
	}

	public function setup(sub:Bool = false)
	{
		if (menu == null)
			return;

		final menutype = ((sub) ? 'Submenu' : 'Menu');

		trace('$menutype Orientation: ${menu.orientation}');
		trace('$menutype Options: ${menu.options}');

		if (menu.menuCamEnabled)
		{
			FlxG.cameras.add(menu.menuCam = new FlxCamera(), false);
			menu.menuCam.follow(menu.menuCamFollow = new FlxObject(), LOCKON, 0.1);
			menu.menuCam.bgColor.alpha = 0;

			if (menu.orientation == VERTICAL)
				menu.menuCamFollow.x = FlxG.width * 0.5;
			if (menu.orientation == HORIZONTAL)
				menu.menuCamFollow.y = FlxG.height * 0.5;
		}

		for (i => option in menu.options)
		{
			var optionText = new MenuText(menu, option, i);
			menu.optionsTextGroup.add(optionText);

			optionText.xOffset = 32;
			optionText.yOffset = FlxG.height * 0.5;
		}

		menu.selectionPiece = new MenuSelectionPiece(menu);

		menu.selectionPiece.xOffset = 12 * ((menu.orientation == HORIZONTAL) ? -1 : 1);

		menu.selectionPiece.x = -menu.selectionPiece.width * 2;
		menu.selectionPiece.y = -menu.selectionPiece.height * 2;

		menu.updateUI();

		if (menu.orientation == HORIZONTAL)
			menu.selectionPiece.snapTo(X);

		if (menu.orientation == VERTICAL)
			menu.selectionPiece.snapTo(Y);

		if (menu.menuCam != null && menu.menuCamEnabled)
			menu.menuCam.snapToTarget();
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

			if (menu.menuCamEnabled && menu.menuCam != null)
				menu.optionsTextGroup.cameras = [menu.menuCam];
		}

		if (menu.selectionPiece != null)
		{
			menu.selectionPiece.updatePiece();

			if (menu.menuCamEnabled && menu.menuCam != null)
				menu.selectionPiece.cameras = [menu.menuCam];
		}
	}

	public function handleControls()
	{
		if (menu.orientation == VERTICAL)
		{
			if (controls.justReleased.UP)
				menu.changeSelection(-1);

			if (controls.justReleased.DOWN)
				menu.changeSelection(1);
		}

		if (menu.orientation == HORIZONTAL)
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
		if (menu.menuCam != null)
			FlxG.cameras.remove(menu.menuCam);
	}
}
