if place_meeting(x, y, obj_player)
{
    if (escape && global.escapeActive) || (hit && onetime)
    {
        with instance_create(x, y, obj_baddiedead)
        {
            image_speed = 0;
            sprite_index = other.sprite_index;
        }
		ds_list_add(global.saveroom, id)
		instance_destroy()
        exit
    }
    if sprite_index == spr_presentbox_idle
    {
        hit = true
        sprite_index = spr_presentbox_activate
        image_index = 0
        with obj_player
        {
            x = other.x
            y = other.y
            state = sign(other.image_yscale) < 0 ? scr_player_groundpound : scr_player_superjump
            sprite_index = sprites.spinout
            image_index = 0
			verticalMovespeed = sign(other.image_yscale) * -14
            vsp = verticalMovespeed
            movespeed = 0
            hsp = 0
			if sign(other.image_yscale) > 0
				plrsnds_play(sfx.sjump_release, x, y)
        }
    }
}

if (animation_end() && sprite_index == spr_presentbox_activate)
    sprite_index = spr_presentbox_idle;
