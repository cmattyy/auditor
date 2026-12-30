package cmattyy.auditor.frontend.gameplay;

import flixel.util.FlxTimer;
import flixel.util.FlxColor;
import flixel.text.FlxText;

class PlayState extends MenuState implements IPlayState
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

	public var playHandler:IPlayStateHandler;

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

		playHandler = new IPlayStateHandler(this);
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
		ScriptBox.instance.call('onAcceptSelection', [
			new PlayPickOptionScriptEvent(this, sequenceHandler.sequenceID, options[selection])
		]);
	}

	override function destroy()
	{
		soundscapeHandler.clearSounds();

		super.destroy();
	}

	public function parseEntryEvent(event:PlaySequenceOptionEventData)
		playHandler.parseEntryEvent(event);

	public function setScene(newscene:String, ?fullyInit:NBool = false)
		playHandler.setScene(newscene, fullyInit);
}
