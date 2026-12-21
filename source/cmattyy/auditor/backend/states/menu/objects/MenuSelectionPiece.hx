package cmattyy.auditor.backend.states.menu.objects;

import flixel.util.FlxAxes;
import flixel.math.FlxMath;

class MenuSelectionPiece extends Sprite
{
	public var menu(default, null):IMenuState;

	public var targetX(default, null):Null<Float> = 0;
	public var targetY(default, null):Null<Float> = 0;

	public var xOffset:Float = 0;
	public var yOffset:Float = 0;

	override public function new(menu:IMenuState)
	{
		super();

		makeGraphicOptimized(8, 48, 0xFFFFF987);

		this.menu = menu;
	}

	public function updatePiece()
	{
		if (menu == null)
			return;

		final text = menu?.optionsTextGroup?.members[menu.selection];

		if (text != null)
		{
			targetX = xOffset;
			targetY = yOffset;

			if (menu.params?.orientation == HORIZONTAL)
				targetX += text.x - (width * 0.5);

			targetY += text.y - text.height + (height * 0.5);
		}
	}

	public function snapTo(axes:FlxAxes)
	{
		if (axes.x)
			x = targetX;

		if (axes.y)
			y = targetY;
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
