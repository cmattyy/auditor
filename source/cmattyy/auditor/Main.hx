package cmattyy.auditor;

import haxe.Log;
import openfl.Lib;
import openfl.display.Sprite;

class Main extends Sprite
{
	static function main()
	{
		CrashHandler.init();

		Lib.current.addChild(new Main());
	}

	override public function new()
	{
		super();

		WindowTools.resetTitle();

		Log.trace = LogTools.log;

		Auditor.MAIN_THREAD = new FunctionQueuer();

		addChild(new Auditor());
	}
}
