package cmattyy.auditor.frontend.gameplay.handlers;

import flixel.util.FlxTimer;
import flixel.math.FlxMath;
import flixel.util.FlxColor;

class PlaySequenceHandler implements IPlayHandler
{
	public var play:IPlayState;

	public var sequence(default, null):PlaySequenceData;
	public var sequenceID(default, null):String = '${FlxG.random.float(0, Math.PI * 100000)}';

	public function new(play:IPlayState)
	{
		this.play = play;
	}

	public function setSequence(newSequence:String, ?fullyInit:NBool = true)
	{
		if (newSequence != sequenceID) sequence = PlaySequenceManager.getSequence(newSequence);
		sequenceID = newSequence;

		if (sequence?.statement != null) Save.instance.data.sequencePath = newSequence;

		if (!fullyInit)
		{
			parseSequenceTags(sequence?.tags, fullyInit);

			if (play.soundscapeHandler != null) play.soundscapeHandler.parseSequenceTags(sequence?.tags, fullyInit);

			return;
		}

		if (play.novelText != null)
		{
			play.novelText.text = sequence?.statement ?? 'ERR : Null Statement';

			if (play.novelBackdrop != null)
			{
				play.novelBackdrop.makeGraphicOptimized(play.novelText.width, play.novelText.height, FlxColor.BLACK);
				play.novelBackdrop.setPosition(play.novelText.x, play.novelText.y);
			}
		}

		play.selection = 0;
		play.options = [];
		for (entry in sequence?.options ?? []) play.options.push(entry.option);

		@:privateAccess
		play.handler.setup();

		parseSequenceTags(sequence?.tags, fullyInit);

		if (play.soundscapeHandler != null) play.soundscapeHandler.parseSequenceTags(sequence?.tags, fullyInit);

		ScriptBox.instance.call('onSequenceSet', [new PlaySetSequenceScriptEvent(play, sequenceID, sequence)]);
	}

	public function refreshSequence() setSequence(sequenceID);

	public function accept(selection:String)
	{
		for (entry in sequence?.options ?? []) if (play.options[play.selection] == entry.option)
		{
			if (entry.event != null) play.parseEntryEvent(entry.event);

			if (entry.target.valid()) setSequence(entry.target, true);
		}
	}

	public function parseSequenceTags(tags:NArray<PlaySequenceTagData>, ?fullyInit:NBool = true)
	{
		ScriptBox.instance.call('onParseSequenceTags', [new PlayParseSequenceTagsScriptEvent(play, sequenceID, tags, fullyInit)]);

		for (tag in tags ?? [])
		{
			if (tag == null) continue;

			switch (tag.tag?.toLowerCase())
			{
				case 'set_scene':
					if (play != null) play.setScene(tag.data?.scene, fullyInit);
			}
		}
	}
}
