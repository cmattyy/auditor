package cmattyy.auditor.backend.states.menu;

import flixel.text.FlxText;
import flixel.group.FlxSpriteGroup.FlxTypedSpriteGroup;

class MenuState extends State implements IMenuState
{
	public var params(default, null):MenuParams;

	public var options(default, null):Array<String> = [];
	public var optionsTextGroup(default, null):FlxTypedSpriteGroup<MenuText>;

	public var selection(default, null):Int = 0;
	public var selectionPiece(default, null):MenuSelectionPiece;

	public var menuCam(default, null):FlxCamera;
	public var menuCamFollow(default, null):FlxObject;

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

		handler.setup();
	}

	public function refreshOptions()
		handler.refreshOptions();

	public function changeSelection(amount:Int)
		handler.changeSelection(amount);

	public function updateUI()
	{
		handler.updateUI();

		if (optionsTextGroup != null)
			add(optionsTextGroup);

		if (selectionPiece != null)
			add(selectionPiece);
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
}
