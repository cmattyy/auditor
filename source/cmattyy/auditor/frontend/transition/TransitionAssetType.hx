package cmattyy.auditor.frontend.transition;

enum abstract TransitionAssetType(String) from String to String
{
    var DATA = 'DATA';
    var IMAGE = 'IMAGE';
    var AUDIO = 'AUDIO';
}