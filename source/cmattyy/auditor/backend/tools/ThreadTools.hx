package cmattyy.auditor.backend.tools;

class ThreadTools
{
	public static function thread(process:NFunc)
	{
		#if sys
		Thread.create(() ->
		{
			try process();
		});
		#elseif web
		LimeAsyncHandler.runProcess(() ->
		{
			try process();
		});
		#else
		try process();
		#end
	}
}
