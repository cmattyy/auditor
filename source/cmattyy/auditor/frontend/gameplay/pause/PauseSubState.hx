package cmattyy.auditor.frontend.gameplay.pause;

import flixel.text.FlxText;
import flixel.math.FlxMath;
import flixel.tweens.FlxTween;
import flixel.util.FlxColor;

class PauseSubState extends MenuSubState
{
	override public function new()
	{
		super(HORIZONTAL, FlxColor.BLACK);

		bgColor.alphaFloat = 0;

		options = [
			PauseMenuOptions.RESUME,
			PauseMenuOptions.RESTART,
			PauseMenuOptions.OPTIONS,
			PauseMenuOptions.LEAVE,
		];

		menuCamEnabled = true;
	}

	override function create()
	{
		super.create();

		var pausedText:FlxText = new FlxText(0, 0, 0, 'PAUSED', 64);
		add(pausedText);
		pausedText.setPosition(pausedText.size, pausedText.size);
	}

	override function update(elapsed:Float)
	{
		super.update(elapsed);

		bgColor.alphaFloat = FlxMath.lerp(bgColor.alphaFloat, 0.3, 0.08);
	}

	override function acceptSelection()
	{
		super.acceptSelection();

		switch (options[selection])
		{
			case PauseMenuOptions.RESUME:
				close();
			case PauseMenuOptions.RESTART:
				FlxG.switchState(() -> new PlayState());

			case PauseMenuOptions.OPTIONS:
				FlxG.switchState(() -> new OptionsState());

			case PauseMenuOptions.LEAVE:
				FlxG.switchState(() -> new MainMenuState());
		}
	}
}
