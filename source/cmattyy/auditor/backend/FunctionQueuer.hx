package cmattyy.auditor.backend;

class FunctionQueuer extends FlxBasic
{
	public var members(default, null):Array<Void->Void> = [];

	public function new()
	{
		super();
	}

	function reinitMembers()
	{
		if (members == null)
			members = [];
	}

	override function update(elapsed:Float)
	{
		super.update(elapsed);

		reinitMembers();

		if (members.length < 1)
			return;

		for (func in members)
		{
			members.remove(func);

			if (func != null)
				func();
		}
	}

	public function add(func:Void->Void)
	{		
		reinitMembers();
		
		if (func == null || members.indexOf(func) > -1)
			return;

		members.push(func);
	}

	public function remove(func:Void->Void)
	{
		reinitMembers();
		
		if (func == null || members.indexOf(func) < 0)
			return;

		members.remove(func);
	}
}
