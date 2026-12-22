package cmattyy.auditor.backend.scripting;

import crowplexus.iris.Iris;

class Script extends Iris
{
	public var priority(default, null):Null<Int> = 0;

	public function new(file:String)
	{
		super(File.getContent(file), {
			name: file,
			autoRun: true,
			autoPreset: true,
		});

		set('file', file, false);
		set('priority', priority, true);
	}

	public function toString()
	{
		final ret:Dynamic = callAndGet('toString');

		if (ret != null)
			return '$ret';

		return 'Script(${this.config.name})';
	}

	override function call(fun:String, ?args:Array<Dynamic>):IrisCall
	{
		args ??= [];

		var ny:Dynamic = interp.variables.get(fun); // function signature
		var isFunction = ny != null && Reflect.isFunction(ny);

		if (!isFunction)
		{
			// Iris.error('Tried to call a non-function, for "$fun"', interp.posInfos());
			return null;
		}

		return super.call(fun, args);
	}

	public function callAndGet(fun:String, ?args:Array<Dynamic>):Dynamic
		return call(fun, args)?.returnValue;
}
