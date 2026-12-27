package cmattyy.auditor.backend.audio;

import flixel.util.FlxStringUtil;
import flixel.system.FlxAssets.FlxSoundAsset;
import flixel.sound.FlxSound;

class Sound extends FlxSound
{
	public var filename:String;

	override function load(asset:FlxSoundAsset, allowCache:Bool = true):Sound return cast super.load(asset, allowCache);

	override function loadHelper(asset:FlxSoundAsset, destroy:Bool = false, allowCache:Bool = true, addExt:Bool = false):FlxSound
	{
		filename = null;

		if (asset is String) filename = '$asset';

		return super.loadHelper(asset, destroy, allowCache, addExt);
	}

	override function toString():String
	{
		return FlxStringUtil.getDebugString([
			LabelValuePair.weak("filename", filename),
			LabelValuePair.weak("playing", playing),
			LabelValuePair.weak("time", time),
			LabelValuePair.weak("length", length),
			LabelValuePair.weak("volume", volume)
		]);
	}

	public function applyParams(params:SoundParams):Sound
	{
		if (params == null || params.filename == null) return this;

		load(params.filename);

		volume = params.volume ?? 1;
		looped = params.looped ?? false;

		return this;
	}

	override function play(forceRestart:Bool = false, startTime:Float = 0.0, ?endTime:Float):FlxSound
	{
		updateTransform();
		return super.play(forceRestart, startTime, endTime);
	}
}
