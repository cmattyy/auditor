package cmattyy.auditor;

import openfl.events.Event;

class Auditor extends FlxGame
{
	public static final VERSION = VersionMacro.getVersion();

	public function new()
	{
		super(0, 0, MenuState);
	}

	override function create(_:Event)
	{
		Controls.instance = new Controls('Primary');

		super.create(_);
	}
}
