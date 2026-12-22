package cmattyy.auditor.frontend.gameplay.handlers;

class PlaySequenceHandler implements IPlayHandler
{
	public var play:PlayState;

	public var sequence:PlaySequenceData;

	public function new(play:PlayState)
	{
		this.play = play;
	}

	public function setSequence(newSequence:String)
	{
		sequence = PlaySequenceManager.getSequence(newSequence);

		if (sequence.statement != null)
			Save.instance.data.sequencePath = newSequence;

		play.novelText.text = sequence.statement ?? 'ERR';

		play.selection = 0;
		play.options = [];
		for (entry in sequence.options ?? [])
			play.options.push(entry.option);

		@:privateAccess {
			play.handler.setup();
			parseSequenceTags(sequence.tags);
			play.soundscapeHandler.parseSequenceTags(sequence.tags);
		}
	}

	public function accept(selection:String)
	{
		for (entry in sequence.options ?? [])
			if (play.options[play.selection] == entry.option)
			{
				if (entry.event != null)
					play.parseEntryEvent(entry.event);

				if (entry.target != null)
					setSequence(entry.target);
			}
	}

	public function parseSequenceTags(tags:Array<PlaySequenceTagData>) {}
}
