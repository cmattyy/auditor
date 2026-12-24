package cmattyy.auditor.backend.controls;

import flixel.input.keyboard.FlxKey;
import flixel.addons.input.FlxControls;
import flixel.addons.input.FlxControlInputType;
import flixel.addons.input.FlxControlInputType.FlxMouseInputType.Motion as MouseMove;
import flixel.addons.input.FlxControlInputType.FlxMouseInputType.Drag as MouseDrag;
import flixel.addons.input.FlxControlInputType.FlxKeyInputType.Multi as MultiKey;
import flixel.addons.input.FlxControlInputType.FlxKeyInputType.Arrows as ArrowKeys;
import flixel.addons.input.FlxControlInputType.FlxGamepadInputType.Multi as MultiPad;
import flixel.addons.input.FlxControlInputType.FlxVirtualPadInputType.Multi as MultiVPad;
import flixel.addons.input.FlxControlInputType.FlxVirtualPadInputType.Arrows as VPadArrows;
import flixel.addons.input.FlxControlInputType.FlxVirtualPadInputID as VPad;
import flixel.input.gamepad.FlxGamepadInputID as GPad;
import flixel.input.keyboard.FlxKey as Key;

class Controls extends FlxControls<Inputs>
{
	public static var instance:Controls;

	public var keys(default, never):Map<Inputs, NKeyArray> = [
		LEFT => [Key.LEFT, Key.A],
		DOWN => [Key.DOWN, Key.S],
		UP => [Key.UP, Key.W],
		RIGHT => [Key.RIGHT, Key.D],
		ACCEPT => [Key.ENTER],
		LEAVE => [Key.ESCAPE],
		DEBUG_RELOAD => [Key.F5],
		DEBUG_MENU => [Key.SEVEN],
		CREDITS_RELOAD => [Key.F1],
	];

	function getDefaultMappings():ActionMap<Inputs>
	{
		return convertKeysToMappings();
	}

	public function replaceMappings()
	{
		clearMappings();
		addMappings(convertKeysToMappings());
	}

	public function convertKeysToMappings():ActionMap<Inputs>
	{
		var k:ActionMap<Inputs> = [];

		for (input => key in keys)
		{
			var newKeys:NArray<FlxControlInputType> = [];

			for (ks in key)
				newKeys.push(convertKeyToFCIT(ks));

			k.set(input, newKeys);
		}

		return k;
	}

	public function convertKeyToFCIT(ks:NKey)
		return FlxControlInputType.fromKey(ks);

	public function getKeyStringList(input:Inputs):NStringArray
	{
		var keyArray = keys.get(input);
		return (keyArray == null) ? null : keyArray?.toStringList();
	}

	public function getKeyReadableStringList(input:Inputs):String
	{
		var keyArray = keys.get(input);
		return (keyArray == null) ? null : keyArray?.toReadableString();
	}
}
