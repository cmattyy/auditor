package cmattyy.auditor.frontend.mainmenu;

enum abstract MainMenuOptions(String) from String to String
{
	var NEW = 'NEW GAME';
	var CONTINUE = 'CONTINUE GAME';
	var CREDITS = 'CREDITS';
	var ACHIEVEMENTS = 'ACHIEVEMENTS';
	var OPTIONS = 'OPTIONS';
	var QUIT = #if web 'CLOSE GAME' #else 'QUIT GAME' #end;
}
