package cmattyy.auditor.backend.save;

import lime.app.Application;

class Save
{
	public static var instance:Save;

	public var data(get, null):SaveData;

	function get_data():SaveData
		return FlxG.save.data.game;

	function set_data(data:SaveData):SaveData
		return FlxG.save.data.game = data;

	public function new()
	{
		initalize();
	}

	public function initalize()
	{
		FlxG.save.bind('Auditor', '.CMattyy');

		if (FlxG.save.data.volume != null)
			FlxG.sound.volume = FlxG.save.data.volume;

		if (FlxG.save.data.mute != null)
		{
			FlxG.sound.muted = !FlxG.save.data.mute;
			FlxG.sound.toggleMuted();
		}

		// #if web
		// trace(FlxG.save.data);
		// #end

		FlxG.save.data.game ??= {};

		data.sequencePath ??= null;
		data.startingSequencePath ??= null;

		// trace(data);

		Application.current.onExit.add(l ->
		{
			flush();
		});
	}

	public function clear()
		data = {};

	public function flush()
	{
		data = {
			sequencePath: data.sequencePath ?? null,
			startingSequencePath: data.sequencePath ?? null,
		};

		FlxG.save.data.volume = FlxG.sound.volume;
		FlxG.save.data.mute = FlxG.sound.muted;

		// trace(FlxG.save.data);
		FlxG.save.flush();
	}
}
