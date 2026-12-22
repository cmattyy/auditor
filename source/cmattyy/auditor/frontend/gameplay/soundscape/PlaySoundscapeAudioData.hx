package cmattyy.auditor.frontend.gameplay.soundscape;

typedef PlaySoundscapeAudioData =
{
	var file:String;
	var ?volume:Null<Float>;
    var looping:Null<Bool>;
    var ?effects:Array<PlaySoundscapeAudioEffectData>;
}
