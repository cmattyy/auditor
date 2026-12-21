package cmattyy.auditor.frontend.mainmenu;

import flixel.util.FlxColor;
import flixel.text.FlxText;

class MenuText extends FlxText
{
	public var parent(default, null):MenuState;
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
        y = yOffset + ((this.height * 2) * this.ID);
	}
}
