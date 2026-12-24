package cmattyy.auditor.frontend.gameplay;

import flixel.text.FlxText;

class PlayState extends MenuState
{
	public static var instance:PlayState;

	var sequenceHandler:PlaySequenceHandler;
	var soundscapeHandler:PlaySoundscapeHandler;

	public var novelText:FlxText;

	public var paused(default, null):NBool = false;

	override public function new()
	{
		super(
			{
				optionText:
					{
						yOffset: Game.dimensionMultiplication(Height, 0.7),
					},
				sounds:
					{
						selectSoundData:
							{
								filename: 'UI_select'.uiGameplaySoundPath().audioExt()
							},
						confirmSoundData:
							{
								filename: 'UI_confirm'.uiGameplaySoundPath().audioExt()
							}
					},
				menuCam:
					{
						enabled: true,
					}
			});

		sequenceHandler = new PlaySequenceHandler(this);
		soundscapeHandler = new PlaySoundscapeHandler(this);

		sequenceHandler.setSequence(Save.instance.data.sequencePath ?? Game.STARTING_SEQUENCE, false);

		if (instance != null) instance = null;

		instance = this;
	}

	override function queryAssets(type:TransitionAssetType):NStringArray
	{
		switch (type)
		{
			case AUDIO:
				if (sequenceHandler == null || soundscapeHandler == null) return [];

				return soundscapeHandler.audioToCache;

			case DATA:

			case IMAGE:
		}

		return super.queryAssets(type);
	}

	override function create()
	{
		super.create();

		novelText = new FlxText(0, 0, Game.WIDTH - 32, 'N / A', 32);
		add(novelText);
		novelText.setPosition(novelText.size * 0.5, novelText.size * 0.5);

		sequenceHandler.refreshSequence();
	}

	override function update(elapsed:Float)
	{
		super.update(elapsed);

		if (controls.justReleased.LEAVE) pause();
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

	public function parseEntryEvent(event:PlaySequenceOptionEventData)
	{
		ScriptBox.instance.call('onParseEntryEvent', [new PlayParseEntryEventScriptEvent(sequenceHandler.sequenceID, event)]);

		switch (event.event)
		{
			case 'err', 'error':
				'Error: ${event.data}'.log();
				TransitionState.switchState(
					{
						nextState: new ErrorState(event.data),
					});

			case 'ending', 'end':
				'Ending: ${event.data}'.log();
				TransitionState.switchState(
					{
						nextState: new EndingState(event.data),
					});

			default:
				'Unimplemented entry event: ${event.event}'.log();
				'                     data: ${event.data}'.log();
		}
	}

	override function destroy()
	{
		soundscapeHandler.clearSounds();

		super.destroy();
	}
}
