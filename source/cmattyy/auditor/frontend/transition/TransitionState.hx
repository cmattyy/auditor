package cmattyy.auditor.frontend.transition;

import flixel.graphics.FlxGraphic;
import lime.utils.Bytes;
import lime.graphics.Image;
import openfl.display.BitmapData;
import lime.media.AudioBuffer;
import lime.utils.Assets;
import openfl.media.Sound;
import flixel.math.FlxMath;
import flixel.util.FlxTimer;
import flixel.text.FlxText;

class TransitionState extends State
{
	var params:TransitionData;

	var assets:Map<TransitionAssetType, NStringArray> = [DATA => [], IMAGE => [], AUDIO => [],];

	var assetCount(get, never):NInt;

	function get_assetCount():NInt return assets.arrayMapLength();

	var cachedAssets:NInt = 0;

	var cacheText:FlxText;

	var percent(get, never):NFloat;

	function get_percent():NFloat
	{
		return FlxMath.roundDecimal((cachedAssets / assetCount) * 100, 2);
	}

	var statusQueuer:FunctionQueuer;

	var startTime:Date;

	public static function switchState(params:TransitionData)
	{
		if (!(FlxG.state is TransitionState)) params.previousState ??= FlxG.state ?? null;

		FlxG.switchState(() -> new TransitionState(params));
	}

	override public function new(params:TransitionData)
	{
		super();

		this.params = params;

		if (this.params == null) return;

		if (this.params?.queryAssets == null)
		{
			if (this.params.nextState != null
				&& this.params.nextState is IQueryAssetsState) this.params.queryAssets = cast(this.params.nextState, IQueryAssetsState).queryAssets;
			else this.params.queryAssets = t -> return [];
		}

		for (type => array in assets)
		{
			assets.set(type, []);

			final regularAssets:NStringArray = this.params?.queryAssets(type) ?? [];
			final scriptedAssets:NStringArray = ScriptBox.instance.call('onAssetQuery', [new AssetQueryScriptEvent(type, params)]);

			for (assetsList in [regularAssets, scriptedAssets]) for (asset in assetsList ?? []) assets.get(type).push(asset);
		}
	}

	override function create()
	{
		super.create();

		// should I still clear it if caching is turned off...
		if (params?.clearCache ?? true)
		{
			'Clearing Cache...'.log();

			FlxG.bitmap.keepLoaded = [];

			FlxG.bitmap.clearCache();
			OpenFLAssets.cache.clear(null, ''.audioExt());
		}

		if (assetCount == 0 || !(Save.instance.data.options.caching ?? true))
		{
			if (assetCount == 0) 'Cache unrequired'.log();

			endTransition();
			return;
		}

		startTime = Date.now();

		add(statusQueuer = new FunctionQueuer());

		cacheText = new FlxText(16, 16, Game.WIDTH - 32, 'Transitioning...', 16);
		add(cacheText);
		cacheText.alignment = CENTER;
		cacheText.screenCenter(Y);

		'Beginning caching process'.log();
		windowSuffix();

		for (type => assetList in assets) for (asset in assetList)
		{
			var func = () -> cacheAsset(type, asset);
			ThreadTools.thread(func);
		}
	}

	function windowSuffix() WindowTools.setTitleSuffix('Transitioning... (${cachedAssets} / ${assetCount})');

	function cacheAsset(type:TransitionAssetType, assetPath:String) @:privateAccess
	{
		var finished = (iserr:NBool, err:String) ->
		{
			statusQueuer.add(() -> onAssetFinishedCache(assetPath, !iserr, '$type cache error : $err'));
		}

		var convertBytes = (bytes:NFloat) ->
		{
			var conversion = FloatConversions.BYTES_TO_MB;
			var resultingUnit = 'MB';

			if (bytes < 1000 * 1000)
			{
				conversion = FloatConversions.BYTES_TO_KB;
				resultingUnit = 'KB';
			}

			if (bytes < 1000)
			{
				conversion = null;
				resultingUnit = 'Bytes';
			}

			var convert = new FloatConvert(bytes, conversion).setDecimalRoundStart(2).convert();

			return '$convert $resultingUnit';
		}

		if (assetPath == null)
		{
			finished(true, 'Non-existant');
			return;
		}

		if (OpenFLAssets.cache.hasSound(assetPath)
			|| DataCacheStorage.FILES.exists(assetPath)
			|| FlxG.bitmap.keepLoaded.contains(assetPath))
		{
			finished(false, 'Non-existant(?)');
			return;
		}

		try
		{
			switch (type)
			{
				case AUDIO:
					var file = FlxG.assets.getSound(assetPath);

					OpenFLAssets.cache.setSound(assetPath, file);
					finished(file == null, 'Non-existant(?)');
					@:privateAccess
					if (file != null) 'Cached AUDIO : $assetPath (${convertBytes(file.__buffer.data.length)})'.log();

				case DATA:
					final file = assetPath.getText();

					DataCacheStorage.FILES.set(assetPath, file);
					finished(file == null, 'Non-existant(?)');

					if (file != null) 'Loaded DATA : $assetPath (${convertBytes(Bytes.ofString(file).length)})'.log();

				case IMAGE:
					var graphic = FlxG.bitmap.add(assetPath);

					FlxG.bitmap.keepLoaded.push(assetPath);
					finished(graphic == null, 'Non-existant(?)');

					if (graphic != null) 'Cached IMAGE : $assetPath (${convertBytes(graphic.bitmap.image.data.length)})'.log();
			}
		}
		catch (e)
		{
			finished(true, e.message);
		}
	}

	function onAssetFinishedCache(assetPath:String, success:NBool, err:String)
	{
		cachedAssets++;

		setStatus('Transitioning... ($percent% done)\n');
		setStatus('$assetPath', false);

		if (!success)
		{
			err.log();
			setStatus('\n$err', false);
		}

		windowSuffix();
		if (cachedAssets >= assetCount) endTransition();
	}

	function endTransition()
	{
		if (assetCount > 0 && startTime != null && (Save.instance.data.options.caching ?? true))
		{
			var timeTaken = (Date.now().getTime() - startTime.getTime());
			var timeConverted = new FloatConvert(timeTaken, FloatConversions.MS_TO_SECONDS).convert();

			'Cache Took : ${timeConverted}s'.log();
		}

		if (params?.resetTitle ?? true) WindowTools.resetTitle();

		if (params.nextState != null)
		{
			FlxG.switchState(() -> params.nextState);
			return;
		}

		'Next state missing'.log();

		if (params.errorState != null)
		{
			FlxG.switchState(() -> params.errorState);
			return;
		}

		'Custom Error state missing'.log();

		if (params.previousState != null)
		{
			FlxG.switchState(() -> params.previousState);
			return;
		}

		FlxG.switchState(() -> new ErrorState('No state to move into after transition'));
	}

	function setStatus(text:String, replace = true, ?log:NBool = false)
	{
		if (cacheText == null || text == null)
		{
			if (cacheText != null) cacheText.screenCenter();

			return;
		}

		if (replace) cacheText.text = text;
		else cacheText.text += text;

		if (log) text.trim().log();

		cacheText.screenCenter();
	}
}
