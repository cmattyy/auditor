package cmattyy.auditor.frontend.debug.seqviewer;

import flixel.math.FlxMath;

class SeqViewerSelectorSubState extends MenuSubState
{
	var seqViewer:SequenceViewerState;

	override public function new(seqViewer:SequenceViewerState)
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

		this.seqViewer = seqViewer;

		options = PlaySequenceManager.getAllSequences();
	}

	override function create()
	{
		selection = seqViewer?.sequenceList?.indexOf(seqViewer?.sequenceID ?? null);
		if (selection < 0) selection = 0;

		super.create();
	}

	override function acceptSelection()
	{
		super.acceptSelection();

		if (seqViewer != null) seqViewer.acceptSelection(options[selection]);
		close();
	}

	override function update(elapsed:Float)
	{
		super.update(elapsed);

		bgColor.alphaFloat = FlxMath.lerp(bgColor.alphaFloat, 0.3, 0.08);
	}
}
