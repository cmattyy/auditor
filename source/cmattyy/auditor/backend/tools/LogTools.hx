package cmattyy.auditor.backend.tools;

import haxe.io.Path;
import haxe.Log;
import haxe.PosInfos;

class LogTools
{
	public static function formatOutput(message:NDynamic, ?infos:PosInfos)
	{
		if (infos == null) return '$message';

		if (infos.fileName == null) return '[$infos] $message';

		return '[${new Path(infos.fileName).file}.hx:' + '${infos.lineNumber}'.rpad(' ', 3) + '] $message';
	}

	public static function log(message:NDynamic, ?infos:PosInfos)
	{
		var str = formatOutput(message, infos);

		function perform()
		{
			#if js
			Browser.console.log(str);
			#elseif lua
			untyped __define_feature__("use._hx_print", _hx_print(str));
			#elseif sys
			Sys.println(str);
			#else
			throw new haxe.exceptions.NotImplementedException()
			#end
		}

		if (Game.MAIN_THREAD == null) perform();
		else Game.MAIN_THREAD.add(perform);
	}
}
