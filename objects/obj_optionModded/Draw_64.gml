draw_sprite_tiled_ext(spr_optionsBG, 3, bgpos, wave(-32*(1-(isSelectLrp*0.66)), 32*(1-(isSelectLrp*0.66)), 5, 0), 1, 1, c_white, 1)
draw_set_alpha(0.5)
draw_rectangle_colour(0,0,lerp(128, 960, isSelectLrp),540,0,0,0,0,false)
draw_set_alpha(1)

var _x = lerp(64, 256, isSelectLrp), _y = 270 + (mainSelectLrp * -96)
draw_set_font(global.creditsfont)
draw_set_halign(0)
draw_set_valign(1)
for (var i = 0; i < array_length(mainText); i++)
{
	var _c = 1-abs(mainSelectLrp-i)
	if _c > 0
	{
		_c = power(_c, 2)
		if isSelectLrp > 0
			draw_sprite_ext(spr_uparrowPT, 0, -32+isSelectLrp*(128+32), 270/2 + (_y + i * 96)/2, 1, 1, -90+((i-mainSelectLrp)*-25), c_white, _c)
		draw_set_alpha(_c)
		gpu_set_fog(true,c_aqua,0,1)
		draw_sprite(spr_optionModded_icons, i, 1 + _x, _y + i * 96)
		draw_sprite(spr_optionModded_icons, i, -1 + _x, _y + i * 96)
		draw_sprite(spr_optionModded_icons, i, _x, 1 + _y + i * 96)
		draw_sprite(spr_optionModded_icons, i, _x, -1 + _y + i * 96)
		gpu_set_fog(false,c_white,0,1)
		if isSelectLrp > 0
			draw_rectangle_colour(_x, _y + 16 + i * 96, _x + (64 + string_width(mainText[i]))*_c*isSelectLrp, _y - 16 + i * 96,c_aqua,c_aqua,c_aqua,c_aqua,false)
		draw_set_alpha(1)
	}
	draw_sprite(spr_optionModded_icons, i, _x, _y + i * 96)
	if isSelectLrp > 0
		draw_text_transformed(_x + 64, _y + i * 96, mainText[i], isSelectLrp, 1, 0)
}
draw_set_valign(0)

draw_set_font(global.smallfont)
var _opt = options[mainSelect]
var _x = 172+(isSelectLrp*832)
for (var i = 0; i < array_length(_opt); i++)
{
	draw_set_colour(select == i ? c_aqua : c_white)
	draw_text(_x, 64 + i * 20, string_lower(string_dict($"option_modded_title_{_opt[i][0]}")))
	draw_text(_x+340, 64 + i * 20, variable_global_get(_opt[i][1]) ? "on" : "off")
}
draw_set_colour(c_white)