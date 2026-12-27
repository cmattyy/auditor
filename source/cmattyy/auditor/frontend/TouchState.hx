package cmattyy.auditor.frontend;

class TouchState extends QueryAssetsState
{
	override function queryAssets(type:TransitionAssetType):NStringArray
	{
		switch (type)
		{
			case IMAGE:
				return [
					#if web
					'touch'.uiPath().pngExt(),
					#else
					'press'.uiPath().pngExt(),
					#end
				];

			case AUDIO:

			case DATA:
		}

		return super.queryAssets(type);
	}

	var timeWindows:Map<NKey, NFloat> = [A => null, U => null, D => null,];

	var spr:Sprite;

	override function create()
	{
		super.create();

		add(spr = new Sprite().applyParams(
			{
				graphic: (#if web 'touch' #else 'press' #end).uiPath().pngExt(),
				center: [true, true],
			}));

		mouseEnabled = true;
	}

	override function update(elapsed:Float)
	{
		super.update(elapsed);

		#if web
		if (FlxG.mouse.overlaps(spr) && FlxG.mouse.justPressed) end();
		#else
		for (key => value in timeWindows)
		{
			if (value == null) continue;
			timeWindows.set(key, value + elapsed);
		}

		if (FlxG.keys.justPressed.A) timeWindows.set(A, 0);
		if (FlxG.keys.justPressed.U && timeWindows.get(A) != null) timeWindows.set(U, 0);
		if (FlxG.keys.justPressed.D && timeWindows.get(U) != null) timeWindows.set(D, 0);

		if (FlxG.keys.pressed.A && FlxG.keys.pressed.U && FlxG.keys.pressed.D || validTimeWindow()) end();
		#end
	}

	function validTimeWindow()
	{
		var a = timeWindows.get(A) ?? 0;
		var u = timeWindows.get(U) ?? 0;
		var d = timeWindows.get(D) ?? 0;

		if (a == 0 && u == 0 && d == 0) return false;

		if (a > 0 && u == 0 && d == 0) return false;
		if (a > 0 && u > 0 && d == 0) return false;

		if (a == 0 && u > 0 && d > 0) return false;
		if (a == 0 && u == 0 && d > 0) return false;

		var avg = (a + u + d) / 3;

		return avg < 0.3;
	}

	function end()
	{
		TransitionState.switchState(
			{
				nextState: new MainMenuState(),
			});
	}
}
