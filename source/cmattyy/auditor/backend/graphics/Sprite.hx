package cmattyy.auditor.backend.graphics;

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

	override function loadGraphic(graphic:FlxGraphicAsset, animated:Bool = false, frameWidth:Int = 0, frameHeight:Int = 0, unique:Bool = false,
			?key:String):Sprite
		return cast super.loadGraphic(graphic, animated, frameWidth, frameHeight, unique, key);

	override function makeGraphic(width:Int, height:Int, color:FlxColor = FlxColor.WHITE, unique:Bool = false, ?key:String):Sprite
	{
		return cast super.makeGraphic(width, height, color, unique, key);
	}
}
