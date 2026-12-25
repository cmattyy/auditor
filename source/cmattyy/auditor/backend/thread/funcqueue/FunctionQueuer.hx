package cmattyy.auditor.backend.thread.funcqueue;

import haxe.PosInfos;
import flixel.util.FlxSort;

class FunctionQueuer extends FlxBasic
{
	public var members(default, null):NArray<FunctionForQueue> = [];

	public function new()
	{
		super();
	}

	function reinitMembers()
	{
		if (members == null) members = [];
	}

	function sortMembers()
	{
		reinitMembers();

		if (!members.valid() || members.length == 1) return;

		members.sort((a, b) -> return FlxSort.byValues(FlxSort.ASCENDING, a.index, b.index));
	}

	override function update(elapsed:Float)
	{
		super.update(elapsed);

		sortMembers();

		if (members.length < 1) return;

		for (FFQ in members)
		{
			members.remove(FFQ);

			if (FFQ != null && FFQ.method != null) FFQ.method();
		}
	}

	public function add(func:NFunc, ?infos:PosInfos)
	{
		reinitMembers();

		if (func == null) return;

		for (_ffq in members) if (_ffq.method == func) return;

		members.push(
			{
				method: func,
				index: members.length,
				origin: '${infos.className}',
			});
	}

	public function remove(func:NFunc, ?infos:PosInfos)
	{
		reinitMembers();

		for (_ffq in members) if (_ffq.method == func) members.remove(_ffq);
	}
}
