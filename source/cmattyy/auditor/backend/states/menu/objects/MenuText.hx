package cmattyy.auditor.backend.states.menu.objects;

import flixel.util.FlxColor;
import flixel.text.FlxText;

class MenuText extends FlxText
{
	public var menu:IMenuState;

	public var xOffset:NFloat = 0;
	public var yOffset:NFloat = 0;

	override public function new(menu:IMenuState, text:String, id:NInt, ?size:NInt = 24)
	{
		super(0, 0, 0, text, size ?? 24);

		this.ID = id;
		this.menu = menu;
	}

	public function selected()
	{
		if (menu == null) return false;

		return menu.selection == this.ID;
	}

	public function updateText()
	{
		if (menu == null) return;

		color = ((selected()) ? FlxColor.YELLOW : FlxColor.WHITE);

		x = xOffset;
		y = yOffset;

		if (menu.params?.orientation == VERTICAL) y += ((this.height * 2) * this.ID);
		else
		{
			final lastMember = menu?.optionsTextGroup?.members[this.ID - 1];

			if (lastMember != null) x += lastMember.x + lastMember.width + (lastMember.width * 0.25);
		}

		if (menu.params?.optionText?.selectionDependentAlpha) alpha = 1 - Math.abs((menu?.selection - ID) / menu?.options?.length);

		fieldWidth = FlxG.width - size * 2;

		if (!selected()) return;

		if (menu.menuCamFollow != null && menu.params?.menuCam?.enabled)
		{
			if (menu.params?.orientation == VERTICAL) menu.menuCamFollow.y = yOffset + y - size;
			if (menu.params?.orientation == HORIZONTAL) menu.menuCamFollow.x = xOffset + x - size;
		}
	}
}
