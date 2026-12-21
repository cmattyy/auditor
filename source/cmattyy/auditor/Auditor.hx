package cmattyy.auditor;

import flixel.FlxGame;

class Auditor extends FlxGame
{
	public static final VERSION = VersionMacro.getVersion();

	public function new()
	{
		super(0, 0, MenuState);
	}
}
