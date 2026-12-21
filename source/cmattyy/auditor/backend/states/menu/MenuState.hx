package cmattyy.auditor.backend.states.menu;

import flixel.text.FlxText;
import flixel.group.FlxSpriteGroup.FlxTypedSpriteGroup;

class MenuState extends State
{
	public var orientation(default, null):MenuOrientation;

	override public function new(orientation:MenuOrientation)
	{
		super();

		this.orientation = orientation;
	}

	var options:Array<String> = [];

	public var optionsTextGroup(default, null):FlxTypedSpriteGroup<MenuText> = new FlxTypedSpriteGroup<MenuText>();

	public var selection(default, null):Int = 0;

	var selectionPiece:MenuSelectionPiece;

	override public function create()
	{
		super.create();

		trace('Menu Orientation: $orientation');
		trace('Menu Options: $options');

		var versionText = new FlxText(0, 0, 0, 'Auditor (v${Auditor.VERSION}) (INDEV)');
		add(versionText);
		versionText.alpha = 0.5;

		add(optionsTextGroup);

		for (i => option in options)
		{
			var optionText = new MenuText(this, option, i);
			optionsTextGroup.add(optionText);

			optionText.xOffset = 32;
			optionText.yOffset = FlxG.height * 0.5;
		}

		add(selectionPiece = new MenuSelectionPiece(this));

		selectionPiece.xOffset = 12 * ((orientation == HORIZONTAL) ? -1 : 1);
		selectionPiece.y = -selectionPiece.height * 2;

		updateUI();
	}

	function changeSelection(amount:Int)
	{
		selection += amount;

		final max = optionsTextGroup.members.length - 1;

		if (selection < 0)
			selection = max;
		if (selection > max)
			selection = 0;

		updateUI();
	}

	function updateUI()
	{
		for (optionText in optionsTextGroup)
			optionText.updateText();

		selectionPiece.updatePiece();
	}

	override function update(elapsed:Float)
	{
		super.update(elapsed);

		if (orientation == VERTICAL)
		{
			if (controls.justPressed.UP)
				changeSelection(-1);

			if (controls.justPressed.DOWN)
				changeSelection(1);
		}

		if (orientation == HORIZONTAL)
		{
			if (controls.justPressed.LEFT)
				changeSelection(-1);

			if (controls.justPressed.RIGHT)
				changeSelection(1);
		}

		if (controls.justPressed.ACCEPT)
			acceptSelection();

		if (controls.justPressed.LEAVE)
			leave();
	}

	function acceptSelection()
	{
		trace(options[selection]);
	}

	function leave() {}
}
