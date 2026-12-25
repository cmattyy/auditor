package cmattyy.auditor.frontend.debug.seqviewer;

import flixel.text.FlxText;

class SequenceViewerState extends QueryAssetsState
{
	public var sequence:PlaySequenceData;
	public var sequenceList:Array<String> = [];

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

	public function acceptSelection(newSequence:String)
	{
		sequence = PlaySequenceManager.getSequence(newSequence);

		novelText.text = sequence?.statement ?? 'Null Statement from ${newSequence}';
		novelText.screenCenter(X);

		bottomText.text = 'Sequence : ${newSequence}';

		WindowTools.setTitleSuffix('Sequence : $newSequence');
	}

	public function moveToSelector()
	{
		openSubState(new SeqViewerSelectorSubState(this));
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
