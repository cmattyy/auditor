package cmattyy.auditor.frontend.options;

class OptionsState extends MenuState
{
	public var ingame:NBool = false;

	override public function new(ingame:NBool)
	{
		super();

		options = [];
		this.ingame = ingame == true;

		// @:privateAccess {
		// 	controls.keys.set(LEFT,[]);
		// 	controls.replaceMappings();
		// }
	}

	override function acceptSelection()
	{
		super.acceptSelection();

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
