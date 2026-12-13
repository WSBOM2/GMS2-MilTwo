miltwocredits_credits = json_parse(loadString("data/misc/miltwo_credits.json"))
for (var i = 0; i < array_length(miltwocredits_credits); i++)
{
    var _q = miltwocredits_credits[i]
    for (var j = 2; j < array_length(_q); j++)
        _q[j] = asset_get_index(_q[j])
}

//its ok you dont need to hurt yourself

y = 0