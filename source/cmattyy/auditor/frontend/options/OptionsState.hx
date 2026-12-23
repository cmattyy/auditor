package cmattyy.auditor.frontend.options;

class OptionsState extends MenuState
{
	public var ingame:Bool = false;

	override public function new(ingame:Null<Bool>)
	{
		super();

		options = [];
		this.ingame = ingame == true;

		// @:privateAccess {
		// 	trace(controls.inputsByAction);
		// 	controls.keys.set(LEFT,[]);
		// 	trace(controls.keys);
		// 	controls.replaceMappings();
		// 	trace(controls.inputsByAction);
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

		TransitionState.switchState({nextState: (ingame) ? new PlayState() : new MainMenuState(),});
	}
}
