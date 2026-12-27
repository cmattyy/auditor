import cmattyy.auditor.frontend.gameplay.PlayState;
import cmattyy.auditor.backend.scripting.ScriptTools;
import cmattyy.auditor.backend.scripting.events.PlayScriptEvents.PlaySetSceneScriptEvent;

function onSetScene(event:PlaySetSceneScriptEvent)
{
	if (PlayState.instance == null) return;

	switch (event.scene)
	{
		case 'meeting', 'meeting_boss':
			PlayState.instance.sceneSprite.scale.set(0.5, 0.5);

		default:
			ScriptTools.log('scene: ' + event.scene, this);
	}
}
