package cmattyy.auditor.backend;

import openfl.Lib;
import haxe.CallStack;
import openfl.events.UncaughtErrorEvent;

class CrashHandler
{
	public static function init()
	{
		Lib.current.loaderInfo.uncaughtErrorEvents.addEventListener(UncaughtErrorEvent.UNCAUGHT_ERROR, onUncaughtError);
	}

	static function pushStack(stackItem:StackItem)
	{
		var str = '';

		switch (stackItem)
		{
			case FilePos(innerStackItem, file, line, column):
				str += ' in ${file}#${line}';
				if (column != null) str += ':${column}';
			case CFunction:
				str += '[Function] ';
			case Module(m):
				str += '[Module(${m})] ';
			case Method(classname, method):
				str += '[Function(${classname}.${method})] ';
			case LocalFunction(v):
				str += '[LocalFunction(${v})] ';
		}
		str += '\n';

		return str;
	}

	public static function onUncaughtError(event:UncaughtErrorEvent)
	{
		event.preventDefault();

		var errorMessage = '${event.error}\n';
		var shortErrorMsg = '${event.error}\n';

		try
		{
			var callstack = CallStack.exceptionStack(true);

			for (i => item in callstack)
			{
				errorMessage += pushStack(item);

				#if !web
				if (i == 0) shortErrorMsg += pushStack(item);
				#end
			}
		}
		catch (e)
		{
			errorMessage += '$e';
			shortErrorMsg += '$e';
		}

		#if sys
		var file = 'crash/${Date.now().getTime()}.txt';

		FileSystem.createDirectory('crash');
		File.saveContent(file, errorMessage);

		Sys.println(shortErrorMsg);

		shortErrorMsg += '\n\nA file containing this log was saved at $file';
		#end

		#if web
		Browser.console.log(errorMessage);
		shortErrorMsg += '\n\nThe message in the web Console via Inspect';
		#end

		shortErrorMsg += '\n\nPlease report to the github: https://github.com/cmattyy/auditor/issues';

		WindowTools.alert(shortErrorMsg);

		#if sys
		Sys.sleep(1);

		Sys.exit(0);
		#else
		WindowTools.setTimeout(1);

		WindowTools.close();
		#end
	}
}
