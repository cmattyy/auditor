package cmattyy.auditor.backend.states.menu.params;

typedef SoundsMenuParams = {
    var ?enabled:Null<Bool>;

    var ?selectSoundEnabled:Null<Bool>;
    var ?selectSoundData:SoundParams;

    var ?confirmSoundEnabled:Null<Bool>;
    var ?confirmSoundData:SoundParams;
}