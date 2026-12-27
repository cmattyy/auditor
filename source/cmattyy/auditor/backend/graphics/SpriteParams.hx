package cmattyy.auditor.backend.graphics;

typedef SpriteParams =
{
	var ?graphic:String;

	var ?center:NBoolArray;
	var ?position:NFloatArray;
	var ?scrollFactor:NFloatArray;

	var ?rescale:NBool;
	var ?newWidth:NFloat;
	var ?newHeight:NFloat;

	var ?flipX:NBool;
	var ?flipY:NBool;

	var ?alpha:NFloat;

	var ?interactive:NBool;
}
