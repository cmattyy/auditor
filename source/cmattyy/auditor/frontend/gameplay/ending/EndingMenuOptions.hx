package cmattyy.auditor.frontend.gameplay.ending;

enum abstract EndingMenuOptions(String) from String to String
{
	var NEW = 'NEW GAME';
	var RESTART = 'RESTART GAME';
	var LEAVE = 'LEAVE';
}
