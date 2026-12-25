package cmattyy.auditor.backend.tools;

class ArrayTools
{
	public static function valid<A>(array:NArray<Null<A>>):Bool return array != null && array.length > 0;

	/**
	 * `concat` confuses me so I made this
	**/
	public static function merge<A>(a:NArray<Null<A>>, b:NArray<Null<A>>):Array<A>
	{
		var c:NArray<Null<A>> = [];

		for (array in [a, b]) if (array.valid()) for (element in array) c.push(element);

		return c;
	}
}
