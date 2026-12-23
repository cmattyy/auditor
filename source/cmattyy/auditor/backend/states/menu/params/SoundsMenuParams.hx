package cmattyy.auditor.backend.states.menu.params;

typedef SoundsMenuParams = {
    var ?enabled:NBool;

    var ?selectSoundEnabled:NBool;
    var ?selectSoundData:SoundParams;

    var ?confirmSoundEnabled:NBool;
    var ?confirmSoundData:SoundParams;
}