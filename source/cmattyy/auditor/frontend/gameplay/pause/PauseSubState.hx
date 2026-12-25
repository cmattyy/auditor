package cmattyy.auditor.frontend.gameplay.pause;

import flixel.text.FlxText;
import flixel.math.FlxMath;
import flixel.tweens.FlxTween;
import flixel.util.FlxColor;

class PauseSubState extends MenuSubState
{
	override public function new()
	{
		super(
			{
				orientation: HORIZONTAL,
				menuCam: {enabled: true},
				sounds:
					{
						selectSoundData:
							{
								filename: 'gameplay/UI_select'.uiSoundPath().audioExt()
							},
						confirmSoundData:
							{
								filename: 'gameplay/UI_confirm'.uiSoundPath().audioExt()
							}
					},
			});

		options = [
			PauseMenuOptions.RESUME,
			PauseMenuOptions.RESTART,
			// MainMenuOptions.ACHIEVEMENTS,
			MainMenuOptions.OPTIONS,
			PauseMenuOptions.LEAVE,
		];
	}

	override function create()
	{
		FlxG.cameras.add(this.camera = new FlxCamera(), false);
		this.camera.bgColor.alpha = 0;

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
				Save.instance.data.sequencePath = Save.instance.data.startingSequencePath;
				TransitionState.switchState(
					{
						nextState: new PlayState(),
						clearCache: false,
					});

			case MainMenuOptions.ACHIEVEMENTS:
				TransitionState.switchState(
					{
						nextState: new AchievementsState(true),
						clearCache: false,
					});

			case MainMenuOptions.OPTIONS:
				TransitionState.switchState(
					{
						nextState: new OptionsState(true),
						clearCache: false,
					});

			case PauseMenuOptions.LEAVE:
				TransitionState.switchState(
					{
						nextState: new MainMenuState(),
					});
		}

		FlxG.cameras.remove(this.camera);
		this.camera.destroy();
	}
}
