package cmattyy.auditor.frontend.debug.handlers;

import flixel.math.FlxMath;

class SequenceRelatedDebugSubState extends MenuSubState
{
	var seqRelatedState:ISequenceRelatedDebugState;

	override public function new(seqRelatedState:ISequenceRelatedDebugState)
	{
		super(
			{
				selection:
					{
						shift:
							{
								enabled: true,
							}
					},
				selectionPiece:
					{
						height: 24,
						yOffset: 12,
					},
				optionText:
					{
						selectionDependentAlpha: true,
						size: 16,
						yOffset: 0,
					},
				sounds:
					{
						selectSoundData:
							{
								filename: 'UI_select'.uiGameplaySoundPath().audioExt(),
							},
						confirmSoundData:
							{
								filename: 'UI_confirm'.uiGameplaySoundPath().audioExt(),
							}
					},
				menuCam:
					{
						enabled: true,
					},
			});

		this.seqRelatedState = seqRelatedState;

		options = PlaySequenceManager.getAllSequences();
	}

	override function create()
	{
		selection = seqRelatedState?.sequenceList?.indexOf(seqRelatedState?.sequenceID ?? null);
		if (selection < 0) selection = 0;

		FlxG.cameras.add(this.camera = new FlxCamera(), false);
		this.camera.bgColor.alpha = 0;

		super.create();
	}

	override function acceptSelection()
	{
		super.acceptSelection();

		if (seqRelatedState != null) seqRelatedState.acceptSequenceSelection(options[selection]);
		close();
	}

	override function update(elapsed:Float)
	{
		super.update(elapsed);

		bgColor.alphaFloat = FlxMath.lerp(bgColor.alphaFloat, 0.3, 0.08);
	}

	override function destroy()
	{
		FlxG.cameras.remove(this.camera);
		this.camera.destroy();

		super.destroy();
	}
}
