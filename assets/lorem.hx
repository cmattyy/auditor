import cmattyy.auditor.backend.tools.PathTools;
import cmattyy.auditor.backend.scripting.ScriptTools;
import cmattyy.auditor.frontend.options.OptionsState;
import cmattyy.auditor.frontend.gameplay.PlayState;
import flixel.FlxG;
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

// general

function onAssetQuery(event:AssetQueryScriptEvent)
{
	if (ScriptTools.isA_B(event.transitionData.nextState, OptionsState))
	{
		switch (event.assetType)
		{
			case 'AUDIO':
				return [
					PathTools.audioExt(PathTools.uiSoundPath('UI_select')),
					PathTools.audioExt(PathTools.uiSoundPath('UI_confirm')),

					PathTools.audioExt(PathTools.uiSoundPath('gameplay/UI_select')),
					PathTools.audioExt(PathTools.uiSoundPath('gameplay/UI_confirm')),

					PathTools.audioExt(PathTools.gameplaySoundscapesSoundPath('myinstants_mobile_phone_vibration')),
					PathTools.audioExt(PathTools.gameplaySoundscapesSoundPath('pixabay_soft_rain_ambient')),

					PathTools.audioExt(PathTools.path('Inst')),
					PathTools.ext(PathTools.path('BF Dadbattle Chromatic'), 'wav'),
				];

			case 'DATA':
				return [PathTools.ext(PathTools.path('Canvas Dimension Presets'), 'lua'),];

			case 'IMAGE':
				return [PathTools.pngExt(PathTools.path('spritemap1')),];
		}
	}

	return null;
}
