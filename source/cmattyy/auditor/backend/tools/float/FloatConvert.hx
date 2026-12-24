package cmattyy.auditor.backend.tools.float;

class FloatConvert
{
	public var float(default, null):NFloat;
	public var conversion(default, null):NAAFunc<NFloat>;

	public var decimalRound(default, null):NBool;

	public var decimalRoundStart(default, null):NInt;
	public var decimalRoundInc(default, null):NInt;
	public var decimalRoundMax(default, null):NInt;

	public function new(float:NFloat, ?conversion:NAAFunc<Float>)
	{
		setFloat(float);
		setConversion(conversion);
	}

	public function setFloat(float:NFloat):FloatConvert
	{
		this.float = float;
		return this;
	}

	public function setConversion(conversion:NAAFunc<Float>):FloatConvert
	{
		this.conversion = conversion;
		return this;
	}

	public function setDecimalRound(decimalRound:NBool):FloatConvert
	{
		this.decimalRound = decimalRound;
		return this;
	}

	public function setDecimalRoundStart(decimalRoundStart:NInt):FloatConvert
	{
		this.decimalRoundStart = decimalRoundStart;
		return this;
	}

	public function setDecimalRoundInc(decimalRoundInc:NInt):FloatConvert
	{
		this.decimalRoundInc = decimalRoundInc;
		return this;
	}

	public function setDecimalRoundMax(decimalRoundMax:NInt):FloatConvert
	{
		this.decimalRoundMax = decimalRoundMax;
		return this;
	}
}
