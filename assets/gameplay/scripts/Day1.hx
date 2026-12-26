import cmattyy.auditor.backend.tools.LogTools;
import flixel.FlxG;
import cmattyy.auditor.backend.tools.PathTools;
import cmattyy.auditor.backend.save.Save;
import cmattyy.auditor.frontend.gameplay.PlayState;
import cmattyy.auditor.backend.scripting.ScriptTools;
import cmattyy.auditor.backend.scripting.events.GeneralScriptEvents.AssetQueryScriptEvent;
import cmattyy.auditor.backend.scripting.events.PlayScriptEvents.PlaySetSequenceScriptEvent;

function isMeetingScene()
{
	var sequence = Save.instance.data.sequencePath;

	if (['day1/studder', 'day1/dock'].contains(sequence))
	{
		LogTools.log('Non-meeting sequence : $sequence');
		return false;
	}

	return true;
}

function getVariationsOf(str:String)
{
	var variations:Array<String> = [];

	for (alt in ['embarassed', 'fidget_excited', 'noisy_excited', 'vulgar_excited',]) variations.push(StringTools.replace(str, '*', alt));

	return variations;
}

function onSequenceSet(event:PlaySetSequenceScriptEvent)
{
	if (!isMeetingScene()) return;

	var scene = 'meeting_boss';

	for (scene in ['day1/*']) for (variation in getVariationsOf(scene)) scene = 'meeting';

	PlayState.instance.setScene(scene);
	PlayState.instance.sceneSprite.scale.set(0.5, 0.5);
}

function onAssetQuery(event:AssetQueryScriptEvent)
{
	if (ScriptTools.isA_B(event.transitionData.nextState, PlayState))
	{
		switch (event.assetType)
		{
			case 'AUDIO':

			case 'DATA':

			case 'IMAGE':
				if (isMeetingScene()) return [PathTools.pngExt(PathTools.gameplayScenesPath('meeting')),];
		}
	}

	return null;
}
