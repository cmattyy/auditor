package cmattyy.auditor.backend.scripting;

import flixel.util.FlxSort;
import crowplexus.iris.Iris.IrisCall;

class ScriptBox
{
	public static var instance:ScriptBox;

	public var members(default, null):Array<Script> = [];

	public function new()
	{
		loadAllScripts();
	}

	public function addSignals()
	{
		FlxG.signals.gameResized.add((w, h) -> ScriptBox.instance.call('onGameResized', [new GameResizedScriptEvent(w, h)]));

		FlxG.signals.preStateCreate.add((state) -> ScriptBox.instance.call('onPreStateCreate', [new GamePreStateCreateScriptEvent(state)]));

		FlxG.signals.focusGained.add(() -> ScriptBox.instance.call('onFocusGained'));
		FlxG.signals.focusLost.add(() -> ScriptBox.instance.call('onFocusLost'));

		FlxG.signals.preDraw.add(() -> ScriptBox.instance.call('onPreDraw'));
		FlxG.signals.postDraw.add(() -> ScriptBox.instance.call('onPostDraw'));

		FlxG.signals.preGameReset.add(() -> ScriptBox.instance.call('onPreGameReset'));
		FlxG.signals.postGameReset.add(() -> ScriptBox.instance.call('onPostGameReset'));

		FlxG.signals.preGameStart.add(() -> ScriptBox.instance.call('onPreGameStart'));
		FlxG.signals.postGameStart.add(() -> ScriptBox.instance.call('onPostGameStart'));

		FlxG.signals.preStateSwitch.add(() -> ScriptBox.instance.call('onPreStateSwitch'));
		FlxG.signals.postStateSwitch.add(() -> ScriptBox.instance.call('onPostStateSwitch'));

		FlxG.signals.preUpdate.add(() -> ScriptBox.instance.call('onPreUpdate'));
		FlxG.signals.postUpdate.add(() -> ScriptBox.instance.call('onPostUpdate'));
	}

	public function loadAllScripts()
	{
		for (file in ''.path().readDirectory())
		{
			if (!file.endsWith('.hx'))
				continue;

			loadScript(file);
		}
	}

	public function loadScript(file:String)
		add(setupScript(new Script(file)));

	public function setupScript(script:Script)
	{
		if (script == null)
			return null;

		// setup shits will go here

		return script;
	}

	public function set(vari:String, val:Dynamic, canOverride:Null<Bool>)
	{
		prioritySort();
		for (script in members)
			script.set(vari, val, canOverride);
	}

	public function call(func:String, ?args:Array<Dynamic>, ?defaultReturn:Dynamic):Dynamic
	{
		prioritySort();

		for (script in members)
		{
			var ret:Dynamic = script.callAndGet(func, args);

			if (ret != null)
				return ret;
		}

		return defaultReturn;
	}

	function prioritySort()
		members.sort((a, b) -> FlxSort.byValues(FlxSort.ASCENDING, a?.priority, b?.priority));

	public function add(script:Script)
	{
		if (script == null || members.indexOf(script) > -1)
			return;

		script.callAndGet('onAdded');

		members.push(script);
		prioritySort();
	}

	public function remove(script:Script)
	{
		if (members.indexOf(script) == -1)
			return;

		script.callAndGet('onRemoved');

		members.remove(script);
		prioritySort();
	}
}
