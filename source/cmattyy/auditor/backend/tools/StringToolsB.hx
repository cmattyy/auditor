package cmattyy.auditor.backend.tools;

class StringToolsB
{
	public static function linebreakSplit(str:String, includeEmptySpace:NBool = true):NStringArray
	{
		if (str == null) return [];

		return [
			for (line in str?.split('\n') ?? [])
			{
				if (line.validTrim()) line; else if (includeEmptySpace) line;
			}
		];
	}

	public static function valid(str:String):Bool return str != null && str.length > 0;

	public static function validTrim(str:String):Bool return str != null && str.length > 0 && str.trim().length > 0;
}
