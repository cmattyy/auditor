package dev.planning;

import sys.FileSystem;
import sys.io.File;
import dev.planning.SequencePlanToSequenceFile;
import json2object.*;

using StringTools;

class SequenceUsageChecker
{
	static function main()
	{
		var files:Array<String> = [];
		var filesUseCount:Map<String, Int> = [];

		for (file in SequencePlanToSequenceFile.readDirectory('assets/gameplay/sequences/'))
		{
			if (!file.endsWith('json')) continue;

			var id = file.substr('assets/gameplay/sequences/'.length);
			id = id.substr(0, id.length - '.json'.length);

			files.push(id);
			filesUseCount.set(id, 0);
		}

		for (fileID in files)
		{
			var fullpath = 'assets/gameplay/sequences/$fileID.json';

			if (!FileSystem.exists(fullpath)) continue;

			var parsed:SequenceFile = new JsonParser<SequenceFile>().fromJson(File.getContent(fullpath));

			for (option in parsed?.options ?? [])
			{
				if (option.target == null) continue;

				if (filesUseCount.exists(option.target)) filesUseCount.set(option.target, (filesUseCount.get(option.target) + 1));
				#if !IGNORE_NONEXISTANT
				else filesUseCount.set('${option.target} ($fileID)', -1);
				#end
			}
		}

		for (key => value in filesUseCount)
		{
			if (value > 0) continue;

			Sys.println('${key} : $value');
		}
	}
}
