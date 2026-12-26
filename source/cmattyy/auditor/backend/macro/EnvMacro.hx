package cmattyy.auditor.backend.macro;

import haxe.macro.Context;

class EnvMacro
{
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

			env.set(key, value);
		}

		return macro $v{env};
		#else
		return macro $v{[]};
		#end
	}
}
