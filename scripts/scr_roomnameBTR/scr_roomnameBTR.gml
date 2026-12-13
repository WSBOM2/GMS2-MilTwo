function scr_roomnameBTR_earlystep()
{
	roomname_showbuffer = approach(roomname_showbuffer, 0, 1)
	roomname_textY = (roomname_showbuffer > 0) ? approach(roomname_textY, 540-32, 3) : approach(roomname_textY, 540+32, 0.5)
	if roomname_textY < 540+32 && roomname_text != ""
	{
		draw_set_font(global.smallfont)
		draw_set_halign(0)
		draw_set_valign(0)
		draw_set_alpha(0.25)
		draw_set_colour(c_black)
		draw_roundrect_ext(7, (roomname_textY+32) + -9, 26+string_width(roomname_text), (roomname_textY+32) + -9 + -31, 16, 16, false)
		draw_set_alpha(1)
		draw_set_colour(c_white)
		draw_text(16, roomname_textY, roomname_text)
	}
}
function scr_roomnameBTR_roomstart()
{
	roomname_textY = 540+32
	roomname_showbuffer = 180
}