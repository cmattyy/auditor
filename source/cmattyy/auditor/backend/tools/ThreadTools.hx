package cmattyy.auditor.backend.tools;

class ThreadTools
{
	public static function thread(process:Void->Void)
	{
		#if sys
		Thread.create(() ->
		{
			try
				process();
		});
		#elseif web
		LimeAsyncHandler.runProcess(process);
		#else
		try
			process();
		#end
	}
}
