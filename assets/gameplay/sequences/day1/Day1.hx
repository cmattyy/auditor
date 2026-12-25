import flixel.FlxG;
import cmattyy.auditor.backend.tools.PathTools;
import cmattyy.auditor.backend.save.Save;
import cmattyy.auditor.frontend.gameplay.PlayState;
import cmattyy.auditor.backend.scripting.ScriptTools;
import cmattyy.auditor.backend.scripting.events.GeneralScriptEvents.AssetQueryScriptEvent;
import cmattyy.auditor.backend.scripting.events.PlayScriptEvents.PlaySetSequenceScriptEvent;

function onSequenceSet(event:PlaySetSequenceScriptEvent)
{
	if (PlayState.instance == null) return;

	if (!StringTools.startsWith(event.sequenceID, 'day1') || PlayState.instance.scene == 'meeting') return;

	PlayState.instance.setScene('meeting');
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
				if (StringTools.startsWith(PlayState.instance.startSequence, 'day1')) return [PathTools.pngExt(PathTools.gameplayScenesPath('meeting')),];
		}
	}

	return null;
}
