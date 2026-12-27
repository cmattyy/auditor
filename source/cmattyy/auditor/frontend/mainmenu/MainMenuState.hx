package cmattyy.auditor.frontend.mainmenu;

import flixel.text.FlxText;

class MainMenuState extends MenuState
{
	var exaudi:Sprite;

	override public function new()
	{
		var options = [
			MainMenuOptions.NEW,
			// MainMenuOptions.MEDALS,
			MainMenuOptions.CREDITS,
			// MainMenuOptions.OPTIONS,
			MainMenuOptions.QUIT,
		];

		if (Save.instance.data?.sequencePath?.valid()) options.insert(1, MainMenuOptions.CONTINUE);

		super(
			{
				optionText:
					{
						yOffset: Game.dimensionMultiplication(Height, ((options.length > 5) ? 0.35 : 0.457))
					},
			});

		this.options = options;
	}

	override function queryAssets(type:TransitionAssetType):NStringArray
	{
		switch (type)
		{
			case IMAGE:
				return ['icon'.uiMainmenuPath().pngExt(), 'exaudi'.uiMainmenuPath().pngExt(),];

			default:
		}

		return super.queryAssets(type);
	}

	override function create()
	{
		super.create();

		var titleText = new FlxText(0, 0, 0, 'Auditor', 64);
		add(titleText);
		titleText.setPosition(titleText.size * 0.5, titleText.size);

		add(new Sprite().applyParams(
			{
				graphic: 'icon'.uiMainmenuPath().pngExt(),
				position: [titleText.x + (titleText.width * 0.666), titleText.y + (titleText.height * 0.25)],
			}));

		add(exaudi = new Sprite().applyParams(
			{
				graphic: 'exaudi'.uiMainmenuPath().pngExt(),
				center: [false, true],
				rescale: true,
				newWidth: 180
			}));
		exaudi.x = FlxG.width - (exaudi.width * 0.8);

		var labelText = new FlxText(0, 0, 0, 'PROTOTYPE', 16);
		add(labelText);
		labelText.setPosition(titleText.x + titleText.width - labelText.width, titleText.y + titleText.height * 1.05);

		var versionText = new FlxText(titleText.x, titleText.y + titleText.height * 0.9, 0, 'v${Game.VERSION_STRING}', 8);
		add(versionText);
		versionText.alpha = 0.25;

		var creditText = new FlxText(0, 0, 0, 'Made by CMattyy');
		add(creditText);
		creditText.alpha = 0.25;
		creditText.x = creditText.size;
		creditText.y = Game.HEIGHT - creditText.height - creditText.size;

		var gamejoly = new Sprite().applyParams(
			{
				interactive: true,
				graphic: 'gamejoly'.uiMainmenuPath().pngExt(),
				position: [FlxG.width, FlxG.height],
				rescale: true,
				newWidth: 32,
				newHeight: 32,
			});

		var itchio = new Sprite().applyParams(
			{
				interactive: true,
				graphic: 'itchio'.uiMainmenuPath().pngExt(),
				position: [FlxG.width, FlxG.height],
				rescale: true,
				newWidth: 32,
				newHeight: 32,
			});

		var github = new Sprite().applyParams(
			{
				interactive: true,
				graphic: 'github'.uiMainmenuPath().pngExt(),
				position: [FlxG.width, FlxG.height],
				rescale: true,
				newWidth: 32,
				newHeight: 32,
			});
		
			github.x -= github.width * 4.5;
			gamejoly.x -= gamejoly.width * 3;
			itchio.x -= itchio.width * 1.5;
			
			github.y -= gamejoly.height * 1.5;
			gamejoly.y -= gamejoly.height * 1.5;
			itchio.y -= itchio.height * 1.5;

		github.onClick.add(() ->
		{
			FlxG.openURL('https://github.com/cmattyy/auditor');

		});
		gamejoly.onClick.add(() ->
		{
			FlxG.openURL('https://gamejolt.com/games/auditor/1137237');

		});
		itchio.onClick.add(() ->
		{
			FlxG.openURL('https://cmattyy.itch.io/auditor');
		});

		add(github);
		add(gamejoly);
		add(itchio);

		mouseEnabled = true;
	}

	override function acceptSelection()
	{
		super.acceptSelection();

		switch (options[selection])
		{
			case MainMenuOptions.NEW:
				Save.instance.data.sequencePath = Save.instance.data.startingSequencePath = null;
				TransitionState.switchState(
					{
						nextState: new PlayState(),
					});

			case MainMenuOptions.CONTINUE:
				Save.instance.data.startingSequencePath = Save.instance.data.sequencePath;
				TransitionState.switchState(
					{
						nextState: new PlayState(),
					});

			case MainMenuOptions.MEDALS:
				TransitionState.switchState(
					{
						nextState: new MedalsState(false),
						clearCache: false,
					});

			case MainMenuOptions.CREDITS:
				TransitionState.switchState(
					{
						nextState: new CreditsState(),
						clearCache: false,
					});

			case MainMenuOptions.OPTIONS:
				TransitionState.switchState(
					{
						nextState: new OptionsState(false),
						clearCache: false,
					});

			case MainMenuOptions.QUIT:
				Game.close();
		}
	}

	override function update(elapsed:Float)
	{
		super.update(elapsed);

		exaudi.alpha = Math.sin(Game.TIME) * 0.05;

		if (controls.justReleased.DEBUG_MENU) TransitionState.switchState(
			{
				nextState: new DebugMenuSelector(),
				clearCache: false
			});
	}
}
