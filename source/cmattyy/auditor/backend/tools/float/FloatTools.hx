package cmattyy.auditor.backend.tools.float;

import flixel.math.FlxMath;

class FloatTools
{
	public static function convert(params:FloatConvertParams):Null<Float>
	{
		if (params == null || params.float == null || params.conversion == null)
			return params?.float ?? null;

		if (!(params?.decimalRound ?? true))
			return params.conversion(params.float);

		var round = (amt) -> FlxMath.roundDecimal(params.conversion(params.float), amt);

		var decimals = params?.decimalRoundStart ?? 1;
		var max = params?.decimalRoundMax ?? 10;

		while (round(decimals) == 0 && decimals < max)
			decimals += params?.decimalRoundInc ?? 1;

		return round(decimals);
	}
}
