package cmattyy.auditor.backend.tools;

class MapTools
{
	public static function mapLength<A, B>(map:Map<A, B>):NInt
		return (map == null) ? 0 : [for (b in map) b].length;

	public static function arrayMapLength<A, B>(map:Map<A, NArray<B>>):NInt
	{
		var count = 0;

		if (map != null)
			for (b in map)
				for (asset in b)
					count++;

		return count;
	}

	public static function toArray_A<A, B>(map:Map<A, B>):NArray<A>
		return [for (a => b in map) a];

	public static function toArray_B<A, B>(map:Map<A, B>):NArray<B>
		return [for (a => b in map) b];
}
