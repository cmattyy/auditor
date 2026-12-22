package cmattyy.auditor.backend.states;

interface IQueryAssetsState
{
	public function queryAssets(type:TransitionAssetType):Array<String>;
}
