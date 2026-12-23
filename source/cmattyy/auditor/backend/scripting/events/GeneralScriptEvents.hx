package cmattyy.auditor.backend.scripting.events;

class AssetQueryScriptEvent extends ScriptEvent
{
	public var assetType(default, null):TransitionAssetType;
	public var transitionData(default, null):TransitionData;

	override public function new(assetType:TransitionAssetType, transitionData:TransitionData)
	{
		super();

		this.assetType = assetType;
		this.transitionData = transitionData;
	}

	override function toString():String
		return 'AssetQueryScriptEvent(assetType: $assetType, transitionData: $transitionData)';
}
