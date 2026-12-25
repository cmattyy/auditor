package cmattyy.auditor.frontend.medals;

class MedalsState extends MenuState
{
	public var ingame:NBool = false;

	override public function new(ingame:NBool)
	{
		super();

		options = [];
		this.ingame = ingame == true;
	}

	override function acceptSelection()
	{
		super.acceptSelection();

		// open prompt (substate) showing off achievement info
		switch (options[selection]) {}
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
