package cmattyy.auditor;

import openfl.events.Event;

class Auditor extends FlxGame
{
	public static final VERSION = VersionMacro.getVersion();

	public function new()
	{
		super(0, 0, MainMenuState, 60, 60, true, false);
	}

	override function create(_:Event)
	{
		Controls.instance = new Controls('Primary');
		Save.instance = new Save();

		super.create(_);

		FlxG.signals.preStateSwitch;
	}
}
