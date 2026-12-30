import cmattyy.auditor.frontend.gameplay.PlayState;
import cmattyy.auditor.backend.scripting.ScriptTools;
import cmattyy.auditor.backend.scripting.events.PlayScriptEvents.PlaySetSceneScriptEvent;

function onSetScene(event:PlaySetSceneScriptEvent)
{
	if (event.caller == null) return;

	switch (event.scene)
	{
		case 'meeting', 'meeting_boss', 'meeting_boss_job':
			event.caller.sceneSprite.scale.set(0.5, 0.5);

		case 'seth_wrist','seth_strangle','seth_strangle_both':
			event.caller.sceneSprite.scale.set(0.5, 0.5);

		default:
			ScriptTools.log('scene: ' + event.scene, this);
	}
}
