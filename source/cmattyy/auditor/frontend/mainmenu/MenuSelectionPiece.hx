package cmattyy.auditor.frontend.mainmenu;

import flixel.math.FlxMath;

class MenuSelectionPiece extends Sprite
{
	public var parent(default, null):MenuState;
	public var targetY(default, null):Null<Float> = 0;

	override public function new(parent:MenuState)
	{
		super();

		makeGraphicOptimized(8, 48, 0xFFFFF987);

		this.parent = parent;
	}

	public function updatePiece()
	{
		if (parent == null)
			return;

		final text = parent?.optionsTextGroup?.members[parent.selection];
		targetY = (text?.y ?? 0) - text.height + height * 0.5;
	}

	override function update(elapsed:Float)
	{
		super.update(elapsed);

		if (targetY != null)
			y = FlxMath.lerp(this.y, targetY, 0.2);
	}
}
