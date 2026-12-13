function scr_player_beakerintro()
{
	if grounded && !place_meeting(x, y + 1, obj_destructibles)
	{
		if sprite_index == sprites.slipsyrup
		{
			FMODevent_oneshot("event:/Sfx/Player/slipbump", x, y)
			vsp = -5
			image_index = 0
			image_speed = 0.35
			sprite_index = sprites.spinout
		}
		else if sprite_index == sprites.spinout
		{
			FMODevent_oneshot("event:/Sfx/Player/slipend", x, y)
			sprite_index = sprites.beakerintro
		}
		else if animation_end()
			state = scr_player_normal
	}
}
