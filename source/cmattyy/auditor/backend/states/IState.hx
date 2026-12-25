package cmattyy.auditor.backend.states;

interface IState
{
	public var controls(get, never):Controls;
	public var mouseEnabled:NBool;
	public var drawCount:NInt;
}
