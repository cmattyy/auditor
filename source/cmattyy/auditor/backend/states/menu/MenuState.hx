package cmattyy.auditor.backend.states.menu;

import flixel.text.FlxText;
import flixel.group.FlxSpriteGroup.FlxTypedSpriteGroup;

class MenuState extends State implements IMenuState
{
	public var params:MenuParams;

	public var options:NStringArray = [];
	public var optionsTextGroup:FlxTypedSpriteGroup<MenuText>;

	public var selection:NInt = 0;
	public var selectionPiece:MenuSelectionPiece;

	public var menuCam:FlxCamera;
	public var menuCamFollow:FlxObject;

	override public function new(?params:MenuParams)
	{
		super();

		this.params = params;

		this.handler = new IMenuStateHandler(this);
	}

	var handler:IMenuStateHandler;

	override public function create()
	{
		super.create();

		FlxG.cameras.reset();

		handler.setup();
	}

	public function refreshOptions() handler.refreshOptions();

	public function changeSelection(amount:NInt) handler.changeSelection(amount);

	public function updateUI()
	{
		handler.updateUI();

		if (optionsTextGroup != null) add(optionsTextGroup);

		if (selectionPiece != null) add(selectionPiece);
	}

	override function update(elapsed:Float)
	{
		super.update(elapsed);

		handler.handleControls();
	}

	public function acceptSelection() {}

	public function leave() {}

	override function destroy()
	{
		handler.destroy();

		super.destroy();
	}

	public function queryAssets(type:TransitionAssetType):NStringArray return [];
}
