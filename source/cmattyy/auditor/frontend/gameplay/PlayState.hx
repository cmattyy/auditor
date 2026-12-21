package cmattyy.auditor.frontend.gameplay;

class PlayState extends State
{
	override function create()
	{
		super.create();
	}

	override function update(elapsed:Float)
	{
		super.update(elapsed);

		if (controls.justPressed.LEAVE)
			leave();
	}

	function leave()
	{
		FlxG.switchState(() -> new MainMenuState());
	}
}
