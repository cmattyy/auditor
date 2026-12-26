package cmattyy.auditor.frontend;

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
	#if sys
	var screenshotting(default, null):NBool = false;

	override function update(elapsed:Float)
	{
		if (Controls.instance.justPressed.SCREENSHOT && !screenshotting) screenshot();
	}

	function screenshot()
	{
		FlxG.state.draw();
		var data = BitmapData.fromImage(FlxG.stage.window.readPixels());
		var screenshot:ByteArray = data.encode(data.rect, new PNGEncoderOptions());

		var date = Date.now().toString().replace('/', '_').replace(':', '-');

		if (!FileSystem.exists('screenshots')) FileSystem.createDirectory('screenshots');

		File.saveBytes('screenshots/$date'.pngExt(), screenshot);
		showFancyPreview(data);
		FlxG.sound.play('screenshot'.uiSoundPath().audioExt());
	}

	function showFancyPreview(data:BitmapData)
	{
		var previewSprite:Bitmap = new Bitmap(data);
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
