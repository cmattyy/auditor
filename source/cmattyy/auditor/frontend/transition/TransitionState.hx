package cmattyy.auditor.frontend.transition;

import flixel.util.FlxTimer;
import flixel.text.FlxText;
import openfl.media.Sound;
import flixel.graphics.FlxGraphic;
import flixel.sound.FlxSound;
import lime.utils.AssetType;

class TransitionState extends State
{
	var params:TransitionData;

	var assets:Map<TransitionAssetType, Array<String>> = [DATA => [], IMAGE => [], AUDIO => [],];

	var assetCount(get, never):Int;

	function get_assetCount():Int
		return assets.arrayMapLength();

	var cachedAssets:Int = 0;

	var cacheText:FlxText;

	public static function switchState(params:TransitionData)
	{
		if (!(FlxG.state is TransitionState))
			params.previousState ??= FlxG.state ?? null;
		
		FlxG.switchState(() -> new TransitionState(params));
	}

	override public function new(params:TransitionData)
	{
		super();

		this.params = params;

		if (this.params?.queryAssets == null)
		{
			if (this.params.nextState != null && this.params.nextState is IQueryAssetsState)
				this.params.queryAssets = cast(this.params.nextState, IQueryAssetsState).queryAssets;
		}

		if (this.params?.queryAssets != null)
			for (type => array in assets)
				assets.set(type, this.params.queryAssets(type) ?? []);

		trace('Assets to cache: $assetCount');
	}

	override function create()
	{
		super.create();

		cacheText = new FlxText(16, 16, Game.WIDTH - 32, 'Transitioning...', 32);
		add(cacheText);
		cacheText.alignment = CENTER;
		cacheText.screenCenter(Y);

		for (type => assetList in assets)
			for (asset in assetList)
				cacheAsset(type, asset);

		if (assetCount == 0)
			endTransition();
	}

	function cacheAsset(type:TransitionAssetType, assetPath:String)
	{
		cacheText.text = 'Transitioning... (${(cachedAssets / assetCount) * 100}%)\nCaching $assetPath...';
		cacheText.screenCenter(Y);

		switch (type)
		{
			case AUDIO:
				FlxG.assets.getSound(assetPath, true, FlxG.log.styles.error);

			case DATA:
				FlxG.assets.getText(assetPath, true, FlxG.log.styles.error);

			case IMAGE:
				FlxG.assets.getBitmapData(assetPath, true, FlxG.log.styles.error);
		}

		trace(assetPath);
		cachedAssets++;

		if (cachedAssets == assetCount)
			endTransition();
	}

	function endTransition()
	{
		if (params.nextState != null)
		{
			FlxTimer.wait(1, () -> FlxG.switchState(() -> params.nextState));
			return;
		}

		cacheText.text = '\n\nNext state missing';
		cacheText.screenCenter(Y);

		if (params.errorState != null)
		{
			FlxTimer.wait(2, () -> FlxG.switchState(() -> params.errorState));
			return;
		}

		cacheText.text += '\nError state missing';
		cacheText.screenCenter(Y);

		if (params.previousState != null)
		{
			FlxTimer.wait(2, () -> FlxG.switchState(() -> params.previousState));
			return;
		}

		cacheText.text = 'No state exists to go to ;-;';
		cacheText.screenCenter();
	}
}
