package cmattyy.auditor.backend.states.menu.interfce;

import flixel.group.FlxSpriteGroup.FlxTypedSpriteGroup;

@:allow(cmattyy.auditor.backend.states.menu.interfce.IMenuStateHandler)
interface IMenuState
{
	public var params(default, null):MenuParams;

	public var options(default, null):Array<String>;
	public var optionsTextGroup(default, null):FlxTypedSpriteGroup<MenuText>;

	public var selection(default, null):Int;
	public var selectionPiece(default, null):MenuSelectionPiece;

    public var menuCam(default, null):FlxCamera;
    public var menuCamFollow(default, null):FlxObject;

	public function refreshOptions():Void;
	public function changeSelection(amount:Int):Void;
	public function acceptSelection():Void;
	public function leave():Void;
	public function updateUI():Void;
}
