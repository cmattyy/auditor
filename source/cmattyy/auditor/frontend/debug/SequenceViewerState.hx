package cmattyy.auditor.frontend.debug;

import flixel.text.FlxText;

class SequenceViewerState extends QueryAssetsState implements ISequenceRelatedDebugState
{
	public var sequence:PlaySequenceData;
	public var sequenceID:String;
	public var sequenceList:Array<String> = null;

	public var novelText:FlxText;
	public var bottomText:FlxText;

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

	override function update(elapsed:Float)
	{
		super.update(elapsed);

		if (controls.justReleased.ACCEPT) moveToSelector();

		if (controls.justReleased.LEAVE) leave();
	}

	public function acceptSequenceSelection(newSequence:String)
	{
		sequence = PlaySequenceManager.getSequence(newSequence);
		sequenceID = newSequence;

		novelText.text = sequence?.statement ?? 'Null Statement from ${newSequence}';
		novelText.screenCenter(X);

		bottomText.text = 'Sequence : ${newSequence}';

		WindowTools.setTitleSuffix('Sequence #${sequenceList.indexOf(sequenceID) + 1}');
	}

	public function moveToSelector()
	{
		openSubState(new SequenceRelatedDebugSubState(this));
	}

	public function leave()
	{
		TransitionState.switchState(
			{
				nextState: new DebugMenuSelector(),
				clearCache: false,
			});
	}
}
