package cmattyy.auditor.backend.tools;

import lime.ui.Window;
import lime.app.Application;

class WindowTools
{
	public static var window(get, never):Window;

	static function get_window():Window return Application.current.window;

	public static function resetTitle()
	{
		if (window == null) return;

		window.title = 'Auditor';

		if (Game.GIT_HAS_LOCAL_CHANGES) window.title += '*';
	}

	public static function setTitleSuffix(suffix:String)
	{
		if (window == null) return;

		resetTitle();

		if (suffix.validTrim()) window.title += ' | ${suffix.trim()}';
	}

	public static function close() window.close();

	public static function alert(message:String) window.alert(message);

	public static function setTimeout(seconds:Float, ?func:NFunc)
	{
		#if web
		Browser.window.setTimeout(func, seconds * 1000);
		#end
	}
}
