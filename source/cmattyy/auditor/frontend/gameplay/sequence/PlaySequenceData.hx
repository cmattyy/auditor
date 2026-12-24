package cmattyy.auditor.frontend.gameplay.sequence;

import cmattyy.auditor.backend.Aliases;

typedef PlaySequenceData =
{
	var statement:String;
	var ?options:NArray<PlaySequenceOptionData>;
	var ?tags:NArray<PlaySequenceTagData>;
}
