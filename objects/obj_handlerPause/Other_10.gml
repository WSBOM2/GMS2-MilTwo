var _hudp = hud_postfix
with obj_handlerGameUI
{
	hud_scr_step = asset_get_index($"scr_hud{_hudp}_step")
	if hud_scr_step < 0 hud_scr_step = scr_hudWSB_step
	
	hud_scr_draw = asset_get_index($"scr_hud{_hudp}_draw")
	if hud_scr_draw < 0 hud_scr_draw = scr_hudWSB_draw
	
	hud_scr_clean = asset_get_index($"scr_hud{_hudp}_clean")
	if hud_scr_clean < 0 hud_scr_clean = scr_hudWSB_clean
	
	roomname_scr_step = asset_get_index($"scr_roomname{_hudp}_step")
	roomname_scr_earlystep = asset_get_index($"scr_roomname{_hudp}_earlystep")
	roomname_scr_roomstart = asset_get_index($"scr_roomname{_hudp}_roomstart")
	
	var _s = asset_get_index($"scr_hud{_hudp}_init")
	if is_callable(_s)
		_s()
	else
		scr_hudWSB_init()
	if is_callable(roomname_scr_roomstart)
		roomname_scr_roomstart()
}

pause_scr_draw = asset_get_index($"scr_pause{_hudp}")
if pause_scr_draw < 0 pause_scr_draw = scr_pauseWSB