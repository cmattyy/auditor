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

		var versionText = new FlxText(titleText.x, titleText.y + titleText.height * 0.9, 0, 'v${Game.VERSION} (${Game.GIT_BRANCH} : ${Game.GIT_COMMIT})', 8);
		add(versionText);
		versionText.alpha = 0.25;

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

				FlxG.switchState(() -> new TransitionState({
					previousState: this,
					nextState: new PlayState(),
				}));

			case MenuOptions.CONTINUE:
				Save.instance.data.startingSequencePath = Save.instance.data.sequencePath;

				FlxG.switchState(() -> new TransitionState({
					previousState: this,
					nextState: new PlayState(),
				}));

			case MenuOptions.CREDITS:
				FlxG.switchState(() -> new CreditsState());

			case MenuOptions.OPTIONS:
				FlxG.switchState(() -> new OptionsState(false));

			case MenuOptions.QUIT:
				#if sys Sys.exit(0); #end
		}
	}
}
