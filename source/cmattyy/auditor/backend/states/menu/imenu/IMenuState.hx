package cmattyy.auditor.backend.states.menu.imenu;

import flixel.group.FlxSpriteGroup.FlxTypedSpriteGroup;

interface IMenuState extends IQueryAssetsState extends IState
{
	public var params:MenuParams;

	public var options:NStringArray;
	public var optionsTextGroup:FlxTypedSpriteGroup<MenuText>;

	public var selection:NInt;
	public var selectionPiece:MenuSelectionPiece;

	public var menuCam:FlxCamera;
	public var menuCamFollow:FlxObject;

	public var handler:IMenuStateHandler;

	public function refreshOptions():Void;
	public function changeSelection(amount:NInt):Void;
	public function acceptSelection():Void;
	public function leave():Void;
	public function updateUI():Void;
}
