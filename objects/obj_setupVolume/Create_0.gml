moving = array_create(3, 0)
name =
[
	string_dict("option_audio_master"),
	string_dict("option_audio_music"),
	string_dict("option_audio_sfx"),
	string_dict("option_apply"),
]
val =
[
	"MasterVolume",
	"MusicVolume",
	"SfxVolume",
]
sel = 0
fadespd = 0
fade = 0
image_alpha = 0
x = 24
y = 200
depth = -1000

screamSnd = FMODcreate_event("event:/Sfx/UI/Pause/slider")
fmod_studio_event_instance_start(screamSnd)
fmod_studio_event_instance_set_paused(screamSnd, true)