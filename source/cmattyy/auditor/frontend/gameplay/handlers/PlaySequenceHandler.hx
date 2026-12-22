package cmattyy.auditor.frontend.gameplay.handlers;

class PlaySequenceHandler implements IPlayHandler
{
	public var play:PlayState;

	public var sequence:PlaySequenceData;
	public var sequenceID:String;

	public function new(play:PlayState)
	{
		this.play = play;
	}

	public function setSequence(newSequence:String, ?fullyInit:Null<Bool> = true)
	{
		sequence = PlaySequenceManager.getSequence(newSequence);
		sequenceID = newSequence;

		if (sequence.statement != null)
			Save.instance.data.sequencePath = newSequence;

		if (!fullyInit)
		{
			@:privateAccess
			play.soundscapeHandler.parseSequenceTags(sequence.tags, fullyInit);
			return;
		}

		play.novelText.text = sequence.statement ?? 'ERR';

		play.selection = 0;
		play.options = [];
		for (entry in sequence.options ?? [])
			play.options.push(entry.option);

		@:privateAccess {
			play.handler.setup();
			parseSequenceTags(sequence.tags);
			play.soundscapeHandler.parseSequenceTags(sequence.tags, fullyInit);
		}

		ScriptBox.instance.call('onSequenceSet', [new PlaySetSequenceScriptEvent(sequenceID, sequence)]);
	}

	public function refreshSequence()
		setSequence(sequenceID);

	public function accept(selection:String)
	{
		for (entry in sequence.options ?? [])
			if (play.options[play.selection] == entry.option)
			{
				if (entry.event != null)
					play.parseEntryEvent(entry.event);

				if (entry.target != null)
					setSequence(entry.target, true);
			}
	}

	public function parseSequenceTags(tags:Array<PlaySequenceTagData>)
	{
		ScriptBox.instance.call('onParseSequenceTags', [new PlayParseSequenceTagsScriptEvent(sequenceID, tags)]);
	}
}
