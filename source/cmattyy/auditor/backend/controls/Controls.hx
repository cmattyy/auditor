package cmattyy.auditor.backend.controls;

import flixel.addons.input.FlxControls;
import flixel.addons.input.FlxControlInputType;

class Controls extends FlxControls<Input>
{
	public static var instance:Controls;

	public function getKeyList(input:Input):NKeyArray
	{
		var list = this.getInputsOf(input);
		var keyList:NKeyArray = [];

		for (input in list)
		{
			if (!(input is FlxKeyInputType)) continue;

			var FKIT = cast(input, FlxKeyInputType) ?? continue;

			switch (FKIT)
			{
				case Lone(id):
					keyList.push(id);

				default:
					continue;
			}
		}

		return keyList;
	}

	public function getKeyStringList(input:Input):NStringArray
		return getKeyList(input)?.toStringList();

	public function getKeyReadableStringList(input:Input):String
		return getKeyList(input)?.toReadableString();
}
