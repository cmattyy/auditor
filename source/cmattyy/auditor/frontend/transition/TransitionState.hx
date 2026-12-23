package cmattyy.auditor.frontend.transition;

import flixel.math.FlxMath;
import flixel.util.FlxAxes;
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

	var percent(get, never):Float;

	function get_percent():Float
	{
		return FlxMath.roundDecimal((cachedAssets / assetCount) * 100, 2);
	}

	var statusQueue:Array<Void->Void> = [];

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

		if (this.params == null)
			return;

		if (this.params?.queryAssets == null)
		{
			if (this.params.nextState != null && this.params.nextState is IQueryAssetsState)
				this.params.queryAssets = cast(this.params.nextState, IQueryAssetsState).queryAssets;
			else
				this.params.queryAssets = t -> return [];
		}

		for (type => array in assets)
		{
			assets.set(type, []);

			final regularAssets:Array<String> = this.params?.queryAssets(type) ?? [];
			final scriptedAssets:Array<String> = ScriptBox.instance.call('onAssetQuery', [new AssetQueryScriptEvent(type, params)]);

			for (assetsList in [regularAssets, scriptedAssets])
				for (asset in assetsList ?? [])
					assets.get(type).push(asset);
		}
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

	override function update(elapsed:Float)
	{
		super.update(elapsed);

		if (statusQueue.length > 0)
			for (queue in statusQueue)
			{
				statusQueue.remove(queue);
				if (queue != null)
					queue();
			}
	}

	function cacheAsset(type:TransitionAssetType, assetPath:String)
	{
		if (assetPath != null)
			switch (type)
			{
				case AUDIO:
					FlxG.assets.getSound(assetPath, true, FlxG.log.styles.error);

				case DATA:
					FlxG.assets.getText(assetPath, true, FlxG.log.styles.error);

				case IMAGE:
					FlxG.assets.getBitmapData(assetPath, true, FlxG.log.styles.error);
			}

		statusQueue.push(() -> onAssetFinishedCache(assetPath));
	}

	function onAssetFinishedCache(assetPath:String)
	{
		cachedAssets++;

		setStatus('Transitioning... ($percent%)\n');
		setStatus('Cached $assetPath',false,null,true);

		if (cachedAssets >= assetCount)
			endTransition();
	}

	function endTransition()
	{
		if (params.nextState != null)
		{
			FlxTimer.wait((assetCount == 0) ? 0 : 1, () -> FlxG.switchState(() -> params.nextState));
			return;
		}

		setStatus('\n\nNext state missing', false);

		if (params.errorState != null)
		{
			FlxTimer.wait(2, () -> FlxG.switchState(() -> params.errorState));
			return;
		}

		setStatus('\nError state missing', false);

		if (params.previousState != null)
		{
			FlxTimer.wait(2, () -> FlxG.switchState(() -> params.previousState));
			return;
		}

		setStatus('No state exists to go to ;-;', true, XY);
	}

	function setStatus(text:String, replace = true, ?axes:FlxAxes, ?log = false)
	{
		try
		{
			if (text != null)
			{
				if (replace)
					cacheText.text = text;
				else
					cacheText.text += text;
				if (log)
					trace(text.trim());
			}

			cacheText.screenCenter(axes ?? Y);
		}
	}
}
