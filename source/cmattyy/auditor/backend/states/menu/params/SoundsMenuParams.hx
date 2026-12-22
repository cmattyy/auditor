package cmattyy.auditor.backend.states.menu.params;

typedef SoundsMenuParams = {
    var ?enabled:Null<Bool>;

    var ?selectSound:SoundParams;
    var ?confirmSound:SoundParams;
}