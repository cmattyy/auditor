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

		options = [DebugMenuMenuOptions.SEQ_VIEWER];
	}

	override function acceptSelection()
	{
		super.acceptSelection();

		switch (options[selection])
		{
			case DebugMenuMenuOptions.SEQ_VIEWER:
				TransitionState.switchState(
					{
						nextState: new SequenceViewerState(),
						clearCache: false,
					});

			case DebugMenuMenuOptions.SEQ_SCREENSHOTTER:
				TransitionState.switchState(
					{
						nextState: new SequenceScreenshotterState(),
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
