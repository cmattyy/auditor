package cmattyy.auditor.frontend.gameplay;

import flixel.text.FlxText;

class PlayState extends MenuState
{
	public static var instance:PlayState;

	var sequenceHandler:PlaySequenceHandler;
	var soundscapeHandler:PlaySoundscapeHandler;

	public var novelText:FlxText;

	public var paused(default, null):Null<Bool> = false;

	override public function new()
	{
		super({
			optionText: {
				yOffset: Game.dimensionMultiplication(Height, 0.7),
			},
			sounds: {
				selectSoundData: {
					filename: 'gameplay/UI_select'.uiSoundPath().audioExt()
				},
				confirmSoundData: {
					filename: 'gameplay/UI_confirm'.uiSoundPath().audioExt()
				}
			}
		});

		sequenceHandler = new PlaySequenceHandler(this);
		soundscapeHandler = new PlaySoundscapeHandler(this);

		sequenceHandler.setSequence(Save.instance.data.sequencePath ?? 'day0/start', false);

		if (instance != null)
			instance = null;

		instance = this;
	}

	override function queryAssets(type:TransitionAssetType):Array<String>
	{
		switch (type)
		{
			case AUDIO:
				if (sequenceHandler == null || soundscapeHandler == null)
					return [];

				return soundscapeHandler.audioToCache;

			case DATA:

			case IMAGE:
		}

		return super.queryAssets(type);
	}

	override function create()
	{
		super.create();

		novelText = new FlxText(0, 0, Game.WIDTH - 32,
			'The fitness gram pacer test is a multistage erobic capacity test that progressively gets more difficult as it continues', 32);
		add(novelText);
		novelText.setPosition(novelText.size * 0.5, novelText.size * 0.5);

		sequenceHandler.refreshSequence();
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

		ScriptBox.instance.call('onPause', []);
	}

	override function closeSubState()
	{
		super.closeSubState();

		if (paused)
		{
			soundscapeHandler.resumeSounds();
			paused = false;

			ScriptBox.instance.call('onUnpause', []);
		}
	}

	override function acceptSelection()
	{
		super.acceptSelection();

		sequenceHandler.accept(options[selection]);
		ScriptBox.instance.call('onAcceptSelection', [new PlayPickOptionScriptEvent(sequenceHandler.sequenceID, options[selection])]);
	}

	public function parseEntryEvent(event:String)
	{
		var split = event.split('_');

		final prefix = split[0].toLowerCase();

		split.remove(split[0]);
		final suffix = split.join('_');

		ScriptBox.instance.call('onParseEntryEvent', [new PlayParseEntryEventScriptEvent(sequenceHandler.sequenceID, prefix, suffix)]);

		switch (prefix)
		{
			case 'err', 'error':
				trace('Error: $suffix');

			case 'ending', 'end':
				trace('Ending: $suffix');
				TransitionState.switchState({nextState: new EndingState(suffix),});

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
