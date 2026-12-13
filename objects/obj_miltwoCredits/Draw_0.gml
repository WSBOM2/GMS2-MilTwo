draw_clear(c_black)
for (var i = 0; i < array_length(miltwocredits_credits); i++)
{
	var _q = miltwocredits_credits[i]
	var _a = asset_get_index($"spr_miltwoCredits_{_q[0]}")
	if _a >= 0
		draw_sprite(_a, current_time/300, x+64, y+64+i*200)
}