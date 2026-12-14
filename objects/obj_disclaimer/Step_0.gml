with obj_player
{
	state = -4
	hsp = 0
	vsp = 0
	x = -200
	y = -200
}

if active
{
	image_alpha = lerp(image_alpha, 1, 0.065)
	x = lerp(x, 64+sin(current_time/1000)*4, 0.065)
	y = lerp(y, 64+cos(current_time/1000)*4, 0.065)
	if mky_jump2 || pky_jump2
		active = false
}
else
{
	spd -= 0.05
	image_alpha += spd/55
	x += spd
	if x < 0
	{
		if file_exists(game_save_id+$"setupdone_v{global.setupversion}.txt")
		{
			with obj_player
				targetRoom = rm_menu_mainMenu
			if scr_fadeout()
				instance_destroy()
		}
		else
		{
			instance_create(0,0,obj_setup)
			instance_destroy()
		}
	}
}