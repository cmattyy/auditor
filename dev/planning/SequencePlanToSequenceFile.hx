package dev.planning;

import json2object.*;
import sys.io.File;
import haxe.io.Path;
import sys.FileSystem;

using StringTools;

class SequenceFile
{
	public var statement:String = null;
	public var options:Array<SequenceOption> = [];

	public function new(s:String, o:Array<SequenceOption>)
	{
		this.statement = s;
		this.options = o;
	}
}

class SequenceOption
{
	public var option:String = null;

	@:optional
	public var event:
		{
			?event:String,
			?data:Dynamic,
		} = null;

	@:optional
	public var target:String = null;

	public function new(o, e, t)
	{
		this.option = o;
		this.event = e;
		this.target = t;
	}
}

class SequencePlanToSequenceFile
{
	static function main()
	{
		var texts = readDirectory('./dev/planning/sequences/').filter(f -> return f.endsWith('txt'));

		for (file in texts)
		{
			var read = linebreakSplit(File.getContent(file), false);
			var newfile = file.substr(2).replace('dev/planning', 'assets/gameplay').replace('.txt', '.json');

			var sequence:SequenceFile = new SequenceFile('', []);

			var statement:String = '';

			var done = false;

			for (i => line in read)
			{
				if (line.startsWith('> ')) done = true;
				if (done) continue;

				if (i != 0) statement += '\n';
				statement += '$line';
			}

			sequence.statement = statement;

			for (i => line in read)
			{
				if (!line.startsWith('>')) continue;

				var split = line.substr('> '.length).split(' ');

				var msg:String = '';
				var target:String = '';

				for (i => bit in split)
				{
					if (bit.startsWith('(') || bit.startsWith('[')) target = bit;
					else
					{
						if (i != 0) msg += ' ';
						msg += '$bit';
					}
				}
				
				trace(file);
				trace(msg, target);

				var option:SequenceOption = new SequenceOption(msg, null, null);

				// target = target.trim();
				var event = target.startsWith('[');

				target = target.replace('(', '').replace(')', '').replace('[', '').replace(']', '');

				if (event)
				{
					var etarget = target.trim();

					option.event = {};
					option.event.event = etarget.split('-')[0];
					option.event.data = etarget.split('-')[1];
				}
				else option.target = target.trim();

				sequence.options.push(option);
			}

			if (sequence.statement.trim().length < 1 || sequence.options.length < 1)
			{
				Sys.println('$file has a blank statement or no options');
				continue;
			}

			var writer = new JsonWriter<SequenceFile>(true);

			FileSystem.createDirectory(new Path(newfile).dir);
			File.saveContent(newfile, writer.write(sequence, '\t').replace('\\r', ''));
		}
	}

	public static function linebreakSplit(str:String, includeEmptySpace:Bool = true):Array<String>
	{
		if (str == null) return [];

		return [
			for (line in str?.split('\n') ?? []) if (line != null && line.trim() != null && line.trim().length > 0) line else if (includeEmptySpace) line
		];
	}

	public static function readDirectory(directory:String, ?recursive:Bool = true):Array<String>
	{
		var files:Array<String> = [];

		for (file in FileSystem.readDirectory(directory))
		{
			var path = '${Path.removeTrailingSlashes(directory)}/$file';

			if (FileSystem.isDirectory(path))
			{
				if (recursive) for (subpath in readDirectory(path)) files.push(subpath);
			}
			else files.push(path);
		}

		return files;
	}
}
