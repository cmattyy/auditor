import cmattyy.auditor.frontend.gameplay.PlayState;
import cmattyy.auditor.backend.scripting.ScriptTools;
import cmattyy.auditor.backend.scripting.events.PlayScriptEvents.PlaySetSceneScriptEvent;

function onSetScene(event:PlaySetSceneScriptEvent)
{
	if (PlayState.instance == null) return;

	switch (event.scene)
	{
		case 'meeting', 'meeting_boss', 'meeting_boss_job':
			PlayState.instance.sceneSprite.scale.set(0.25, 0.25);

		case 'seth_wrist','seth_strangle','seth_strangle_both':
			PlayState.instance.sceneSprite.scale.set(0.25, 0.25);

		default:
			ScriptTools.log('scene: ' + event.scene, this);
	}
}
