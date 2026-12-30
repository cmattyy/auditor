package cmattyy.auditor.frontend.screenshot;

import haxe.io.Path;
import flixel.util.FlxSignal;
import openfl.display.Sprite;
import flixel.tweens.FlxEase;
import flixel.tweens.FlxTween;
import flixel.util.FlxColor;
import openfl.display.Bitmap;
import openfl.utils.ByteArray;
import openfl.display.PNGEncoderOptions;
import openfl.display.BitmapData;

class ScreenshotPlugin extends FlxBasic
{
	public static var postScreenshot:FlxSignal;

	override public function new()
	{
		super();

		postScreenshot = new FlxSignal();
	}

	#if sys
	var screenshotting(default, null):NBool = false;

	override function update(elapsed:Float)
	{
		if (Controls.instance.justPressed.SCREENSHOT && !screenshotting) screenshot(
			{
				save: true,
				fancyPreview: false,
			});
	}

	public static function screenshot(?params:ScreenshotParams)
	{
		var screenshot = createScreenshot(params);

		if (params?.save) saveScreenshot(screenshot);

		if (params?.fancyPreview)
		{
			showFancyPreview(screenshot);
			FlxG.sound.play('screenshot'.uiSoundPath().audioExt());
		}

		if (postScreenshot != null) postScreenshot.dispatch();
	}

	public static function createScreenshot(?params:ScreenshotParams):ScreenshotData
	{
		FlxG.state.draw();

		var data = BitmapData.fromImage(FlxG.stage.window.readPixels());
		var screenshot:ByteArray = data.encode(data.rect, new PNGEncoderOptions());

		return {data: data, image: screenshot, params: params};
	}

	public static function saveScreenshot(data:ScreenshotData)
	{
		if (data?.image == null)
		{
			trace('Missing image parameter');
			return;
		}

		var directory = data?.params?.directory ?? 'screenshots';
		var filename = data?.params?.filename ?? Date.now().toString().replace('/', '_').replace(':', '-');

		if (!FileSystem.exists(directory)) FileSystem.createDirectory(directory);

		if (filename.contains('/'))
		{
			var dir = new Path(filename).dir;
			if (!FileSystem.exists('$directory/$dir')) FileSystem.createDirectory('$directory/$dir');
		}

		File.saveBytes('$directory/$filename'.pngExt(), data.image);
	}

	public static function showFancyPreview(data:ScreenshotData)
	{
		if (data?.data == null)
		{
			trace('Missing data parameter');
			return;
		}

		var previewSprite:Bitmap = new Bitmap(data?.data);
		FlxG.stage.addChild(previewSprite);

		var flashSprite:Sprite = new Sprite();
		var flashBitmap = new Bitmap(new BitmapData(FlxG.width * 2, FlxG.height * 2, true, FlxColor.WHITE));

		flashSprite.mouseEnabled = false;
		flashSprite.addChild(flashBitmap);

		FlxG.stage.addChild(flashSprite);

		var fancyPreviewTween:FlxTween = null;
		var fancyPreviewFlashTween:FlxTween = null;

		fancyPreviewFlashTween = FlxTween.tween(flashSprite,
			{
				alpha: 0
			}, 1,
			{
				ease: FlxEase.sineInOut,
				onComplete: t ->
				{
					FlxG.stage.removeChild(flashSprite);
					fancyPreviewFlashTween.destroy();
				}
			});

		fancyPreviewTween = FlxTween.tween(previewSprite,
			{
				scaleX: 0.2,
				scaleY: 0.2,
				x: 0,
				y: 0
			}, 1,
			{
				ease: FlxEase.sineInOut
			}).then(FlxTween.tween(previewSprite, {alpha: 0, y: -previewSprite.height}, 1,
				{
					startDelay: 1,
					onComplete: t ->
					{
						FlxG.stage.removeChild(previewSprite);
						previewSprite.bitmapData.dispose();

						fancyPreviewTween.destroy();
					}
				}));

		function stateTransition()
		{
			fancyPreviewTween.cancel();
			fancyPreviewFlashTween.cancel();

			FlxG.stage.removeChild(previewSprite);
			previewSprite.bitmapData.dispose();

			fancyPreviewTween.destroy();
			fancyPreviewFlashTween.destroy();

			FlxG.signals.postStateSwitch.remove(stateTransition);
		}

		FlxG.signals.postStateSwitch.add(stateTransition);
	}
	#end
}
