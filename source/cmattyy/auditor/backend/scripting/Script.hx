package cmattyy.auditor.backend.scripting;

import crowplexus.iris.Iris;

class Script extends Iris
{
	public var priority(default, null):NInt = 0;

	public function new(file:String)
	{
		super(file.getText(),
			{
				name: file,
				autoRun: true,
				autoPreset: true,
			});

		set('file', file, false);
		set('priority', priority, true);
	}

	public function toString()
	{
		final ret:NDynamic = callAndGet('toString');

		if (ret != null) return '$ret';

		return 'Script(${this.config.name})';
	}

	override function call(fun:String, ?args:NArray<Dynamic>):IrisCall
	{
		args ??= [];

		var ny:NDynamic = interp.variables.get(fun); // function signature
		var isFunction = ny != null && Reflect.isFunction(ny);

		if (!isFunction)
		{
			// Iris.error('Tried to call a non-function, for "$fun"', interp.posInfos());
			return null;
		}

		return super.call(fun, args);
	}

	public function callAndGet(fun:String, ?args:NArray<Dynamic>):NDynamic return call(fun, args)?.returnValue;
}
