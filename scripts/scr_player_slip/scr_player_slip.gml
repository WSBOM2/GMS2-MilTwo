function scr_player_slip()
{
    hsp = movespeed * xscale;
    image_speed = 0.35;
    
    if (place_meeting(x + hsp, y, obj_solid))
    {
        create_particleStatic(spr_bangeffect, x, y, 1);
        sprite_index = sprites.spinout;
        xscale *= -1;
        FMODevent_oneshot("event:/Sfx/Player/slipbump", x, y);
    }
    
    if (!grounded && sprite_index == sprites.beakerintro)
        sprite_index = sprites.spinout;
    
    if (grounded)
    {
        if (sprite_index == sprites.slipsyrup)
        {
            vsp = -5;
            create_particleStatic(spr_bangeffect, x, y, 1);
            sprite_index = sprites.spinout;
            image_index = 0;
            FMODevent_oneshot("event:/Sfx/Player/slipbump", x, y);
        }
        
        if (sprite_index == sprites.spinout)
        {
            FMODevent_oneshot("event:/Sfx/Player/slipend", x, y);
            sprite_index = sprites.beakerintro;
            image_index = 0;
        }
        
        movespeed = approach(movespeed, 0, 0.5);
    }
	
    if (animation_end() && (sprite_index == sprites.slipsyrup || sprite_index == sprites.beakerintro))
	{
        image_index = image_number - 1;
		if (movespeed == 0 && grounded && sprite_index == sprites.beakerintro)
        {
            state = scr_player_normal;
            movespeed = 0;
            sprite_index = sprites.land;
        }
	}
}
