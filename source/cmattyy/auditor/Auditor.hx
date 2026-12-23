package cmattyy.auditor;

import haxe.Log;
import lime.utils.AssetType;
import haxe.io.Path;
import lime.utils.Assets;
import flixel.system.debug.log.FlxLogStyle;
import openfl.display.BitmapData;
import openfl.media.Sound;
import openfl.events.Event;

class Auditor extends FlxGame
{
	public static final VERSION = VersionMacro.getVersion();

	public function new()
	{
		super(0, 0, #if html5 null #else MainMenuState #end, 60, 60, true, false);

		Log.trace = LogTools.log;

		'Lorem'.log();

		Controls.instance = new Controls('Primary');
		Save.instance = new Save();

		addSignals();

		ScriptBox.instance = new ScriptBox();
		ScriptBox.instance.addSignals();
	}

	override function create(_:Event)
	{
		super.create(_);
		createTouchState();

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

	function addSignals() {}

	var inTouch:NBool = #if web true #else false #end;
	var touch:FlxSprite;

	function createTouchState()
	{
		if (!inTouch)
			return;

		touch = new FlxSprite().loadGraphic('touch'.uiPath().pngExt());
		FlxG.state.add(touch);
		touch.screenCenter();
	}

	override function update()
	{
		super.update();

		if (inTouch && FlxG.mouse.justReleased)
			TransitionState.switchState({
				nextState: new MainMenuState(),
			});
	}
}
