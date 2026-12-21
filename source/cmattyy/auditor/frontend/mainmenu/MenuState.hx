package cmattyy.auditor.frontend.mainmenu;

import flixel.addons.input.FlxControlInputType;
import flixel.group.FlxSpriteGroup.FlxTypedSpriteGroup;
import flixel.text.FlxText;

class MenuState extends State
{
	var options:Array<MenuOptions> = [
		// High priority
		PLAY,
		// Low priority
		ABOUT,
		OPTIONS,
		#if sys
		// Low priority but very easy to do
		QUIT
		#end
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
		selectionPiece.y = -selectionPiece.height * 2;

		updateUI();

		// @:privateAccess {
		// 	trace(controls.inputsByAction);
		// 	controls.keys.set(LEFT,[]);
		// 	trace(controls.keys);
		// 	controls.replaceMappings();
		// 	trace(controls.inputsByAction);
		// }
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

		if (controls.justPressed.UP)
			changeSelection(-1);

		if (controls.justPressed.DOWN)
			changeSelection(1);

		if (controls.justPressed.ACCEPT)
			acceptSelection();
	}

	function acceptSelection()
	{
		trace(options[selection]);

		switch (options[selection])
		{
			case PLAY:
				FlxG.switchState(() -> new PlayState());

			case ABOUT:
				FlxG.switchState(() -> new AboutState());

			case OPTIONS:
				FlxG.switchState(() -> new OptionsState());

			case QUIT:
				#if sys
				Sys.exit(0);
				#end
		}
	}
}
