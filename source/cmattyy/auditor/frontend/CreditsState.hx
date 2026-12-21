package cmattyy.auditor.frontend;

import flixel.text.FlxText;
import flixel.group.FlxSpriteGroup.FlxTypedSpriteGroup;
import lime.utils.Assets;

class CreditsState extends State
{
	var credits:Array<String> = [];
	var creditsText:FlxTypedSpriteGroup<FlxText>;

	public var menuCam(default, null):FlxCamera;
	public var menuCamFollow(default, null):FlxObject;

	override function create()
	{
		super.create();

		credits = Assets.getText('credits'.uiPath().txtExt()).linebreakSplit();

		FlxG.cameras.add(menuCam = new FlxCamera(), false);
		final dimensions = Game.dimensionMultiplications(0.5);
		menuCamFollow = new FlxObject(dimensions[0], dimensions[1]);

		menuCam.follow(menuCamFollow, LOCKON, 0.1);
		menuCam.bgColor.alpha = 0;

		creditsText = new FlxTypedSpriteGroup<FlxText>();
		add(creditsText);
		creditsText.cameras = [menuCam];

		for (i => line in credits)
		{
			if (line.length < 1)
				continue;

			var creditText = new FlxText(0, 0, Game.WIDTH, line, 16);
			creditsText.add(creditText);

			creditText.y = i * (creditText.size * 2);
		}
	}

	final heightHalf = Game.dimensionMultiplication(Height, 0.5);
	var maxY(get, null):Null<Float>;

	function get_maxY():Null<Float>
	{
		return heightHalf + (creditsText.height * 0.5);
	}

	function move(multiplier:Float = 1)
	{
		menuCamFollow.y += multiplier * 10;

		if (menuCamFollow.y < heightHalf)
			menuCamFollow.y = heightHalf;

		if (menuCamFollow.y > maxY)
			menuCamFollow.y = maxY;
	}

	override function update(elapsed:Float)
	{
		super.update(elapsed);

		if (controls.pressed.UP)
			move(-1);

		if (controls.pressed.DOWN)
			move(1);

		if (controls.pressed.CREDITS_RELOAD)
			menuCamFollow.y = Game.dimensionMultiplication(Height, 0.5);

		if (controls.justReleased.LEAVE)
			leave();
	}

	function leave()
	{
		FlxG.switchState(() -> new MainMenuState());
	}
}
