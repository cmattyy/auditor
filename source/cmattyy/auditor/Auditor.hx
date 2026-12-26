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

	public static var TIME(default, null):NFloat = 0.0;

	public static var mainThread:FunctionQueuer;

	public function new()
	{
		mainThread = new FunctionQueuer();

		super(0, 0, null, 60, 60, true, false);

		init();
	}

	override function create(_:Event)
	{
		super.create(_);

		postCreateInit();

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

	function init()
	{
		WindowTools.resetTitle();

		Log.trace = LogTools.log;

		Controls.instance = new Controls('Primary');
		Save.instance = new Save();

		ScriptBox.instance = new ScriptBox();
		ScriptBox.instance.addSignals();

		PlaySequenceManager.preloadSequences();
	}

	function postCreateInit()
	{
		FlxG.console.registerClass(Game);
	}

	var inTouch:NBool = true;
	var touch:Sprite;

	function createTouchState()
	{
		if (!inTouch)
		{
			endTouch();
			return;
		}

		touch = new Sprite().applyParams({graphic: 'touch'.uiPath().pngExt(), center: [true, true]});
		FlxG.state.add(touch);
	}

	override function update()
	{
		super.update();

		mainThread.update(FlxG.elapsed);

		TIME += FlxG.elapsed;

		if (inTouch && FlxG.mouse.justReleased) endTouch();
	}

	function endTouch() TransitionState.switchState(
		{
			nextState: new MainMenuState(),
		});
}
