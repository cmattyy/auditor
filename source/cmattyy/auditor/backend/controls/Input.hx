package cmattyy.auditor.backend.controls;


// IF I could make these fucking "@:inputs" fields not look absolutely horendous I WOULD.
// BUT FOR SOME FUCKING REASON
// WHEN I TRY TO INPUT FLXKEY
// IT GETS FUCKING IGNORED
// SO I HAVE TO DO THIS FUCKING INLINE SHIT
enum Input
{
	@:inputs([flixel.input.keyboard.FlxKey.LEFT, flixel.input.keyboard.FlxKey.A])
	LEFT;

	@:inputs([flixel.input.keyboard.FlxKey.DOWN, flixel.input.keyboard.FlxKey.S])
	DOWN;

	@:inputs([flixel.input.keyboard.FlxKey.UP, flixel.input.keyboard.FlxKey.W])
	UP;

	@:inputs([flixel.input.keyboard.FlxKey.RIGHT, flixel.input.keyboard.FlxKey.D])
	RIGHT;

	@:inputs([flixel.input.keyboard.FlxKey.ENTER])
	ACCEPT;

	@:inputs([flixel.input.keyboard.FlxKey.ESCAPE])
	LEAVE;

	@:inputs([flixel.input.keyboard.FlxKey.SEVEN])
	DEBUG_MENU;

	@:inputs([flixel.input.keyboard.FlxKey.F1])
	CREDITS_RELOAD;

	@:inputs([flixel.input.keyboard.FlxKey.F3])
	SCREENSHOT;

	@:inputs([flixel.input.keyboard.FlxKey.F5])
	DEBUG;
}
