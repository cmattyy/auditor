package cmattyy.auditor.backend.states.menu.objects;

import flixel.util.FlxAxes;
import flixel.math.FlxMath;

class MenuSelectionPiece extends Sprite
{
	public var menu:IMenuState;

	public var targetX:NFloat = 0;
	public var targetY:NFloat = 0;

	public var pieceWidth:NInt = 8;
	public var pieceHeight:NInt = 48;

	public var xOffset:NFloat = 0;
	public var yOffset:NFloat = 0;

	override public function new(menu:IMenuState)
	{
		super();

		makeGraphicOptimized(1, 1, 0xFFFFF987);

		this.menu = menu;
	}

	public function updatePiece()
	{
		setGraphicSize(pieceWidth ?? 8, pieceHeight ?? 48);
		updateHitbox();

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
