package cmattyy.auditor.frontend.mainmenu;

import flixel.text.FlxText;

class MainMenuState extends MenuState
{
	override public function new()
	{
		super({optionText: {yOffset: Game.dimensionMultiplication(Height, 0.45)}});

		options = [
			MenuOptions.NEW,
			MenuOptions.CREDITS,
			MenuOptions.OPTIONS,
			#if sys MenuOptions.QUIT, #end
		];

		if (Save.instance.data?.sequencePath != null)
			options.insert(1, MenuOptions.CONTINUE);
	}

	override function create()
	{
		super.create();

		var titleText:FlxText = new FlxText(0, 0, 0, 'Auditor', 64);
		add(titleText);
		titleText.setPosition(titleText.size * 0.5, titleText.size);

		var versionText = new FlxText(titleText.x, titleText.y + titleText.height * 0.9, 0, 'v${Game.VERSION}', 8);
		add(versionText);
		versionText.alpha = 0.25;
		#if GIT_INFO
		versionText.text += ' (${Game.GIT_BRANCH} : ${Game.GIT_COMMIT})';
		#end

		var creditText = new FlxText(0, 0, 0, 'Made by CMattyy');
		add(creditText);
		creditText.alpha = 0.25;
		creditText.x = creditText.size;
		creditText.y = Game.HEIGHT - creditText.height - creditText.size;
	}

	override function acceptSelection()
	{
		super.acceptSelection();

		switch (options[selection])
		{
			case MenuOptions.NEW:
				Save.instance.data.sequencePath = Save.instance.data.startingSequencePath = null;
				TransitionState.switchState({nextState: new PlayState(),});

			case MenuOptions.CONTINUE:
				Save.instance.data.startingSequencePath = Save.instance.data.sequencePath;
				TransitionState.switchState({nextState: new PlayState(),});

			case MenuOptions.CREDITS:
				TransitionState.switchState({nextState: new CreditsState(),});

			case MenuOptions.OPTIONS:
				TransitionState.switchState({nextState: new OptionsState(false),});

			case MenuOptions.QUIT:
				Save.instance.flush();
				#if sys Sys.exit(0); #end
		}
	}
}
