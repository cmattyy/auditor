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

		if (controls.justReleased.LEAVE)
			pause();
	}

	function pause()
	{
		openSubState(new PauseSubState());
	}
}
