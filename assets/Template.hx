import cmattyy.auditor.backend.scripting.events.PlayScriptEvents.PlaySetSceneScriptEvent;
import cmattyy.auditor.backend.scripting.ScriptTools;
import cmattyy.auditor.frontend.options.OptionsState;
import cmattyy.auditor.backend.scripting.events.FlxGScriptEvents.GamePreStateCreateScriptEvent;
import cmattyy.auditor.backend.scripting.events.FlxGScriptEvents.GameResizedScriptEvent;
import cmattyy.auditor.backend.scripting.events.GeneralScriptEvents.AssetQueryScriptEvent;
import cmattyy.auditor.backend.scripting.events.PlayScriptEvents.PlayPickOptionScriptEvent;
import cmattyy.auditor.backend.scripting.events.PlayScriptEvents.PlayParseEntryEventScriptEvent;
import cmattyy.auditor.backend.scripting.events.PlayScriptEvents.PlayParseSequenceTagsScriptEvent;
import cmattyy.auditor.backend.scripting.events.PlayScriptEvents.PlaySetSequenceScriptEvent;

// Script.hx

function onAdded() {}
function onRemoved() {}

function toString():String
{
	return null;
}

// FlxG.signals

function onGameResized(event:GameResizedScriptEvent) {}
function onPreStateCreate(event:GamePreStateCreateScriptEvent) {}
function onFocusGained() {}
function onFocusLost() {}
function onPreDraw() {}
function onPostDraw() {}
function onPreGameReset() {}
function onPostGameReset() {}
function onPreGameStart() {}
function onPostGameStart() {}
function onPreStateSwitch() {}
function onPostStateSwitch() {}
function onPreUpdate() {}
function onPostUpdate() {}

// PlayState.hx

function onPause() {}
function onUnpause() {}
function onAcceptSelection(event:PlayPickOptionScriptEvent) {}
function onParseEntryEvent(event:PlayParseEntryEventScriptEvent) {}

// PlaySequenceHandler.hx

function onSequenceSet(event:PlaySetSequenceScriptEvent) {}
function onParseSequenceTags(event:PlayParseSequenceTagsScriptEvent) {}
function onSetScene(event:PlaySetSceneScriptEvent) {}

// general

function onAssetQuery(event:AssetQueryScriptEvent)
{
	if (ScriptTools.isA_B(event.transitionData.nextState, OptionsState))
	{
		switch (event.assetType)
		{
			case 'AUDIO':
				return [];

			case 'DATA':
				return [];

			case 'IMAGE':
				return [];
		}
	}

	return [];
}
