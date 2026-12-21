package cmattyy.auditor.backend.states.menu;

import flixel.util.FlxColor;
import flixel.text.FlxText;
import flixel.group.FlxSpriteGroup.FlxTypedSpriteGroup;

class MenuSubState extends SubState implements IMenuState
{
	public var orientation(default, null):MenuOrientation;

	public var options(default, null):Array<String> = [];
	public var optionsTextGroup(default, null):FlxTypedSpriteGroup<MenuText> = new FlxTypedSpriteGroup<MenuText>();

	public var selection(default, null):Int = 0;
	public var selectionPiece(default, null):MenuSelectionPiece;

	public var menuCam(default, null):FlxCamera;
	public var menuCamFollow(default, null):FlxObject;
	public var menuCamEnabled:Bool = false;

	override public function new(orientation:MenuOrientation, ?bgColour:FlxColor = FlxColor.TRANSPARENT)
	{
		super(bgColour);

		this.orientation = orientation;

		this.handler = new IMenuStateHandler(this);
	}

	var handler:IMenuStateHandler;

	override public function create()
	{
		super.create();

		handler.setup(true);

		add(optionsTextGroup);
		add(selectionPiece);
	}

	public function changeSelection(amount:Int)
		handler.changeSelection(amount);

	public function updateUI()
		handler.updateUI();

	override function update(elapsed:Float)
	{
		super.update(elapsed);

		handler.handleControls();
	}

	public function acceptSelection()
	{
		trace(options[selection]);
	}

	public function leave() {}

	override function destroy()
	{
		super.destroy();

		handler.destroy();
	}
}
