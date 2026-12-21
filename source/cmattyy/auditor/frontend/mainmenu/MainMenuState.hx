package cmattyy.auditor.frontend.mainmenu;

import flixel.text.FlxText;

class MainMenuState extends MenuState
{
	override public function new()
	{
		super(VERTICAL);

		options = [
			MenuOptions.PLAY,
			MenuOptions.CREDITS,
			MenuOptions.OPTIONS,
			#if sys MenuOptions.QUIT, #end
		];
	}

	override function create()
	{
		super.create();

		var titleText:FlxText = new FlxText(0, 0, 0, 'Auditor', 64);
		add(titleText);
		titleText.setPosition(titleText.size * 0.5, titleText.size);

		var versionText = new FlxText(titleText.x, titleText.y + titleText.height * 0.9, 0, '(v${Auditor.VERSION})', 8);
		add(versionText);
		versionText.alpha = 0.25;

		var creditText = new FlxText(0, 0, 0, 'Made by CMattyy');
		add(creditText);
		creditText.alpha = 0.25;
		creditText.x = creditText.size;
		creditText.y = FlxG.height - creditText.height - creditText.size;
	}

	override function acceptSelection()
	{
		super.acceptSelection();

		switch (options[selection])
		{
			case MenuOptions.PLAY:
				FlxG.switchState(() -> new PlayState());
			case MenuOptions.CREDITS:
				FlxG.switchState(() -> new CreditsState());
			case MenuOptions.OPTIONS:
				FlxG.switchState(() -> new OptionsState());
			case MenuOptions.QUIT:
				#if sys Sys.exit(0); #end
		}
	}
}
