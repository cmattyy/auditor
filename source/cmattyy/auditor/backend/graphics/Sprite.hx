package cmattyy.auditor.backend.graphics;

import flixel.graphics.FlxGraphic;
import flixel.system.FlxAssets.FlxGraphicAsset;
import flixel.util.FlxColor;

class Sprite extends FlxSprite
{
	public function new(x:NFloat = 0.0, y:NFloat = 0.0)
	{
		super(x, y);
	}

	public function makeGraphicOptimized(width:NFloat, height:NFloat, ?colour:FlxColor):Sprite
	{
		makeGraphic(1, 1);

		setGraphicSize(width, height);
		updateHitbox();

		if (colour != null)
			this.color = colour;

		return this;
	}

	public function applyParams(params:SpriteParams):Sprite
	{
		if (params == null || params.graphic == null)
			return this;

		loadGraphic(params.graphic);

		if (params?.rescale ?? false)
		{
			setGraphicSize(params?.newWidth ?? 0, params?.newHeight ?? 0);
			updateHitbox();
		}

		if (params.center.valid())
		{
			if (params?.center[0] ?? false)
				screenCenter(X);
			if (params?.center[1] ?? false)
				screenCenter(Y);
		}

		if (params.position.valid())
		{
			x += params?.position[0] ?? 0;
			y += params?.position[1] ?? 0;
		}

		if (params.scrollFactor.valid())
		{
			scrollFactor.x = params?.scrollFactor[0] ?? 1;
			scrollFactor.y = params?.scrollFactor[1] ?? 1;
		}

		flipX = params?.flipX ?? this.flipX;
		flipY = params?.flipY ?? this.flipY;

		alpha = params?.alpha ?? this.alpha;

		return this;
	}

	override function loadGraphic(graphic:FlxGraphicAsset, animated:Bool = false, frameWidth:Int = 0, frameHeight:Int = 0, unique:Bool = false,
			?key:String):Sprite
		return cast super.loadGraphic(graphic, animated, frameWidth, frameHeight, unique, key);

	override function makeGraphic(width:Int, height:Int, color:FlxColor = FlxColor.WHITE, unique:Bool = false, ?key:String):Sprite
		return cast super.makeGraphic(width, height, color, unique, key);
}
