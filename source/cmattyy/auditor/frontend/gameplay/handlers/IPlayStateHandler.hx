package cmattyy.auditor.frontend.gameplay.handlers;

class IPlayStateHandler implements IPlayHandler
{
	public var play:IPlayState;

	public function new(play:IPlayState)
	{
		this.play = play;
	}

	public function parseEntryEvent(event:PlaySequenceOptionEventData)
	{
		ScriptBox.instance.call('onParseEntryEvent', [new PlayParseEntryEventScriptEvent(play, play.sequenceHandler.sequenceID, event)]);

		if (event == null || event.event == null || event.data == null) return;

		switch (event.event.toLowerCase())
		{
			case 'err', 'error':
				'Error: ${event.data}'.log();
				TransitionState.switchState(
					{
						nextState: new ErrorState(event.data),
					});

			case 'ending', 'end':
				'Ending: ${event.data}'.log();
				TransitionState.switchState(
					{
						nextState: new EndingState(event.data),
					});

			default:
				'Unimplemented entry event: ${event.event}'.log();
				'                     data: ${event.data}'.log();
		}
	}

	public function setScene(newscene:String, ?fullyInit:Bool)
	{
		if (play == null) return;

		var playState:State = cast(play, State);

		var scenesEnabled:NBool = Save.instance.data.options.scenes ?? true;

		if (!scenesEnabled) newscene = null;

		if (play.scene == newscene && scenesEnabled) return;

		if (play.novelBackdrop != null) play.novelBackdrop.visible = newscene == null;

		if (fullyInit) play.scene = newscene;

		if (newscene == null)
		{
			if (play.sceneSprite != null)
			{
				if (playState != null) playState.remove(play.sceneSprite);
				play.sceneSprite?.destroy();
			}

			play.sceneSprite = null;
			ScriptBox.instance.call('onSetScene', [
				new PlaySetSceneScriptEvent(play, play.sequenceHandler.sequenceID, null, scenesEnabled)
			]);

			return;
		}

		final graphic = newscene.gameplayScenesPath().pngExt();

		if (!fullyInit)
		{
			play.imagesToCache.push(graphic);
			return;
		}

		if (play.sceneSprite == null) play.sceneSprite = new Sprite();

		play.sceneSprite.applyParams(
			{
				graphic: graphic,
				center: [true, true],
			});

		ScriptBox.instance.call('onSetScene', [
			new PlaySetSceneScriptEvent(play, play.sequenceHandler.sequenceID, newscene, scenesEnabled)
		]);

		if (playState != null) if (!playState.members.contains(play.sceneSprite)) playState.insert(0, play.sceneSprite);
	}
}
