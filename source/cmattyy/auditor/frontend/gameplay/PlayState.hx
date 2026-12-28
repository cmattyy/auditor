package cmattyy.auditor.frontend.gameplay;

import flixel.util.FlxColor;
import flixel.text.FlxText;

class PlayState extends MenuState
{
	public static var instance:PlayState;

	public var sequenceHandler:PlaySequenceHandler;
	public var soundscapeHandler:PlaySoundscapeHandler;

	public var novelText:FlxText;
	public var novelBackdrop:Sprite;

	public var paused(default, null):NBool = false;

	public var scene:String = null;
	public var sceneSprite:Sprite;

	public var startSequence(get, never):String;

	function get_startSequence():String return Save.instance.data.sequencePath ?? Game.STARTING_SEQUENCE;

	public var imagesToCache:Array<String> = [];

	override public function new()
	{
		super(
			{
				optionText:
					{
						yOffset: Game.dimensionMultiplication(Height, -0.175),
						selectionDependentAlpha: true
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

		'Start sequence : $startSequence'.log();
		sequenceHandler.setSequence(startSequence, false);

		if (instance != null) instance = null;

		instance = this;
	}

	override function queryAssets(type:TransitionAssetType):NStringArray
	{
		switch (type)
		{
			case AUDIO:
				if (soundscapeHandler != null) return soundscapeHandler.audioToCache;

			case DATA:

			case IMAGE:
				return imagesToCache;
		}

		return super.queryAssets(type);
	}

	override function create()
	{
		imagesToCache = [];

		super.create();

		add(novelBackdrop = new Sprite());
		novelBackdrop.scrollFactor.set();

		novelText = new FlxText(0, 0, Game.WIDTH - 32, 'N / A', 32);
		add(novelText);
		novelText.setPosition(novelText.size * 0.5, novelText.size * 0.5);
		novelText.scrollFactor.set();

		novelBackdrop.cameras = novelText.cameras = [menuCam];

		sequenceHandler.refreshSequence();
	}

	override function leave()
	{
		super.leave();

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

		if (event == null || event.event == null || event.data == null) return;

		switch (event.event.toLowerCase())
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

	public function setScene(newscene:String, ?fullyInit:NBool = false)
	{
		var scenesEnabled:NBool = Save.instance.data.options.scenes ?? true;

		if (!scenesEnabled) newscene = null;

		if (this.scene == newscene && scenesEnabled) return;

		if (fullyInit) this.scene = newscene;

		if (newscene == null)
		{
			if (sceneSprite != null)
			{
				remove(sceneSprite);
				sceneSprite?.destroy();
			}

			sceneSprite = null;
			ScriptBox.instance.call('onSetScene', [new PlaySetSceneScriptEvent(sequenceHandler.sequenceID, null, scenesEnabled)]);

			return;
		}

		final graphic = newscene.gameplayScenesPath().pngExt();

		if (!fullyInit)
		{
			imagesToCache.push(graphic);
			return;
		}

		if (sceneSprite == null) sceneSprite = new Sprite();

		sceneSprite.applyParams(
			{
				graphic: graphic,
				center: [true, true],
			});

		ScriptBox.instance.call('onSetScene', [new PlaySetSceneScriptEvent(sequenceHandler.sequenceID, newscene, scenesEnabled)]);

		if (!members.contains(sceneSprite)) insert(0, sceneSprite);
	}
}
