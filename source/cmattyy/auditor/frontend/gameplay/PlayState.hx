package cmattyy.auditor.frontend.gameplay;

import flixel.text.FlxText;

class PlayState extends MenuState
{
	override public function new()
	{
		super({
			optionText: {
				yOffset: Game.dimensionMultiplication(Height, 0.7),
			}
		});
	}

	var sequenceHandler:PlaySequenceHandler;
	var soundscapeHandler:PlaySoundscapeHandler;

	public var novelText:FlxText;

	public var paused(default,null):Bool = false;

	override function create()
	{
		super.create();

		sequenceHandler = new PlaySequenceHandler(this);
		soundscapeHandler = new PlaySoundscapeHandler(this);

		novelText = new FlxText(0, 0, Game.WIDTH - 32,
			'The fitness gram pacer test is a multistage erobic capacity test that progressively gets more difficult as it continues', 32);
		add(novelText);
		novelText.setPosition(novelText.size * 0.5, novelText.size * 0.5);

		sequenceHandler.setSequence(Save.instance.data.sequencePath ?? 'day0/start');
	}

	override function update(elapsed:Float)
	{
		super.update(elapsed);

		if (controls.justReleased.LEAVE)
			pause();
	}

	function pause()
	{
		paused = true;
		soundscapeHandler.pauseSounds();
		openSubState(new PauseSubState());
	}

	override function closeSubState()
	{
		super.closeSubState();

		if (paused)
		{
			soundscapeHandler.resumeSounds();
			paused = false;
		}
	}

	override function acceptSelection()
	{
		super.acceptSelection();

		sequenceHandler.accept(options[selection]);
	}

	public function parseEntryEvent(event:String)
	{
		var split = event.split('_');

		final prefix = split[0].toLowerCase();

		split.remove(split[0]);
		final suffix = split.join('_');

		switch (prefix)
		{
			case 'err', 'error':
				trace('Error: $suffix');

			case 'ending', 'end':
				trace('Ending: $suffix');
				FlxG.switchState(() -> new EndingState(suffix));

			default:
				trace('Unimplemented entry event prefix: ${prefix}');
				trace('                          suffix: $suffix');
		}
	}

	override function destroy()
	{
		soundscapeHandler.clearSounds();

		super.destroy();
	}
}
