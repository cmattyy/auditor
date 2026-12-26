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
		if (FlxG.keys.pressed.A && FlxG.keys.pressed.U && FlxG.keys.pressed.D) end();
		#end
	}

	function end()
	{
		TransitionState.switchState(
			{
				nextState: new MainMenuState(),
			});
	}
}
