package cmattyy.auditor.backend.scripting.events;

class PlayParseEntryEventScriptEvent extends ScriptEvent
{
	public var sequenceID(default, null):String = null;
	public var event(default, null):PlaySequenceOptionEventData = null;

	override public function new(sequenceID:String, event:PlaySequenceOptionEventData)
	{
		super();

		this.sequenceID = sequenceID;
		this.event = event;
	}

	override function toString():String return 'PlayParseEntryEventScriptEvent(sequenceID: $sequenceID, event: $event)';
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

	override function toString():String return 'PlayPickOptionScriptEvent(sequenceID: $sequenceID, option: $option)';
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

	override function toString():String return 'PlaySetSequenceScriptEvent(sequenceID: $sequenceID, sequence: $sequence)';
}

class PlayParseSequenceTagsScriptEvent extends ScriptEvent
{
	public var sequenceID(default, null):String = null;
	public var tags(default, null):NArray<PlaySequenceTagData> = null;
	public var fullyInit(default, null):NBool = null;

	override public function new(sequenceID:String, tags:NArray<PlaySequenceTagData>, ?fullyInit:NBool = true)
	{
		super();

		this.sequenceID = sequenceID;
		this.tags = tags;
		this.fullyInit = fullyInit;
	}

	override function toString():String return 'PlayParseSequenceTagsScriptEvent(sequenceID: $sequenceID, tags: $tags, fullyInit: $fullyInit)';
}

class PlaySetSceneScriptEvent extends ScriptEvent
{
	public var sequenceID(default, null):String = null;
	public var scene(default, null):String = null;
	public var scenesEnabled(default, null):NBool = null;

	override public function new(sequenceID:String, scene:String, scenesEnabled:NBool)
	{
		super();

		this.sequenceID = sequenceID;
		this.scene = scene;
		this.scenesEnabled = scenesEnabled;
	}

	override function toString():String return 'PlaySetSceneScriptEvent(sequenceID: $sequenceID, scene: $scene, scenesEnabled: $scenesEnabled)';
}
