package cmattyy.auditor.backend.macro;

import haxe.crypto.BaseCode;
import haxe.crypto.Adler32;
import haxe.io.Bytes;
import haxe.crypto.Base64;
import haxe.macro.Context;

class EnvMacro
{
	static var _ = 'abcdefghijklmnopqrstuvwxyz0123456789!@#$%^&*()`~-_=+[]{}|;\':,.<>';

	public static macro function parseEnvironmentFile(file:String)
	{
		if (Context.defined('display')) return macro '';

		#if sys
		if (!FileSystem.exists(file)) return macro $v{[]};

		var parsed = File.getContent(file).split('\n');

		var env:Map<String, Dynamic> = [];

		for (line in parsed)
		{
			line = line.trim();

			if (line.startsWith('#') || line.length < 1) continue;

			var splitLine = line.split('=');

			var key:String = splitLine[0];

			splitLine.remove(key);
			var value:String = splitLine.join('=');

			for (keyInfo in [['ITCH_IO', 'itch_io'], ['GAME_JOLT', 'game_jolt']]) if (key.startsWith(keyInfo[0]))
			{
				if (!Context.defined(keyInfo[1])) value = null;
				else value = BaseCode.encode(value, _);
			}

			if (value != null) env.set(key, value);
		}

		return macro $v{env};
		#else
		return macro $v{[]};
		#end
	}
}
