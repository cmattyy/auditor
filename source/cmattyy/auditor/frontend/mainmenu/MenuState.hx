package cmattyy.auditor.frontend.mainmenu;

import flixel.util.FlxColor;
import flixel.group.FlxSpriteGroup.FlxTypedSpriteGroup;
import flixel.text.FlxText;
import flixel.FlxState;

class MenuState extends FlxState
{
	var options:Array<MenuOptions> = [
		// High priority
		PLAY,
		// Low priority
		ABOUT,
		SETTINGS,
		// Low priority but very easy to do
		QUIT
	];

	public var optionsTextGroup(default, null):FlxTypedSpriteGroup<MenuText> = new FlxTypedSpriteGroup<MenuText>();

	public var selection(default, null):Int = 0;

	var selectionPiece:MenuSelectionPiece;

	override public function create()
	{
		super.create();

		var versionText = new FlxText(0, 0, 0, 'Auditor (v${Auditor.VERSION}) (INDEV)');
		add(versionText);
		versionText.alpha = 0.5;

		add(optionsTextGroup);

		for (i => option in options)
		{
			var optionText = new MenuText(this, option, i);
			optionsTextGroup.add(optionText);
			optionText.x = 32;
			optionText.yOffset = FlxG.height * 0.5;
		}

		add(selectionPiece = new MenuSelectionPiece(this));
		selectionPiece.x = 12;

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

		if (FlxG.keys.anyJustPressed([W, UP]))
			changeSelection(-1);
		if (FlxG.keys.anyJustPressed([S, DOWN]))
			changeSelection(1);
	}
}
