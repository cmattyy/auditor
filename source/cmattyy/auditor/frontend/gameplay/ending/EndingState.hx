package cmattyy.auditor.frontend.gameplay.ending;

import lime.app.Application;
import flixel.text.FlxText;

class EndingState extends MenuState
{
	var ending:String;
	var data:EndingData;

	override public function new(ending:String)
	{
		super(
			{
				optionText:
					{
						yOffset: Game.dimensionMultiplication(Height, 0.7),
					}
			});

		options = [EndingMenuOptions.NEW, EndingMenuOptions.RESTART, EndingMenuOptions.LEAVE,];

		this.ending = ending;
		this.data = ending.gameplayEndingDataPath().jsonExt().getJson();
	}

	override function create()
	{
		super.create();

		WindowTools.setTitleSuffix('Ending : $ending');

		var endingText = new FlxText(16, 16, Game.WIDTH - 32, 'Lorem', 32);
		add(endingText);

		endingText.text = data?.text ?? 'Ending : $ending';
		endingText.size = data?.size ?? 32;

		Application.current.onExit.add(resetPath, false, 1);

		if (data?.event != null) switch (data.event?.event?.toLowerCase())
		{
			case 'sound':
				if (data.event?.data == null || data.event?.data?.filename == null) return;
				SoundManager.playPersistingSound(data.event.data);
		}
	}

	override function acceptSelection()
	{
		super.acceptSelection();

		Application.current.onExit.remove(resetPath);

		switch (options[selection])
		{
			case EndingMenuOptions.NEW:
				Save.instance.data.sequencePath = Save.instance.data.startingSequencePath = null;
				TransitionState.switchState(
					{
						nextState: new PlayState(),
					});

			case EndingMenuOptions.RESTART:
				Save.instance.data.sequencePath = Save.instance.data.startingSequencePath;
				TransitionState.switchState(
					{
						nextState: new PlayState(),
					});

			case EndingMenuOptions.LEAVE:
				if (ending.toLowerCase().startsWith('unfinished')) resetPath();

				TransitionState.switchState(
					{
						nextState: new MainMenuState(),
					});
		}
	}

	function resetPath(?l:NInt)
	{
		Save.instance.data.sequencePath = Save.instance.data.startingSequencePath = null;
	}
}
