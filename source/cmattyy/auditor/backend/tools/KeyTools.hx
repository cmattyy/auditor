package cmattyy.auditor.backend.tools;

class KeyTools
{
	public static function isNull(key:NKey):Bool
		return '$key' == 'null';

	public static function filterOutNull(keys:NKeyArray):NKeyArray
		return (!keys.valid()) ? [] : [for (key in keys) if (!key.isNull()) key];

	public static function toStringList(keys:NKeyArray):NStringArray
		return (!keys.valid()) ? [] : [for (key in keys.filterOutNull()) if (!key.isNull()) key.toString()];

	public static function toReadableString(keys:NKeyArray):String
	{
		if (!keys.valid())
			return '';

		var str = '';

		if (keys.length == 1)
			return keys[0].toString();

		for (i => key in keys.filterOutNull())
		{
			str += key.toString();

			if (i < keys.length - 1)
				if (i == keys.length - 2)
					str += ' and';
				else
					str += ', ';
		}

		return str;
	}
}
