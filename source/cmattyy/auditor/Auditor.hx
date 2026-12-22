package cmattyy.auditor;

import flixel.sound.FlxSoundGroup;
import openfl.events.Event;

class Auditor extends FlxGame
{
	public static final VERSION = VersionMacro.getVersion();

	public function new()
	{
		super(0, 0, MainMenuState, 60, 60, true, false);
		
		Save.instance = new Save();
	}

	override function create(_:Event)
	{
		Controls.instance = new Controls('Primary');

		super.create(_);

		FlxG.sound.applySoundCurve = (volume) ->
		{
			final clampedVolume = Math.max(0, Math.min(1, volume));
			return Math.exp(Math.log(0.001) * (1 - clampedVolume));
		};

		FlxG.sound.reverseSoundCurve = (curvedVolume) ->
		{
			final clampedVolume = Math.max(0.001, Math.min(1, curvedVolume));
			return 1 - (Math.log(clampedVolume) / Math.log(0.001));
		};
	}
}
