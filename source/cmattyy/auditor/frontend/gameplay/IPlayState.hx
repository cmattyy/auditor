package cmattyy.auditor.frontend.gameplay;

import flixel.text.FlxText;

interface IPlayState extends IMenuState
{
	public var sequenceHandler:PlaySequenceHandler;
	public var soundscapeHandler:PlaySoundscapeHandler;

	public var novelText:FlxText;
	public var novelBackdrop:Sprite;

	public var paused(default, null):NBool;

	public var scene:String;
	public var sceneSprite:Sprite;

	public var startSequence(get, never):String;

	public var imagesToCache:Array<String>;

	public var playHandler:IPlayStateHandler;

	public function parseEntryEvent(event:PlaySequenceOptionEventData):Void;

	public function setScene(scene:String, ?fullyInit:Bool):Void;
}
