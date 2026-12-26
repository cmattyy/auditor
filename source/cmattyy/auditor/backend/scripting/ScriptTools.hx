package cmattyy.auditor.backend.scripting;

class ScriptTools
{
	public static function isA_B(a:NDynamic, b:NDynamic) return Std.isOfType(a, b);

	public static function log(a:NDynamic, b:NDynamic)
	{
		#if hscriptPos
		if (b is Script)
		{
			var script = cast(b, Script);

			try
			{
				@:privateAccess
				LogTools.log(a, script.interp.posInfos());
				return;
			}
			catch (e)
			{
				FlxG.log.warn(e);
			}
		}
		#end

		LogTools.log(a, null);
	}
}
