package cmattyy.auditor.backend.tools;

import json2object.JsonParser;
import haxe.io.Path;
import lime.utils.Assets;

class PathTools
{
	public static function file(str:String):String return new Path(str).file;

	public static function path(str:String):String return 'assets/$str';

	public static function ext(str:String, ext:String):String return '$str.$ext';

	public static function gameplayPath(str:String):String return 'gameplay/$str'.path();

	public static function gameplayEndingPath(str:String):String return 'endings/$str'.gameplayPath();
	
	public static function gameplayEndingDataPath(str:String):String return 'data/$str'.gameplayEndingPath();
	
	public static function gameplayEndingSoundPath(str:String):String return 'sound/$str'.gameplayEndingPath();

	public static function gameplayScenesPath(str:String):String return 'scenes/$str'.gameplayPath();

	public static function gameplaySequencesPath(str:String):String return 'sequences/$str'.gameplayPath();

	public static function gameplaySoundscapesPath(str:String):String return 'soundscapes/$str'.gameplayPath();

	public static function gameplaySoundscapesDataPath(str:String):String return 'data/$str'.gameplaySoundscapesPath();

	public static function gameplaySoundscapesSoundPath(str:String):String return 'sound/$str'.gameplaySoundscapesPath();

	public static function uiPath(str:String):String return 'ui/$str'.path();

	public static function uiSoundPath(str:String):String return 'sound/$str'.uiPath();

	public static function uiGameplaySoundPath(str:String):String return 'gameplay/$str'.uiSoundPath();

	public static function uiSoundEndingPath(str:String):String return 'ending/$str'.uiSoundPath();

	public static function uiTouchPath(str:String):String return 'touch/$str'.uiPath();

	public static function uiMainmenuPath(str:String):String return 'mainmenu/$str'.uiPath();

	public static function txtExt(str:String):String return '$str'.ext('txt');

	public static function audioExt(str:String):String return '$str'.ext(#if web 'mp3' #else 'ogg' #end);

	public static function jsonExt(str:String):String return '$str'.ext('json');

	public static function pngExt(str:String):String return '$str'.ext('png');

	public static function exists(path:String):NBool return Assets.exists(path);

	public static function getText(path:String):String
	{
		try
		{
			#if sys
			return File.getContent(path);
			#else
			return Assets.getText(path);
			#end
		}
		catch (e)
		{
			'Text grabbing error: $e'.log();
			return null;
		}
	}

	public static function jsonParse(data:String):NDynamic
	{
		try
		{
			var parser = new JsonParser<NDynamic>(null, null, NONE, true);
			parser.fromJson(data, null);

			if (parser.errors.length > 0) throw parser.errors;

			return parser.value;
		}
		catch (e)
		{
			'$data parsing error: $e'.log();
			return null;
		}
	}

	public static function getJson(path:String):NDynamic return path.getText().jsonParse();

	public static function readDirectory(directory:String, ?recursive:NBool = true)
	{
		#if sys
		if (!FileSystem.exists(directory)) return [];

		var files:NStringArray = [];

		for (file in FileSystem.readDirectory(directory))
		{
			var path = '${Path.removeTrailingSlashes(directory)}/$file';

			if (FileSystem.isDirectory(path))
			{
				if (recursive) for (subpath in path.readDirectory()) files.push(subpath);
			}
			else files.push(path);
		}

		return files;
		#else
		return Assets.list().filter(p -> return p.startsWith(directory) && (recursive ? true : new Path(p).dir == directory));
		#end
	}
}
