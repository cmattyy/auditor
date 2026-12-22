package cmattyy.auditor.backend.audio;

class SoundManager
{
	public static function playSound(params:SoundParams):Sound
	{
        if (params == null) return null;
        
		var sound = new Sound().applyParams(params);
		FlxG.sound.list.add(sound);
		sound.play();

        return sound;
	}

    public static function playPersistingSound(params:SoundParams):Sound
    {
        var sound = playSound(params);

        if (sound == null) return null;

        sound.persist = true;
        return sound;
    }
}
