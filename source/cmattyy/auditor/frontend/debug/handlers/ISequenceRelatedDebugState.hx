package cmattyy.auditor.frontend.debug.handlers;

interface ISequenceRelatedDebugState
{
	public var sequence:PlaySequenceData;
	public var sequenceList:Array<String>;
	public var sequenceID:String;

	public function acceptSequenceSelection(sequence:String):Void;
}
