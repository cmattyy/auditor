package cmattyy.auditor.backend.scripting.events;

class PlayParseEntryEventScriptEvent extends ScriptEvent
{
	public var sequenceID(default, null):String = null;
	public var prefix(default, null):String = null;
	public var suffix(default, null):String = null;

	override public function new(sequenceID:String, prefix:String, suffix:String)
	{
		super();

		this.sequenceID = sequenceID;
		this.prefix = prefix;
		this.suffix = suffix;
	}

	override function toString():String
		return 'PlayParseEntryEventScriptEvent(sequenceID: $sequenceID, prefix: $prefix, suffix: $suffix)';
}

class PlayPickOptionScriptEvent extends ScriptEvent
{
	public var sequenceID(default, null):String = null;
	public var option(default, null):String = null;

	override public function new(sequenceID:String, option:String)
	{
		super();

        this.sequenceID = sequenceID;
		this.option = option;
	}

	override function toString():String
		return 'PlayPickOptionScriptEvent(sequenceID: $sequenceID, option: $option)';
}

class PlaySetSequenceScriptEvent extends ScriptEvent
{
	public var sequenceID(default, null):String = null;
	public var sequence(default, null):PlaySequenceData = null;

	override public function new(sequenceID:String, sequence:PlaySequenceData)
	{
		super();

		this.sequenceID = sequenceID;
		this.sequence = sequence;
	}

	override function toString():String
		return 'PlaySetSequenceScriptEvent(sequenceID: $sequenceID, sequence: $sequence)';
}

class PlayParseSequenceTagsScriptEvent extends ScriptEvent
{
	public var sequenceID(default, null):String = null;
	public var tags(default, null):Array<PlaySequenceTagData> = null;

	override public function new(sequenceID:String, tags:Array<PlaySequenceTagData>)
	{
		super();

		this.sequenceID = sequenceID;
		this.tags = tags;
	}

	override function toString():String
		return 'PlayParseSequenceTagsScriptEvent(sequenceID: $sequenceID, tags: $tags)';
}
