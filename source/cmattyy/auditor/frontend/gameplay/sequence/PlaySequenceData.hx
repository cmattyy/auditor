package cmattyy.auditor.frontend.gameplay.sequence;

typedef PlaySequenceData =
{
	var statement:String;
	var ?options:NArray<PlaySequenceOptionData>;
	var ?tags:NArray<PlaySequenceTagData>;
}
