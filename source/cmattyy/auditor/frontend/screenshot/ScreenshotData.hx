package cmattyy.auditor.frontend.screenshot;

import openfl.utils.ByteArray;
import openfl.display.BitmapData;

typedef ScreenshotData =
{
	var data:BitmapData;
	var image:ByteArray;
	var ?params:ScreenshotParams;
}
