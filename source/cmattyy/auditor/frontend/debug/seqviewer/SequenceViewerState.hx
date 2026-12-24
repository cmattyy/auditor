package cmattyy.auditor.frontend.debug.seqviewer;

import flixel.text.FlxText;

class SequenceViewerState extends MenuState
{
	var sequence:PlaySequenceData;
	var bottomText:FlxText;

	override public function new()
	{
		super(
			{
				orientation: HORIZONTAL,
				menuCam:
					{
						enabled: true
					},
				optionText:
					{
						yOffset: Game.dimensionMultiplication(Height, 0.7),
						size: 16,
					},
				selection:
					{
						shift:
							{
								enabled: true,
							}
					},
				selectionPiece:
					{
						height: 24,
						yOffset: 12,
					},
				sounds:
					{
						selectSoundData:
							{
								filename: 'UI_select'.uiGameplaySoundPath().audioExt(),
							},
						confirmSoundData:
							{
								filename: 'UI_confirm'.uiGameplaySoundPath().audioExt(),
							}
					},
			});

		options = PlaySequenceManager.getAllSequences();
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

	public var novelText:FlxText;

	override function create()
	{
		super.create();

		novelText = new FlxText(0, 0, Game.WIDTH - 32, '${options.length} sequence(s) loaded', 32);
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

		sequence = PlaySequenceManager.getSequence(options[selection]);

		novelText.text = sequence?.statement ?? 'Null Statement from ${options[selection]}';
		novelText.screenCenter(X);

		bottomText.text = 'Sequence (${selection + 1} / ${options.length}) : ${options[selection]}';
	}

	override function leave()
	{
		super.leave();
		TransitionState.switchState(
			{
				nextState: new DebugMenuSelector(),
				clearCache: false,
			});
	}
}
