package cmattyy.auditor.frontend.transition;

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

	var statusQueuer:FunctionQueuer;

	var startTime:Date;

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

		add(statusQueuer = new FunctionQueuer());

		cacheText = new FlxText(16, 16, Game.WIDTH - 32, 'Transitioning...', 16);
		add(cacheText);
		cacheText.alignment = CENTER;
		cacheText.screenCenter(Y);

		'Beginning caching process'.log();
		startTime = Date.now();

		for (type => assetList in assets)
			for (asset in assetList)
			{
				var func = () -> cacheAsset(type, asset);
				ThreadTools.thread(func);
			}
	}

	function cacheAsset(type:TransitionAssetType, assetPath:String)
	{
		var finished = (iserr:Bool, err:String) ->
		{
			statusQueuer.add(() -> onAssetFinishedCache(assetPath, !iserr, err));
		}

		var convertBytes = (bytes:Float) ->
		{
			return {float: bytes, conversion: FloatConversions.BYTES_TO_MB, decimalRoundStart: 2,}.convert();
		}

		if (assetPath == null)
		{
			finished(true, 'Non-existant');
			return;
		}

		statusQueuer.add(() ->
		{
			switch (type)
			{
				case AUDIO:
					if (Assets.cache.audio.exists(assetPath))
					{
						finished(false, 'Non-existant(?)');
						return;
					}

					try
					{
						var promise = AudioBuffer.loadFromFile(assetPath);

						promise.onComplete(file ->
						{
							Assets.cache.audio.set(assetPath, file);
							finished(file == null, 'Non-existant(?)');

							if (file != null)
								'Cached AUDIO : $assetPath (${convertBytes(file.data.length)} MB)'.log();
						});

						promise.onError(perr ->
						{
							finished(true, '$perr');
						});
					}
					catch (e)
					{
						finished(true, e.message);
					}

				case DATA:
					try
					{
						final file = assetPath.getText();

						// Assets.cache.set(assetPath, TEXT, file);
						finished(file == null, 'Non-existant(?)');

						if (file != null)
							'Loaded DATA : $assetPath (${convertBytes(Bytes.ofString(file).length)} MB)'.log();
					}
					catch (e)
					{
						finished(true, e.message);
					}

				case IMAGE:
					if (Assets.cache.image.exists(assetPath))
					{
						finished(false, 'Non-existant(?)');
						return;
					}

					try
					{
						var promise = Image.loadFromFile(assetPath);

						promise.onComplete(file ->
						{
							Assets.cache.image.set(assetPath, file);
							finished(file == null, 'Non-existant(?)');

							if (file != null)
								'Cached IMAGE : $assetPath (${convertBytes(file.data.length)} MB)'.log();
						});

						promise.onError(perr ->
						{
							finished(true, '$perr');
						});
					}
					catch (e)
					{
						finished(true, e.message);
					}
			}
		});
	}

	function onAssetFinishedCache(assetPath:String, success:Bool, err:String)
	{
		cachedAssets++;

		setStatus('Transitioning... ($percent% done)\n');
		setStatus('$assetPath', false);

		if (!success)
		{
			err.log();
			setStatus('\n$err', false);
		}

		if (cachedAssets >= assetCount)
			endTransition();
	}

	function endTransition()
	{
		if (assetCount > 0)
		{
			var timeTaken = (Date.now().getTime() - startTime.getTime());
			var timeConverted = {float: timeTaken, conversion: FloatConversions.MS_TO_SECONDS}.convert();

			'Cache Took : ${timeConverted}s'.log();
		}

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

		'Error state missing'.log();

		if (params.previousState != null)
		{
			FlxG.switchState(() -> params.previousState);
			return;
		}

		setStatus('No state exists to go to ;-;', true, true);
	}

	function setStatus(text:String, replace = true, ?log:Null<Bool> = false)
	{
		if (cacheText == null || text == null)
		{
			if (cacheText != null)
				cacheText.screenCenter();

			return;
		}

		if (replace)
			cacheText.text = text;
		else
			cacheText.text += text;

		if (log)
			text.trim().log();

		cacheText.screenCenter();
	}
}
