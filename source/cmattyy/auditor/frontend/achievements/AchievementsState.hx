package cmattyy.auditor.frontend.achievements;

class AchievementsState extends MenuState
{
	public var ingame:Bool = false;

	override public function new(ingame:Null<Bool>)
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

		TransitionState.switchState({nextState: (ingame) ? new PlayState() : new MainMenuState(),});
	}
}
