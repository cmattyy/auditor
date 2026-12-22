package cmattyy.auditor.frontend.transition;

import flixel.util.FlxTimer;
import flixel.text.FlxText;

class TransitionState extends State
{
	var params:TransitionData;

	var assets:Map<TransitionAssetType, Array<String>> = [DATA => [], IMAGE => [], AUDIO => [],];

	var assetCount(get, never):Null<Int>;

	function get_assetCount():Null<Int>
		return assets.arrayMapLength();

	var cachedAssets:Null<Int> = 0;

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
	}

	override function create()
	{
		super.create();

		if (assetCount == 0)
		{
			endTransition();
			return;
		}

		cacheText = new FlxText(16, 16, Game.WIDTH - 32, 'Transitioning...', 16);
		add(cacheText);
		cacheText.alignment = CENTER;
		cacheText.screenCenter(Y);

		for (type => assetList in assets)
			for (asset in assetList)
			{
				var func = () -> cacheAsset(type, asset);
				ThreadTools.thread(func);
			}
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

		cachedAssets++;

		if (cachedAssets == assetCount)
			endTransition();
	}

	function endTransition()
	{
		if (params.nextState != null)
		{
			FlxTimer.wait((assetCount == 0) ? 0 : 1, () -> FlxG.switchState(() -> params.nextState));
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
