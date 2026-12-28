package cmattyy.auditor.frontend.options;

import flixel.text.FlxText;

class OptionsState extends MenuState
{
	public var ingame:NBool = false;

	var classOptions = [OptionsMenuOption.SCENES, OptionsMenuOption.CACHING,];

	var descriptionBox:Sprite;
	var descriptionText:FlxText;

	override public function new(ingame:NBool)
	{
		super(
			{
				optionText:
					{
						yOffset: Game.dimensionMultiplication(Height, 0.25),
						selectionDependentAlpha: true
					},
				menuCam:
					{
						enabled: true,
					}
			});

		options = [for (cls in classOptions) cls.option];
		this.ingame = ingame == true;

		// @:privateAccess {
		// 	controls.keys.set(LEFT,[]);
		// 	controls.replaceMappings();
		// }
	}

	override function create()
	{
		super.create();

		descriptionBox = new Sprite();
		descriptionBox.makeGraphicOptimized(1, 1, 0xFF111111);
		add(descriptionBox);

		descriptionText = new FlxText(0, 0, FlxG.width - 32);
		descriptionText.alignment = CENTER;
		add(descriptionText);

		updateUI();
	}

	override function updateUI()
	{
		super.updateUI();

		if (descriptionText == null) return;

		descriptionText.text = (classOptions[selection] == null) ? 'N / A' : classOptions[selection].description() ?? 'N / A';

		descriptionText.screenCenter(X);
		descriptionText.y = FlxG.height - descriptionText.height - 32;

		if (descriptionBox == null) return;

		descriptionBox.setGraphicSize(descriptionText.width + 16, descriptionText.height + 16);

		descriptionBox.x = descriptionText.getGraphicMidpoint().x;
		descriptionBox.y = descriptionText.getGraphicMidpoint().y;
	}

	override function acceptSelection()
	{
		super.acceptSelection();

		try
		{
			classOptions[selection]?.onSelect();
		}
		catch (e)
		{
			trace(e);
		}

		updateUI();
	}

	override function leave()
	{
		super.leave();

		TransitionState.switchState(
			{
				nextState: (ingame) ? new PlayState() : new MainMenuState(),
				clearCache: false,
			});
	}
}
