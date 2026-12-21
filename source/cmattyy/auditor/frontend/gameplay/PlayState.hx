package cmattyy.auditor.frontend.gameplay;

import flixel.text.FlxText;

class PlayState extends MenuState
{
	override public function new()
	{
		super({
			orientation: null,
			optionText: {
				yOffset: Game.dimensionMultiplication(Height, 0.7),
			}
		});
	}

	override function create()
	{
		super.create();

		var novelText:FlxText = new FlxText(0, 0, Game.WIDTH - 32,
			'The fitness gram pacer test is a multistage erobic capacity test that progressively gets more difficult as it continues', 32);
		add(novelText);
		novelText.setPosition(novelText.size * 0.5, novelText.size);
	}

	override function update(elapsed:Float)
	{
		super.update(elapsed);

		if (controls.justReleased.DEBUG_RELOAD)
		{
			options = ['${FlxG.random.int(0, 3)}', '${FlxG.random.int(0, 3)}', '${FlxG.random.int(0, 3)}',];
			handler.setup();
		}

		if (controls.justReleased.LEAVE)
			pause();
	}

	function pause()
	{
		openSubState(new PauseSubState());
	}
}
