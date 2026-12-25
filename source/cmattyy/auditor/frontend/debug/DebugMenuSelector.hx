package cmattyy.auditor.frontend.debug;

class DebugMenuSelector extends MenuState
{
	override public function new()
	{
		super(
			{
				menuCam:
					{
						enabled: true
					},
				optionText:
					{
						yOffset: 0,
					}
			});

		options = [DebugMenuMenuOptions.SEQVIEWER,];
	}

	override function acceptSelection()
	{
		super.acceptSelection();

		switch (options[selection])
		{
			case DebugMenuMenuOptions.SEQVIEWER:
				TransitionState.switchState(
					{
						nextState: new SequenceViewerState(),
						clearCache: false,
					});
		}
	}

	override function leave()
	{
		super.leave();
		TransitionState.switchState(
			{
				nextState: new MainMenuState(),
				clearCache: false,
			});
	}
}
