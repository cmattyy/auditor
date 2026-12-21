package cmattyy.auditor.frontend.mainmenu;

class MenuSelectionPiece extends Sprite
{
	public var parent(default, null):MenuState;

	override public function new(parent:MenuState)
	{
		super();

		makeGraphicOptimized(8, 48, 0xFFFFF987);

		this.parent = parent;
	}

	public function updatePiece()
	{
		if (parent == null)
			return;

        final text = parent?.optionsTextGroup?.members[parent.selection];

		y = text?.y ?? 0;
		y -= text.height;
		y += height * 0.5;
	}
}
