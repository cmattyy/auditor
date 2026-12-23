package cmattyy.auditor.backend.scripting;

import haxe.PosInfos;
import crowplexus.iris.Iris;
import flixel.util.FlxSort;
import crowplexus.iris.Iris.IrisCall;

class ScriptBox
{
	public static var instance:ScriptBox;

	public var members(default, null):Array<Script> = [];

	public function new()
	{
		Iris.addProxyImport('cmattyy.auditor.backend.scripting.ScriptTools', ScriptTools);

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

		script.set('trace', Reflect.makeVarArgs(function(x:Array<Dynamic>)
		{
			@:privateAccess
			var pos = #if hscriptPos script.interp != null ? script.interp.posInfos() : #end
			Iris.getDefaultPos(script.name);

			var v = x.shift();

			if (x.length > 0)
				pos.customParams = x;

			final vtype = Type.typeof(v);
			// trace(vtype);

			switch (vtype)
			{
				case TClass(c):
					traceObject(v, pos);

				case TObject:
					traceObject(v, pos);

				case TEnum(e):
					traceEnum(v, pos);

				case TFunction:
					// I wanna put the function name (if I can)
					traceRegular(v, pos);

				default:
					traceRegular(v, pos);
			}
		}));

		return script;
	}

	function traceObject(v:Dynamic, pos:PosInfos)
	{
		final toString = Reflect.field(v, 'toString') ?? () -> return '$v';
		traceRegular(toString() ?? Type.getClassName(Type.getClass(v)) ?? '$v', pos);
	}

	function traceEnum(v:Dynamic, pos:PosInfos)
		traceRegular(Type.getEnumName(Type.getEnum(v)), pos);

	function traceRegular(v:Dynamic, pos:PosInfos)
		Iris.print('$v', pos);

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
