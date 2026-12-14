function scr_pauseSRB2()
{
	if active
	{
		draw_set_colour(c_white)
		gpu_set_blendenable(false)
	    draw_sprite(screenSprite, 0, 0, 0)
		gpu_set_blendenable(true)
		draw_sprite(screenSprite2, 0, 0, 0)
		draw_set_alpha(0.5)
		draw_rectangle_colour(0,0,960,540,0,0,0,0,false)
		draw_set_alpha(1)
		draw_set_font(global.skatenicfont)
		draw_set_valign(0)
		draw_set_halign(0)
		
		var _s = 2
		
		draw_rectangle_colour(64,64,64+524,64+108,#000052,#000052,#000052,#000052,false)
		pal_swap_set(pal_skatenic_font, 2, false)
		draw_text_transformed(64+16, 64+16, global.level == -4 ? "?" : string_dict($"level_{global.level}"), _s, _s, 0)
		draw_text_transformed(64+48, 64+64, "TIME:", _s, _s, 0)
		draw_text_transformed(64+48, 64+80, "SCORE:", _s, _s, 0)
		shader_reset()
		pal_swap_set(pal_skatenic_font, 1, false)
		draw_text_transformed(64+328, 64+64, timeString(global.level_timer), _s, _s, 0)
		draw_text_transformed(64+328, 64+80, global.collect, _s, _s, 0)
		shader_reset()
		
		var _x = 128, _y = 256
		
		draw_sprite_ext(spr_skatenic_pauseSelector, 0, _x-(8*_s), _y+selected*(9*_s), _s, _s, 0, c_white, 1)
		for (var i = 0; i < array_length(options); i++)
		{
			pal_swap_set(pal_skatenic_font, (selected == i) + 1, false)
			draw_text_transformed(_x, _y+i*(9*_s), string_dict(options[i].option), _s, _s, 0)
			shader_reset()
		}
		draw_set_halign(0)
	}
}