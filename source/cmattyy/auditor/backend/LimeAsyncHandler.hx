package cmattyy.auditor.backend;

import lime.app.Future;
import lime.app.Promise;
import lime.utils.Bytes;
import lime.system.ThreadPool;

/**
 * Yoinked from polymod
 * https://github.com/FunkinCrew/polymod/blob/14be5776c77efeaaf6f306c1e3682c49c43d3e79/polymod/backends/LimeBackend.hx#L964
 * 
 * Mostly copied from lime._internal.backend.native.NativeHTTPRequest.
 * https://github.com/openfl/lime/blob/develop/src/lime/_internal/backend/native/NativeHTTPRequest.hx#L285
 */
class LimeAsyncHandler
{
	private static var localThreadPool:ThreadPool;

	static function initThreadPool()
	{
		if (localThreadPool != null) return;

		localThreadPool = new ThreadPool(0, 2);

		localThreadPool.doWork.add(localThreadPool_doWork);
		localThreadPool.onProgress.add(localThreadPool_onProgress);
		localThreadPool.onComplete.add(localThreadPool_onComplete);
		localThreadPool.onError.add(localThreadPool_onError);
	}

	public static function runProcess(process:NDynamic):Future<NBool>
	{
		initThreadPool();

		var promise = new Promise<NBool>();

		localThreadPool.queue(
			{
				task: 'runProcess',
				promise: promise,
				process: process,
			});

		return promise.future;
	}

	static function localThreadPool_doWork(state:NDynamic):Void
	{
		var task:String = state.task;

		switch (task)
		{
			case 'runProcess':
				var promise:Promise<NBool> = state.promise;

				if (promise == null)
				{
					'Null promise: stupid'.log();
					return;
				}

				var process:NDynamic = state.process;

				if (process == null)
				{
					localThreadPool.sendError('Null process: $task');
					promise.complete(false);
					return;
				}

				try
				{
					process();
				}
				catch (e)
				{
					if (process == null)
					{
						localThreadPool.sendError('Process Error: $task');
						promise.complete(false);
						return;
					}
				}

				localThreadPool.sendProgress(
					{
						bytesLoaded: 100,
						bytesTotal: 100,
						promise: promise
					});

				localThreadPool.sendComplete(
					{
						result: true,
						promise: promise
					});

				promise.complete(true);

			default:
				localThreadPool.sendError('Unknown task: $task');
		}
	}

	static function localThreadPool_onProgress(state:NDynamic):Void
	{
		var promise = state.promise;
		var bytesLoaded = state.bytesLoaded;
		var bytesTotal = state.bytesTotal;

		if (promise.isComplete || promise.isError) return;

		promise.progress(bytesLoaded, bytesTotal);
	}

	static function localThreadPool_onError(state:NDynamic):Void
	{
		var promise = state.promise;
		var error = state.error;

		promise.error(error);
	}

	static function localThreadPool_onComplete(state:NDynamic):Void
	{
		var promise = state.promise;
		var result = state.result;

		if (promise.isError || result == null) return;

		promise.complete(result);
	}
}
