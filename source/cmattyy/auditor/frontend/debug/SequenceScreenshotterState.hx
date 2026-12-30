package cmattyy.auditor.frontend.debug;

import flixel.text.FlxText;

class SequenceScreenshotterState extends MenuState implements IPlayState implements ISequenceRelatedDebugState
{
	public var sequenceHandler:PlaySequenceHandler;
	public var soundscapeHandler:PlaySoundscapeHandler;

	public var novelText:FlxText;
	public var novelBackdrop:Sprite;

	public var paused(default, null):NBool = false;

	public var scene:String;
	public var sceneSprite:Sprite;

	public var startSequence(get, never):String;

	function get_startSequence():String return Save.instance.data.sequencePath ?? Game.STARTING_SEQUENCE;

	public var sequence:PlaySequenceData;
	public var sequenceID:String;
	public var sequenceList:Array<String> = null;

	public var imagesToCache:Array<String> = [];

	public var playHandler:IPlayStateHandler;

	public var bottomText:FlxText;

	override public function new()
	{
		super(
			{
				optionText:
					{
						yOffset: Game.dimensionMultiplication(Height, -0.175),
						selectionDependentAlpha: true,
						selectable: false,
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
						lerp: 1,
					}
			});

		sequenceHandler = new PlaySequenceHandler(this);
		playHandler = new IPlayStateHandler(this);
	}

	override function queryAssets(type:TransitionAssetType):NStringArray
	{
		switch (type)
		{
			case AUDIO:

			case DATA:
				return [
					for (sequence in PlaySequenceManager.getAllSequences()) sequence.gameplaySequencesPath().jsonExt()
				];

			case IMAGE:
		}

		return super.queryAssets(type);
	}

	override function create()
	{
		sequenceList ??= PlaySequenceManager.getAllSequences();

		super.create();

		novelText = new FlxText(0, 0, Game.WIDTH - 32, '${sequenceList.length} sequence(s) loaded', 32);
		add(novelText);
		novelText.setPosition(novelText.size * 0.5, novelText.size * 0.5);

		bottomText = new FlxText(0, 0, 0, 'No sequence loaded...');
		add(bottomText);
		bottomText.alpha = 0.25;
		bottomText.x = bottomText.size;
		bottomText.y = Game.HEIGHT - bottomText.height - bottomText.size;
	}

	override function acceptSelection()
	{
		super.acceptSelection();

		openSubState(new SequenceRelatedDebugSubState(this));
	}

	public function acceptSequenceSelection(newSequence:String)
	{
		sequenceHandler.setSequence(newSequence);

		sequence = sequenceHandler.sequence;
		sequenceID = sequenceHandler.sequenceID;

		bottomText.text = 'Sequence : ${newSequence}';

		WindowTools.setTitleSuffix('Sequence #${sequenceList.indexOf(sequenceID) + 1}');

		selection = FlxG.random.int(0, options.length - 1);
		updateUI();
	}

	override function leave()
	{
		TransitionState.switchState(
			{
				nextState: new DebugMenuSelector(),
				clearCache: false,
			});
	}

	public function parseEntryEvent(event:PlaySequenceOptionEventData) playHandler.parseEntryEvent(event);

	public function setScene(newscene:String, ?fullyInit:NBool = false) playHandler.setScene(newscene, fullyInit);
}
