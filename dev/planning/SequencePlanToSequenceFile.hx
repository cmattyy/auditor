package dev.planning;

import haxe.Json;
import json2object.*;
import sys.io.File;
import haxe.io.Path;
import sys.FileSystem;

using StringTools;

class SequenceFile
{
	public var statement:String = null;
	public var options:Array<SequenceOption> = [];
	public var tags:Array<SequenceTag> = [];

	public function new(s:String, o:Array<SequenceOption>, t:Array<SequenceTag>)
	{
		this.statement = s;
		this.options = o;
		this.tags = t;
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

class SequenceTag
{
	@:optional
	public var tag:String;

	@:optional
	public var data:Dynamic;

	public function new(t, d:Dynamic)
	{
		this.tag = t;
		this.data = d;
	}
}

class SequencePlanToSequenceFile
{
	static function clearDir(dir:String = 'assets/gameplay/sequences/', loop = 0)
	{
		if (!FileSystem.exists(dir)) return;

		for (file in readDirectory(dir, true, true))
		{
			if (FileSystem.isDirectory(file))
			{
				clearDir(file, loop);
				continue;
			}

			try
			{
				FileSystem.deleteFile(file);
				trace('Deleted $file');
			}
			catch (e) {}
		}

		try
		{
			FileSystem.deleteDirectory(dir);
		}
		catch (e)
		{
			trace(loop, e);
			if (loop < 4) clearDir(loop + 1);
		}
	}

	static function main()
	{
		#if CLEAR_DIRECTORY
		clearDir();

		#if FORCE_SPTSF
		SPTSF();
		#end

		#else
		SPTSF();
		#end
	}

	static function SPTSF()
	{
		var texts = readDirectory('./dev/planning/sequences/').filter(f -> return f.endsWith('txt'));
		FileSystem.createDirectory('assets/gameplay/sequences/');

		for (file in texts)
		{
			var read = linebreakSplit(File.getContent(file), false);
			var newfile = file.substr(2).replace('dev/planning', 'assets/gameplay').replace('.txt', '.json');

			var sequence:SequenceFile = new SequenceFile('', [], []);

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

				sequence.options ??= [];
				sequence.options.push(option);
			}

			for (i => line in read)
			{
				if (!line.startsWith('#')) continue;

				var split = line.substr('# '.length).split(' ');

				var tag:String = '';
				var data:String = null;

				var inData = false;

				for (i => bit in split)
				{
					if (bit.startsWith('{') || inData)
					{
						data = bit;
						inData = true;
					}
					else
					{
						if (i != 0) tag += ' ';
						tag += '$bit';
					}
				}

				var tag:SequenceTag = new SequenceTag(tag, null);

				if (data != null && data?.length > 0 && data.trim()?.length > 0) tag.data = Json.parse(data.trim());

				sequence.tags.push(tag);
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

	public static function readDirectory(directory:String, ?recursive:Bool = true, ?includeDir:Bool = false):Array<String>
	{
		var files:Array<String> = [];

		if (!FileSystem.exists(directory)) return [];

		for (file in FileSystem.readDirectory(directory))
		{
			var path = '${Path.removeTrailingSlashes(directory)}/$file';

			if (FileSystem.isDirectory(path))
			{
				if (includeDir) files.push(path);
				if (recursive) for (subpath in readDirectory(path)) files.push(subpath);
			}
			else files.push(path);
		}

		return files;
	}
}
