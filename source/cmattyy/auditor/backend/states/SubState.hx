package cmattyy.auditor.backend.states;

class SubState extends FlxSubState
{
	public var controls(get, never):Controls;

	function get_controls():Controls
		return Controls.instance;

	public var mouse_enabled:Null<Bool> = false;

	override function create()
	{
		super.create();

		FlxG.inputs.addInput(controls);
	}

	override function update(elapsed:Float)
	{
		super.update(elapsed);

		Game.MOUSE_ENABLED = mouse_enabled;
	}
}
