package cmattyy.auditor.backend.scripting.events;

class PlayEvent extends ScriptEvent
{
	public var caller(default, null):IPlayState = null;

	override public function new(caller:IPlayState)
	{
		super();

		this.caller = caller;
	}

	override function toString():String return 'PlayEvent()';
}

class PlayEventC_SI extends PlayEvent
{
	public var sequenceID(default, null):String = null;

	override public function new(caller:IPlayState, sequenceID:String)
	{
		super(caller);

		this.sequenceID = sequenceID;
	}

	override function toString():String return 'PlayEventC_SI(sequenceID: $sequenceID)';
}

class PlayParseEntryEventScriptEvent extends PlayEventC_SI
{
	public var event(default, null):PlaySequenceOptionEventData = null;

	override public function new(caller:IPlayState, sequenceID:String, event:PlaySequenceOptionEventData)
	{
		super(caller, sequenceID);

		this.event = event;
	}

	override function toString():String return 'PlayParseEntryEventScriptEvent(sequenceID: $sequenceID, event: $event)';
}

class PlayPickOptionScriptEvent extends PlayEventC_SI
{
	public var option(default, null):String = null;

	override public function new(caller:IPlayState, sequenceID:String, option:String)
	{
		super(caller, sequenceID);

		this.option = option;
	}

	override function toString():String return 'PlayPickOptionScriptEvent(sequenceID: $sequenceID, option: $option)';
}

class PlaySetSequenceScriptEvent extends PlayEventC_SI
{
	public var sequence(default, null):PlaySequenceData = null;

	override public function new(caller:IPlayState, sequenceID:String, sequence:PlaySequenceData)
	{
		super(caller,sequenceID);

		this.sequence = sequence;
	}

	override function toString():String return 'PlaySetSequenceScriptEvent(sequenceID: $sequenceID, sequence: $sequence)';
}

class PlayParseSequenceTagsScriptEvent extends PlayEventC_SI
{
	public var tags(default, null):NArray<PlaySequenceTagData> = null;
	public var fullyInit(default, null):NBool = null;

	override public function new(caller:IPlayState, sequenceID:String, tags:NArray<PlaySequenceTagData>, ?fullyInit:NBool = true)
	{
		super(caller, sequenceID);

		this.tags = tags;
		this.fullyInit = fullyInit;
	}

	override function toString():String return 'PlayParseSequenceTagsScriptEvent(sequenceID: $sequenceID, tags: $tags, fullyInit: $fullyInit)';
}

class PlaySetSceneScriptEvent extends PlayEventC_SI
{
	public var scene(default, null):String = null;
	public var scenesEnabled(default, null):NBool = null;

	override public function new(caller:IPlayState, sequenceID:String, scene:String, scenesEnabled:NBool)
	{
		super(caller, sequenceID);

		this.scene = scene;
		this.scenesEnabled = scenesEnabled;
	}

	override function toString():String return 'PlaySetSceneScriptEvent(sequenceID: $sequenceID, scene: $scene, scenesEnabled: $scenesEnabled)';
}
