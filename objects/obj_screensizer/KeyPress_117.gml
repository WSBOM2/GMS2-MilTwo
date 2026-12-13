var _d = date_current_datetime()
var _s = $"{date_get_year(_d)}-{date_get_month(_d)}-{date_get_day(_d)}--{date_get_hour(_d)}-{date_get_minute(_d)}-{date_get_second(_d)}"
screen_save($"{game_save_id}/screenshots/{_s}.png")