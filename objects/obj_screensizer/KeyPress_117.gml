var _d = date_current_datetime()
var _b = $"{game_save_id}screenshots/{date_get_year(_d)}-{date_get_month(_d)}-{date_get_day(_d)}--{date_get_hour(_d)}-{date_get_minute(_d)}-{date_get_second(_d)}"
var _s = $"{_b}.png"
for (var i = 1; file_exists(_s); i++)
	_s = $"{_b}_{i}.png"
screen_save(_s)
if instance_exists(obj_message)
	instance_destroy(obj_message)
with instance_create(0,0,obj_message)
	text = $"Saved screenshot in...\n{string_replace_all(_s, "/", "\\")}"