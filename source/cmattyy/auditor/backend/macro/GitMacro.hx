package cmattyy.auditor.backend.macro;

import haxe.macro.Context;
#if sys
import sys.io.Process;
#end

class GitMacro
{
	public static macro function getCommit()
	{
		if (Context.defined('display')) return macro '';

		#if sys
		var process = new Process('git rev-parse HEAD');

		if (process.exitCode() != 0)
		{
			var message = process.stderr.readAll().toString();
			Sys.println('Git Commit Error : $message');

			return macro '';
		}

		var commitHash:String = process.stdout.readLine();
		var commitHashSplice:String = commitHash.substr(0, 7);

		process.close();

		return macro $v{commitHashSplice};
		#else
		return macro '';
		#end
	}

	public static macro function getBranch()
	{
		if (Context.defined('display')) return macro '';

		#if sys
		var process = new Process('git rev-parse --abbrev-ref HEAD');

		if (process.exitCode() != 0)
		{
			var message = process.stderr.readAll().toString();
			Sys.println('Git Branch Error : $message');

			return macro '';
		}

		var branch:String = process.stdout.readLine();

		process.close();

		return macro $v{branch};
		#else
		return macro '';
		#end
	}

	public static macro function getHasLocalChanges()
	{
		if (Context.defined('display')) return macro '';

		#if sys
		var process = new Process('git diff --quiet');

		final hasLocalChanges = process.exitCode(true) == 1;

		process.close();

		return macro $v{hasLocalChanges};
		#else
		return macro '';
		#end
	}
}
