package cmattyy.auditor.backend.macro;

import haxe.macro.Context;

class DefineMacro
{
	public static macro function getDefineValue(define:String, ?defaultValue:Dynamic) return macro $v{Context.definedValue(define) ?? defaultValue ?? null};
}
