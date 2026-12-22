package cmattyy.auditor.frontend.gameplay.sequence;

class PlaySequenceManager
{
	public static function getSequence(id:String):PlaySequenceData
	{
		final dummy:PlaySequenceData = {
			statement: null,
			options: [{option: 'Okay.', event: 'error'}],
		};

		final path = id.gameplaySequencesPath().jsonExt();

		if (path.exists())
		{
			final file:PlaySequenceData = path.getJson();

			if (file.statement != null)
				return file;
			else
				trace('File parsed wrong: $path');
		}
		else
			trace('Missing file: $path');

		return dummy;
	}
}
