package cmattyy.auditor.backend.states;


class State extends FlxState
{
	public var controls(get, never):Controls;

	function get_controls():Controls
		return Controls.instance;

	override function create()
	{
		super.create();

		FlxG.inputs.addInput(controls);
	}
}
