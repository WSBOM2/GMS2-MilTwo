function scr_soundeffect(_sfx, _pitch = 1, _loop = 0){return _sfx >= 0 ? audio_play_sound(_sfx, 1, _loop, , , _pitch) : -4}

global.music = -4
global.musicAsset = -4
global.musicOld = -4
global.musicMult = -4
global.musicMultOld = -4
global.musicFade = 1

function scr_music(_sfx, fadein = 0, _savepos = 0)
{
	global.musicFade = !fadein
	if fadein
	{
		if audio_exists(global.musicOld)
			audio_stop_sound(global.musicOld)
		global.musicOld = audio_exists(global.music) ? global.music : -4
		global.musicMultOld = global.musicMult
	}
	var _pos = _savepos && audio_exists(global.music) ? audio_sound_get_track_position(global.music) : 0
	if !fadein && audio_exists(global.music)
		audio_stop_sound(global.music)
	global.musicAsset = _sfx
	global.musicMult = 1
	global.music = -4
	if audio_exists(global.musicAsset)
	{
		global.musicMult = audio_sound_get_gain(global.musicAsset)
		global.music = audio_play_sound(global.musicAsset, 10, 1, 0, _pos, 1)
	}
	return global.music
}