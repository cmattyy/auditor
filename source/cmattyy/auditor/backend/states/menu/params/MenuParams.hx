package cmattyy.auditor.backend.states.menu.params;

typedef MenuParams =
{
	var ?orientation:MenuOrientation;

	var ?menuCam:MenuCamMenuParams;

	var ?selection:SelectionMenuParams;
	var ?selectionPiece:SelectionPieceMenuParams;

	var ?optionText:OptionTextMenuParams;

	var ?sounds:SoundsMenuParams;
}
