package cmattyy.auditor.backend.game;

import lime.app.Application;
import flixel.input.mouse.FlxMouse;

class Game
{
	public static var RELEASE(get, never):String;

	static function get_RELEASE():String return DefineMacro.getDefineValue('RELEASE', '0.0');

	public static var VERSION(get, never):String;

	static function get_VERSION():String return Application.current.meta.get('version');

	public static var VERSION_STRING(get, never):String;

	static function get_VERSION_STRING():String
	{
		var str = 'r$RELEASE (v$VERSION';

		var VERSION_PLUS = DefineMacro.getDefineValue('VERSION_PLUS');

		if (VERSION_PLUS != null && VERSION_PLUS != '0')
			str += '+$VERSION_PLUS';

		#if debug
		if (ITCH_IO) str += '_ii';
		if (GAME_JOLT) str += '_gj';
		#end

		#if playtest
		str += '_pt';
		#end

		str += ')';

		#if GIT_INFO
		str += ' (${Game.GIT_STRING})';
		#end

		return str;
	}

	public static var TIME(get, never):NFloat;

	static function get_TIME():NFloat return Auditor.TIME;

	public static var MAIN_THREAD(get, never):FunctionQueuer;

	static function get_MAIN_THREAD():FunctionQueuer return Auditor.MAIN_THREAD;

	static var ENV(get, never):Map<String, Dynamic>;

	static function get_ENV():Map<String, Dynamic> return Auditor.ENV;

	public static var WIDTH(get, never):NFloat;

	static function get_WIDTH():NFloat return FlxG.width;

	public static var HEIGHT(get, never):NFloat;

	static function get_HEIGHT():NFloat return FlxG.height;

	public static var MOUSE(get, never):FlxMouse;

	static function get_MOUSE():FlxMouse return FlxG.mouse;

	public static var MOUSE_ENABLED(get, set):NBool;

	static function get_MOUSE_ENABLED():NBool return MOUSE.enabled;

	static function set_MOUSE_ENABLED(enabled:NBool):NBool return MOUSE.enabled = MOUSE.visible = enabled;

	public static var GIT_STRING(get, never):String;

	static function get_GIT_STRING():String return #if GIT_INFO '${Game.GIT_BRANCH} : ${Game.GIT_COMMIT}'; #else ''; #end

	public static var GIT_COMMIT(get, never):String;

	static function get_GIT_COMMIT():String #if GIT_INFO return GitMacro.getCommit(); #else return ''; #end

	public static var GIT_BRANCH(get, never):String;

	static function get_GIT_BRANCH():String #if GIT_INFO return GitMacro.getBranch(); #else return ''; #end

	public static var GIT_HAS_LOCAL_CHANGES(get, never):Bool;

	static function get_GIT_HAS_LOCAL_CHANGES():NBool #if GIT_INFO return GitMacro.getHasLocalChanges(); #else return false; #end

	public static var STARTING_SEQUENCE:String = null;

	static var dimensionMultiplicationCache:NArray<GameDimensionMultCacheEntry> = [];

	public static function dimensionMultiplication(dimension:GameDimension, multiplication:NFloat = 1):NFloat
	{
		if (dimensionMultiplicationCache == null) dimensionMultiplicationCache = [];

		var negative = 1;
		if (multiplication < 0)
		{
			multiplication = Math.abs(multiplication);
			negative = -1;
		}

		for (entry in dimensionMultiplicationCache) if (entry.dimension == dimension && entry.multiplication == multiplication) return entry.value * negative;

		var entry:GameDimensionMultCacheEntry =
			{
				dimension: dimension,
				value: null,
				multiplication: multiplication
			};

		switch (dimension)
		{
			case Width:
				entry.value = WIDTH * multiplication;
				dimensionMultiplicationCache.push(entry);
				return entry.value * negative;

			case Height:
				entry.value = HEIGHT * multiplication;
				dimensionMultiplicationCache.push(entry);
				return entry.value * negative;
		}

		return null;
	}

	public static function dimensionMultiplications(multiplication:NFloat = 1):NFloatArray
	{
		return [
			dimensionMultiplication(Width, multiplication),
			dimensionMultiplication(Height, multiplication)
		];
	}

	public static function close(forceClose:NBool = false, save:NBool = true)
	{
		var performSave = () -> if (save) Save.instance.flush();

		#if sys
		performSave();
		Sys.exit(0);
		#elseif web
		if (forceClose || Browser.window.confirm('Would you like to close the tab?'))
		{
			performSave();
			Browser.window.close();
		}
		#end
	}

	public static var ITCH_IO(get, never):NBool;

	static function get_ITCH_IO():NBool return #if itch_io true #else false #end;

	public static var GAME_JOLT(get, never):NBool;

	static function get_GAME_JOLT():NBool return #if game_jolt true #else false #end;

	public static function getEnvKey(key:String):Dynamic
	{
		if (key.startsWith('ITCH_IO') && !ITCH_IO) return null;
		if (key.startsWith('GAME_JOLT') && !GAME_JOLT) return null;

		return ENV?.get(key) ?? null;
	}
}
