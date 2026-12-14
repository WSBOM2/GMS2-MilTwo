info = json_parse(loadString("data/misc/miltwo_credits.json"))
extra = []
icon = []
for (var i = 0; i < array_length(info); i++)
{
    var _q = info[i], _arr = [0, 0]
    for (var j = 2; j < array_length(_q); j++)
	{
        _q[j] = asset_get_index(_q[j])
		if audio_exists(_q[j]) _arr[0]++
		if sprite_exists(_q[j]) _arr[1]++
	}
	
	var _str = "made"
	if _arr[0] > 0 _str = $"{_str} {_arr[0]} music track" + (_arr[0] > 1 ? "s " : " ") + (_arr[1] > 0 ? ":" : "")
	if _arr[1] > 0 _str = $"{_str} {_arr[1]} sprite" + (_arr[1] > 1 ? "s " : " ")
	array_push(extra, _str)
	
	var _ico = asset_get_index($"spr_miltwoCredits_{_q[0]}")
	if _ico < 0
		_ico = spr_miltwoCredits__default
	array_push(icon, _ico)
}

//its ok you dont have to do it anymore

y = 0

depth = -9998