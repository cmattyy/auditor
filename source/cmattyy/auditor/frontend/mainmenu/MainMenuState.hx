package cmattyy.auditor.frontend.mainmenu;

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
