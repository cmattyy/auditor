package cmattyy.auditor.backend.states;

class SubState extends FlxSubState
{
	public var controls(get, never):Controls;

	function get_controls():Controls return Controls.instance;

	public var mouseEnabled:NBool = false;

	public var drawCount:NInt = 0;

	override function create()
	{
		super.create();

		FlxG.inputs.addInput(controls);
	}

	override function update(elapsed:Float)
	{
		super.update(elapsed);

		Game.MOUSE_ENABLED = mouseEnabled;
	}

	override function draw()
	{
		super.draw();

		drawCount++;
	}
}
