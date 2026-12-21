package cmattyy.auditor.backend.states.menu;

import flixel.util.FlxColor;
import flixel.text.FlxText;

class MenuText extends FlxText
{
	public var parent(default, null):MenuState;

	public var xOffset:Float = 0;
	public var yOffset:Float = 0;

	override public function new(parent:MenuState, text:String, id:Int, ?size:Null<Int> = 24)
	{
		super(0, 0, 0, text, size ?? 24);

		this.ID = id;
		this.parent = parent;
	}

	public function updateText()
	{
		if (parent == null)
			return;

		color = ((parent.selection == this.ID) ? FlxColor.YELLOW : FlxColor.WHITE);

		x = xOffset;
		y = yOffset;

		if (parent.orientation == VERTICAL)
			y += ((this.height * 2) * this.ID);
		else
		{
			final lastMember = parent?.optionsTextGroup?.members[this.ID - 1];

			if (lastMember != null)
				x += lastMember.x + lastMember.width + (lastMember.width * 0.25);
		}
	}
}
