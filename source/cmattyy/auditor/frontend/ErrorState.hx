package cmattyy.auditor.frontend;

import flixel.text.FlxText;

class ErrorState extends State
{
	var error(default, null):String;

	override public function new(error:String)
	{
		super();

		this.error = error;
	}

	override function create()
	{
		super.create();

		var endingText = new FlxText(16, 16, Game.WIDTH - 32,
			'Error:\n$error\n\nPress any of the following (${controls.getKeyReadableStringList(LEAVE)}) to leave', 32);
		add(endingText);
		endingText.alignment = CENTER;
		endingText.screenCenter();
	}

	override function update(elapsed:Float)
	{
		super.update(elapsed);

		if (controls.justReleased.LEAVE) TransitionState.switchState(
			{
				nextState: new MainMenuState(),
			});
	}
}
