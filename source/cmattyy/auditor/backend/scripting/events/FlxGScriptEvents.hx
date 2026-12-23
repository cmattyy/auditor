package cmattyy.auditor.backend.scripting.events;

class GameResizedScriptEvent extends ScriptEvent
{
	public var width(default, null):NInt = null;
	public var height(default, null):NInt = null;

	override public function new(width:NInt, height:NInt)
	{
		super();

		this.width = width;
		this.height = height;
	}

	override function toString():String
		return 'GameResizedScriptEvent(width: $width, height: $height)';
}

class GamePreStateCreateScriptEvent extends ScriptEvent
{
	public var state(default, null):FlxState = null;

	override public function new(state:FlxState)
	{
		super();

		this.state = state;
	}

	override function toString():String
		return 'GamePreStateCreateScriptEvent(state: $state)';
}
