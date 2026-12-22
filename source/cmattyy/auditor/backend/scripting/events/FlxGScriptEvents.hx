package cmattyy.auditor.backend.scripting.events;

class GameResizedScriptEvent extends ScriptEvent
{
	public var width(default, null):Null<Int> = null;
	public var height(default, null):Null<Int> = null;

	override public function new(width:Null<Int>, height:Null<Int>)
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
