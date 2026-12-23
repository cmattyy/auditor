package cmattyy.auditor.frontend.gameplay.soundscape;

typedef PlaySoundscapeAudioData =
{
	var file:String;
	var ?volume:NFloat;
    var looping:NBool;
    var ?effects:NArray<PlaySoundscapeAudioEffectData>;
}
