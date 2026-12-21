package cmattyy.auditor.backend.graphics;

import flixel.util.FlxColor;

class Sprite extends FlxSprite
{
	public function new(x:Float = 0.0, y:Float = 0.0)
	{
		super(x, y);
	}

    public function makeGraphicOptimized(width:Float, height:Float, colour:FlxColor):Sprite
    {
        makeGraphic(1,1);

        setGraphicSize(width,height);
        updateHitbox();

        this.color = colour;

        return this;
    }
}
