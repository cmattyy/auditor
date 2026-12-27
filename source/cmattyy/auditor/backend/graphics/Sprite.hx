package cmattyy.auditor.backend.graphics;

import flixel.util.FlxSignal;
import flixel.graphics.FlxGraphic;
import flixel.system.FlxAssets.FlxGraphicAsset;
import flixel.util.FlxColor;

class Sprite extends FlxSprite
{
	public var interactive:NBool = null;
	public var onClick:FlxSignal;

	public function new(x:NFloat = 0.0, y:NFloat = 0.0)
	{
		super(x, y);
	}

	public function makeGraphicOptimized(width:NFloat, height:NFloat, ?colour:FlxColor):Sprite
	{
		makeGraphic(1, 1);

		setGraphicSize(width, height);
		updateHitbox();

		if (colour != null) this.color = colour;

		return this;
	}

	public function applyParams(params:SpriteParams):Sprite
	{
		if (params == null || params.graphic == null) return this;

		loadGraphic(params.graphic);

		interactive = params.interactive;

		if (onClick != null)
		{
			onClick.removeAll();

			if (!interactive)
			{
				onClick.destroy();
				onClick = null;
			}
		}
		else if (interactive) onClick = new FlxSignal();

		if (params.rescale ?? false)
		{
			setGraphicSize(params.newWidth ?? 0, params.newHeight ?? 0);
			updateHitbox();
		}

		setPosition(0, 0);

		if (params.center.valid())
		{
			if (params.center[0] ?? false) screenCenter(X);
			if (params.center[1] ?? false) screenCenter(Y);
		}

		if (params.position.valid())
		{
			x += params.position[0] ?? 0;
			y += params.position[1] ?? 0;
		}

		if (params.scrollFactor.valid())
		{
			scrollFactor.x = params.scrollFactor[0] ?? 1;
			scrollFactor.y = params.scrollFactor[1] ?? 1;
		}

		flipX = params.flipX ?? false;
		flipY = params.flipY ?? false;

		alpha = params.alpha ?? 1;

		return this;
	}

	override function loadGraphic(graphic:FlxGraphicAsset, animated:Bool = false, frameWidth:Int = 0, frameHeight:Int = 0, unique:Bool = false,
			?key:String):Sprite return cast super.loadGraphic(graphic, animated, frameWidth, frameHeight, unique, key);

	override function makeGraphic(width:Int, height:Int, color:FlxColor = FlxColor.WHITE, unique:Bool = false,
			?key:String):Sprite return cast super.makeGraphic(width, height, color, unique, key);

	override function update(elapsed:Float)
	{
		super.update(elapsed);

		if (interactive && onClick != null) interactiveUpdate();
	}

	function interactiveUpdate()
	{
		if (!Game.MOUSE.justReleased || !Game.MOUSE.overlaps(this)) return;

		onClick.dispatch();
	}
}
