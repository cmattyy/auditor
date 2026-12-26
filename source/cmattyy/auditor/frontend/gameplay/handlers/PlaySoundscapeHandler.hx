package cmattyy.auditor.frontend.gameplay.handlers;

import flixel.group.FlxContainer.FlxTypedContainer;

class PlaySoundscapeHandler implements IPlayHandler
{
	public var play:PlayState;

	public var audio:NArray<Sound>;

	public var data:PlaySoundscapeData = null;

	public var files(get, never):NStringArray;

	function get_files():NStringArray return [for (file in audio) file.filename];

	public var refreshComplete:NBool = false;

	public var audioToCache:NStringArray = [];

	public var unknownAudio:NStringArray = [];
	public var unknownSoundscape:NStringArray = [];

	public function new(play:PlayState)
	{
		this.play = play;
	}

	public function parseSequenceTags(tags:NArray<PlaySequenceTagData>, ?fullyInit:NBool = true)
	{
		if (audio == null) this.audio = [];

		if (!tags.valid()) return;

		for (entry in tags)
		{
			switch (entry.tag.toLowerCase())
			{
				case 'set_soundscape':
					setSoundscape(entry.data, fullyInit);

				case 'pause_soundscape':
					pauseSounds();

				case 'stop_soundscape', 'clear_soundscape':
					clearSounds();

				default:
					'Unimplemented entry tag: ${entry.tag.toLowerCase()}'.log();
			}
		}
	}

	public function setSoundscape(param:NDynamic, ?fullyInit:NBool = true)
	{
		audioToCache = [];

		if (param == null) return;

		var soundscape:String = param?.soundscape ?? null;
		var syncWithPrevious:NBool = param?.syncWithPrevious ?? true;

		final soundscapeDataPath = soundscape.gameplaySoundscapesDataPath().jsonExt();

		if (soundscape == null || !soundscapeDataPath.exists())
		{
			if (unknownSoundscape.contains(soundscape)) return;

			unknownSoundscape.push(soundscape);
			'Unknown soundscape: $soundscape'.log();

			return;
		}
		else
		{
			data = soundscapeDataPath.getJson();

			if (unknownSoundscape.contains(soundscape)) unknownSoundscape.remove(soundscape);
		}

		if (data == null || !data.soundscape.valid()) return;

		if (!fullyInit)
		{
			for (entry in data.soundscape)
			{
				final path = entry.file.gameplaySoundscapesSoundPath().audioExt();

				if (!audioToCache.contains(path))
				{
					if (path.exists()) audioToCache.push(path);
					else if (!unknownAudio.contains(path))
					{
						'Missing Audio Entry: ${entry.file}'.log();
						unknownAudio.push(path);
					}
				}
			}

			return;
		}

		var highestTime:NFloat = 0;

		if (data.sync || syncWithPrevious) for (audioFile in audio) if (audioFile != null) if (audioFile.time > highestTime) highestTime = audioFile.time;

		for (entry in data.soundscape)
		{
			final path = entry.file.gameplaySoundscapesSoundPath().audioExt();

			if (files.contains(path)) continue;

			if (!path.exists())
			{
				if (!unknownAudio.contains(path))
				{
					'Missing Audio Entry: ${entry.file}'.log();
					unknownAudio.push(path);
				}

				continue;
			}

			if (unknownAudio.contains(path)) unknownAudio.remove(path);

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

		if (!data.sync || !syncWithPrevious) return;

		for (audioFile in audio) audioFile.time = highestTime;
	}

	public function refreshSoundscape()
	{
		var removeQueue:NArray<Sound> = [];

		for (i => audioFile in audio)
		{
			if (audioFile == null)
			{
				removeAudio(audioFile);
				continue;
			}

			final filteredSoundScape = data?.soundscape?.filter(d -> return d.file.gameplaySoundscapesSoundPath().audioExt() == audioFile.filename);

			if (filteredSoundScape.length >= 1)
			{
				audioFile.looped = filteredSoundScape[0].looping;
				audioFile.play();

				if (!refreshComplete) parseAudioEffects(audioFile, filteredSoundScape[0].effects);
			}
			else removeQueue.push(audioFile);
		}

		for (audioFile in removeQueue)
		{
			audio.remove(audioFile);
			removeAudio(audioFile);
		}

		refreshComplete = true;
	}

	public function parseAudioEffects(audio:Sound, effects:NArray<PlaySoundscapeAudioEffectData>)
	{
		if (!effects.valid()) return;

		for (entry in effects)
		{
			switch (entry.effect.toLowerCase())
			{
				case 'fade':
					if (entry.data == null) continue;

					final fadeDuration:NFloat = entry.data?.fadeDuration;

					if (fadeDuration == null) continue;

					final fadeIn:NBool = entry.data?.fadeIn ?? false;
					final fadeFrom:NFloat = entry.data?.fadeFrom ?? 0;
					final fadeTo:NFloat = entry.data?.fadeTo ?? 0;

					if (fadeIn) audio.fadeIn(fadeDuration, fadeFrom, audio.volume);
					else audio.fadeOut(fadeDuration, fadeTo);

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

		for (i in 0...audio.length) removeAudio(audio[i]);
		audio = [];
	}

	public function pauseSounds()
	{
		for (audioFile in audio) if (audioFile != null) audioFile.pause();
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
