if (other.state != scr_player_surfing)
{
    other.state = scr_player_surfing;
    other.sprite_index = spr_player_surfing;
    scr_transfotip(string_dict("tip_transfo_surf"));
    other.movespeedSurfing = other.vsp;
}
