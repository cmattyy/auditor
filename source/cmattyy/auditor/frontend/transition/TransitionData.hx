package cmattyy.auditor.frontend.transition;

import lime.utils.AssetType;
import flixel.util.typeLimit.NextState;

typedef TransitionData =
{
	var ?previousState:FlxState;
	var nextState:FlxState;
	var ?errorState:FlxState;

	var ?queryAssets:NABFunc<TransitionAssetType, NStringArray>;
	var ?clearCache:NBool;

	var ?resetTitle:NBool;
}
