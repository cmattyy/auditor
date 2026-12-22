package cmattyy.auditor.frontend.gameplay.ending;

import lime.app.Application;
import flixel.text.FlxText;

class EndingState extends MenuState
{
	var ending:String;
	var data:EndingData;

	var endingText:FlxText;

	override public function new(ending:String)
	{
		super({
			optionText: {
				yOffset: Game.dimensionMultiplication(Height, 0.7),
			}
		});

		options = [EndingMenuOptions.NEW, EndingMenuOptions.RESTART, EndingMenuOptions.LEAVE,];

		this.ending = ending;
		this.data = ending.gameplayEndingsPath().jsonExt().getJson();
	}

	override function create()
	{
		super.create();

		endingText = new FlxText(16, 16, Game.WIDTH - 32, 'Lorem', 32);
		add(endingText);

		endingText.text = data.text ?? 'Ending : $ending';
		endingText.size = data.size ?? 32;

		Application.current.onExit.add(resetPath, false, 1);
	}

	override function acceptSelection()
	{
		super.acceptSelection();

		Application.current.onExit.remove(resetPath);

		switch (options[selection])
		{
			case EndingMenuOptions.NEW:
				Save.instance.data.sequencePath = Save.instance.data.startingSequencePath = null;
				FlxG.switchState(() -> new PlayState());

			case EndingMenuOptions.RESTART:
				Save.instance.data.sequencePath = Save.instance.data.startingSequencePath;
				FlxG.switchState(() -> new PlayState());

			case EndingMenuOptions.LEAVE:
				resetPath(0);
				FlxG.switchState(() -> new MainMenuState());
		}
	}

	function resetPath(l:Int)
	{
		Save.instance.data.sequencePath = Save.instance.data.startingSequencePath = null;
	}
}
