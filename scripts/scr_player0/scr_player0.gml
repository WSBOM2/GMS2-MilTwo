function scr_player_crashoutbounce()
{
    image_speed = 0.4;
    move = pky_right + pky_left;
    hsp = approach(hsp, movespeed, 1.7);
	buffers.afterimageBlur --
    if (buffers.afterimageBlur <= 0)
    {
        buffers.afterimageBlur = 3;
        create_blur_effect(sprite_index, image_index, x, y, xscale);
    }
	
    movespeed = 13 * move;

	if (place_meeting(x + sign(xscale), y, obj_solid) && (sprite_index == spr_player0_airgrab || sprite_index == spr_player0_airgrabstart))
	{
		plrsnds_play(sfx_player_bc_bounceland, x, y)
		plrsnds_play(sfx_player_bc_bouncefall, x, y)
	    vsp = -16;
	    sprite_index = spr_player0_wallkickspin;
	    image_index = 0;
	    hsp = -8 * xscale;
	}
	
	if sprite_index == spr_player0_airgrabstart && animation_end()
		sprite_index = spr_player0_airgrab

	if ((sprite_index != spr_player0_airgrab && sprite_index != spr_player0_airgrabstart) && pky_grab2)
    {
		vsp = -5;
        sprite_index = spr_player0_airgrabstart;
        if move != 0
            xscale = move
        hsp = 13 * xscale;
		plrsnds_play(sfx_player_bc_bouncegrab, x, y)
	}
	
    if (sprite_index == spr_player0_wallkickspin && pky_jump2)
    {
		plrsnds_play(sfx_player_bc_bouncefall, x, y)
        vsp = 20;
        sprite_index = spr_player0_goingdown;
    }
    
    if (sprite_index == spr_player0_wallkickspin && pky_down2 && vsp < 10)
	{
		FMODevent_oneshot("event:/Sfx/Player/dive", x, y)
        vsp = 15;
	}
    
    if (grounded && !place_meeting(x,y+1,obj_destructibles) && !place_meeting(x,y+1,obj_metalblock))
    {
        if (sprite_index == spr_player0_airgrab && pky_jump)
        {
			plrsnds_play(sfx_player_bc_bounceland, x, y)
            vsp = -8;
            sprite_index = spr_player0_wallkickspin;
        }
        else if (sprite_index == spr_player0_goingdown && pky_jump)
        {
			plrsnds_play(sfx_player_bc_bounceland, x, y)
            vsp = -max(16, movespeed)
			sprite_index = spr_player0_wallkickspin;
        }
        else if (!pky_run)
        {
			plrsnds_play(sfx_player_bc_bounceland2, x, y)
            state = scr_player_normal;
            sprite_index = spr_player0_land;
            image_index = 0;
            movespeed = abs(movespeed);
        }
        else
        {
			plrsnds_play(sfx_player_bc_bounceland2, x, y)
            state = scr_player_mach3;
            flash = true;
            sprite_index = spr_player0_mach3hit;
            image_index = 0;
            
            if (move != 0)
                xscale = move;
            
            if (movespeed < 13)
                movespeed = 13;
        }
    }
	doTaunt();
}