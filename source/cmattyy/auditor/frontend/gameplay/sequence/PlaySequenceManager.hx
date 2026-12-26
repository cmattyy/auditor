package cmattyy.auditor.frontend.gameplay.sequence;

class PlaySequenceManager
{
	public static function getSequence(id:String):PlaySequenceData
	{
		final dummy:PlaySequenceData =
			{
				statement: null,
				options: [
					{option: 'Okay.', event: {event: 'error'}}],
			};

		var report = (err:String) ->
		{
			err.log();

			dummy.statement = err;
			dummy.options[0].event.data = dummy.statement;

			return dummy;
		}

		if (id == null) return report('Null id');

		final path = id.gameplaySequencesPath().jsonExt();

		if (!path.exists()) return report('Missing sequence file : $path');

		try
		{
			return path.getJson();
		}
		catch (e)
		{
			return report('File ($path) parsed wrong : ${e.message}');
		}

		return report('idk');
	}

	public static function getAllSequences():NStringArray
	{
		final dir = ''.gameplaySequencesPath();
		final readDir = dir.readDirectory(true).filter(f -> return f.endsWith(''.jsonExt()));

		final list = [];

		for (file in readDir)
		{
			var sequencePath = file.substr(dir.length);
			sequencePath = sequencePath.substr(0, sequencePath.indexOf('.'));

			list.push(sequencePath);
		}

		return list;
	}

	public static function preloadSequences()
	{
		var soundscapeHandler = new PlaySoundscapeHandler(null);
		var nonexistantAudio:NStringArray = [];

		for (id in getAllSequences())
		{
			soundscapeHandler.parseSequenceTags(getSequence(id)?.tags ?? [], false);

			if (soundscapeHandler.audioToCache.length > 0) for (f in soundscapeHandler.audioToCache) if (!f.exists()) nonexistantAudio.push(f);
		}

		for (f in nonexistantAudio) 'Missing Audio : $f'.log();
	}
}
