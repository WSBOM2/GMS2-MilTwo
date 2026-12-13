if !variable_instance_exists(id,"miltwocredits_ready")
	miltwocredits_ready = true
else
	exit

miltwocredits_credits = json_parse(loadString("data/misc/miltwo_credits.json"))
array_insert(miltwocredits_credits, 0, ["Back", "note : press confirm on any person to see all\nsprites they did or view music tracks they composed..."])
for (var i = 1; i < array_length(miltwocredits_credits); i++)
{
    var _q = miltwocredits_credits[i]
    for (var j = 2; j < array_length(_q); j++)
        _q[j] = asset_get_index(_q[j])
}


miltwocredits_creditsshow = []
miltwocredits_selected = 0
miltwocredits_yoffset = 0
miltwocredits_starty = []
miltwocredits_startoffset = []
miltwocredits_extendview_enabled = false
miltwocredits_extendview_selected = 0
miltwocredits_extendview_music = -4

var _yy = 0, kl = array_length(miltwocredits_credits)
draw_set_font(global.creditsfont)
for (var k = 0; k < kl; k++)
{
	miltwocredits_starty[k] = _yy
	var ki = miltwocredits_credits[k]
	var kil = array_length(ki)
	miltwocredits_creditsshow[k] = [ki[0], ki[1]]
	_yy += string_height(ki[0])
	var _yoffset = 0
	for (var j = 2; j < kil; j++)
	{
		if sprite_exists(ki[j])
		{
			var _h = sprite_get_height(ki[j])
			if _h < 350
			{
				array_push(miltwocredits_creditsshow[k], ki[j])
				_yoffset = max(_yoffset, _h)
			}
		}
	}
	_yy += _yoffset+48
	if k == 0
		_yy += 72
	miltwocredits_startoffset[k] = _yoffset+48
}