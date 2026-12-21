package cmattyy.auditor.backend.states.menu;

import flixel.math.FlxMath;

class MenuSelectionPiece extends Sprite
{
	public var parent(default, null):MenuState;

	public var targetX(default, null):Null<Float> = 0;
	public var targetY(default, null):Null<Float> = 0;

	public var xOffset:Float = 0;
	public var yOffset:Float = 0;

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

		if (parent.orientation == VERTICAL)
		{
			targetX = xOffset;
			targetY = yOffset + (text?.y ?? 0) - text.height + height * 0.5;
		}

		if (parent.orientation == HORIZONTAL)
		{
			targetX = xOffset + (text?.x ?? 0) - width * 0.5;
			targetY = yOffset + (text?.y ?? 0) - text.height + height * 0.5;
		}
	}

	override function update(elapsed:Float)
	{
		super.update(elapsed);

		if (targetX != null)
			x = FlxMath.lerp(this.x, targetX, 0.2);

		if (targetY != null)
			y = FlxMath.lerp(this.y, targetY, 0.2);
	}
}
