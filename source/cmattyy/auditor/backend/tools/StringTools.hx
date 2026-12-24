package cmattyy.auditor.backend.tools;

class StringTools
{
	public static function linebreakSplit(str:String, includeEmptySpace:NBool = true):NStringArray
	{
		if (str == null)
			return [];

		return [
			for (line in str?.split('\n') ?? [])
				if (line != null && line.trim() != null && line.trim().length > 0) line else if (includeEmptySpace) line
		];
	}
}
