package cmattyy.auditor.frontend.gameplay.pause;

enum abstract PauseMenuOptions(String) from String to String
{
	var RESUME = 'RESUME';
	var RESTART = 'RESTART';
	var OPTIONS = 'OPTIONS';
	var LEAVE = 'LEAVE';
}
