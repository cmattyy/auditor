package cmattyy.auditor.backend.scripting;

class ScriptTools
{
	public static function isA_B(a:NDynamic, b:NDynamic)
		return Std.isOfType(a, b);
}
