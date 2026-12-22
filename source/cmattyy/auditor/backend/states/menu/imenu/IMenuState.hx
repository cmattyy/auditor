package cmattyy.auditor.backend.states.menu.imenu;

import flixel.group.FlxSpriteGroup.FlxTypedSpriteGroup;

interface IMenuState extends IQueryAssetsState
{
	public var params:MenuParams;

	public var options:Array<String>;
	public var optionsTextGroup:FlxTypedSpriteGroup<MenuText>;

	public var selection:Null<Int>;
	public var selectionPiece:MenuSelectionPiece;

    public var menuCam:FlxCamera;
    public var menuCamFollow:FlxObject;

	public function refreshOptions():Void;
	public function changeSelection(amount:Null<Int>):Void;
	public function acceptSelection():Void;
	public function leave():Void;
	public function updateUI():Void;
}
