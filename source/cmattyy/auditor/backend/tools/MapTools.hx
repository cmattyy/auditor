package cmattyy.auditor.backend.tools;

class MapTools
{
	public static function mapLength<A, B>(map:Map<A, B>):Null<Int>
		return (map == null) ? 0 : [for (b in map) b].length;

	public static function arrayMapLength<A, B>(map:Map<A, Array<B>>):Null<Int>
	{
		var count = 0;

		if (map != null)
			for (b in map)
				for (asset in b)
					count++;

		return count;
	}
}
