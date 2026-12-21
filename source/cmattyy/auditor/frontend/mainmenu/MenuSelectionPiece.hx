package cmattyy.auditor.frontend.mainmenu;

class MenuSelectionPiece extends Sprite
{
	public var parent(default, null):MenuState;

	override public function new(parent:MenuState)
	{
		super();

		makeGraphicOptimized(24, 48, 0xFFFFF987);

		this.parent = parent;
	}

	public function updatePiece()
	{
		if (parent == null)
			return;

		y = parent?.optionsTextGroup?.members[parent.selection]?.y ?? 0 - this.height;
	}
}
