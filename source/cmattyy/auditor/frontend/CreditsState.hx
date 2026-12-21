package cmattyy.auditor.frontend;

class CreditsState extends State
{
	override function create()
	{
		super.create();
	}

	override function update(elapsed:Float)
	{
		super.update(elapsed);

		if (controls.justReleased.LEAVE)
			leave();
	}

	function leave()
	{
		FlxG.switchState(() -> new MainMenuState());
	}
}
