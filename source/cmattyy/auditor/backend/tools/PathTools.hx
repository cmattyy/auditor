package cmattyy.auditor.backend.tools;

class PathTools
{
	public static function path(str:String)
		return 'assets/$str';

	public static function ext(str:String, ext:String)
		return '$str.$ext';

	public static function uiPath(str:String)
		return 'ui/$str'.path();

	public static function txtExt(str:String)
		return '$str'.ext('txt');
}
