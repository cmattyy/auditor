package cmattyy.auditor.frontend.gameplay.handlers;

import flixel.group.FlxContainer.FlxTypedContainer;

class PlaySoundscapeHandler implements IPlayHandler
{
	public var play:PlayState;

	public var audio:Array<Sound>;

	public var data:PlaySoundscapeData = null;

	public var files(get, never):Array<String>;

	function get_files():Array<String>
		return [for (file in audio) file.filename];

	public var refreshComplete:Null<Bool> = false;

	public var audioToCache:Array<String> = [];

	public function new(play:PlayState)
	{
		this.play = play;
	}

	public function parseSequenceTags(tags:Array<PlaySequenceTagData>, ?fullyInit:Null<Bool> = true)
	{
		if (audio == null)
			this.audio = [];

		if (tags == null || tags.length == 0)
			return;

		for (entry in tags)
		{
			switch (entry.tag.toLowerCase())
			{
				case 'set_soundscape':
					setSoundscape(entry.data.soundscape ?? null, fullyInit);

				case 'pause_soundscape':
					pauseSounds();

				case 'stop_soundscape', 'clear_soundscape':
					clearSounds();

				default:
					'Unimplemented entry tag: ${entry.tag.toLowerCase()}'.log();
			}
		}
	}

	public function setSoundscape(soundscape:String, ?fullyInit:Null<Bool> = true)
	{
		audioToCache = [];

		final soundscapeDataPath = soundscape.gameplaySoundscapesDataPath().jsonExt();

		if (soundscape == null || !soundscapeDataPath.exists())
			'Unknown soundscape: $soundscape'.log();
		else
			data = soundscapeDataPath.getJson();

		if (data == null || data.soundscape == null || data.soundscape.length == 0)
			return;

		if (!fullyInit)
		{
			for (entry in data.soundscape)
			{
				final path = entry.file.gameplaySoundscapesSoundPath().audioExt();

				if (!audioToCache.contains(path) && path.exists())
					audioToCache.push(path);
			}

			return;
		}

		for (entry in data.soundscape)
		{
			final path = entry.file.gameplaySoundscapesSoundPath().audioExt();

			if (files.contains(path) || !path.exists())
				continue;

			var audioFile = new Sound().load(path);
			audio.push(audioFile);
			FlxG.sound.list.add(audioFile);

			audioFile.looped = entry.looping;
			audioFile.volume = entry.volume;

			@:privateAccess
			audioFile.onComplete = () -> if (!audioFile.looped && !audioFile._paused)
			{
				audio.remove(audioFile);
				removeAudio(audioFile);
			}

			audioFile.play();

			parseAudioEffects(audioFile, entry.effects);
		}

		refreshComplete = false;

		refreshSoundscape();
	}

	public function refreshSoundscape()
	{
		var removeQueue:Array<Sound> = [];

		for (i => audioFile in audio)
		{
			if (audioFile == null)
				continue;

			final filteredSoundScape = data?.soundscape?.filter(d -> return d.file.gameplaySoundscapesSoundPath().audioExt() == audioFile.filename);

			if (filteredSoundScape.length >= 1)
			{
				audioFile.looped = filteredSoundScape[0].looping;
				audioFile.play();

				if (!refreshComplete)
					parseAudioEffects(audioFile, filteredSoundScape[0].effects);
			}
			else
				removeQueue.push(audioFile);
		}

		for (audioFile in removeQueue)
		{
			audio.remove(audioFile);
			removeAudio(audioFile);
		}

		refreshComplete = true;
	}

	public function parseAudioEffects(audio:Sound, effects:Array<PlaySoundscapeAudioEffectData>)
	{
		if (effects == null || effects.length == 0)
			return;

		for (entry in effects)
		{
			switch (entry.effect.toLowerCase())
			{
				case 'fade':
					if (entry.data == null)
						continue;

					final fadeDuration:Null<Float> = entry.data?.fadeDuration;

					if (fadeDuration == null)
						continue;

					final fadeIn:Null<Bool> = entry.data?.fadeIn ?? false;
					final fadeFrom:Null<Float> = entry.data?.fadeFrom ?? 0;
					final fadeTo:Null<Float> = entry.data?.fadeTo ?? 0;

					if (fadeIn)
						audio.fadeIn(fadeDuration, fadeFrom, audio.volume);
					else
						audio.fadeOut(fadeDuration, fadeTo);

				default:
					'Unimplemented effect: ${entry.effect}'.log();
					'                data: ${entry.data}'.log();
			}
		}
	}

	public function removeAudio(sound:Sound)
	{
		FlxG.sound.list.remove(sound);

		try
		{
			sound.destroy();
			sound = null;
		}
		catch (e)
		{
			e.message.log();
		}
	}

	public function clearSounds()
	{
		if (audio.length < 1) return;

		for (i in 0...audio.length)
			removeAudio(audio[i]);
		audio = [];
	}

	public function pauseSounds()
	{
		for (audioFile in audio)
			if (audioFile != null)
				audioFile.pause();
			else
			{
				audio.remove(audioFile);
				removeAudio(audioFile);
			}
	}

	public function resumeSounds()
	{
		refreshSoundscape();
	}
}
