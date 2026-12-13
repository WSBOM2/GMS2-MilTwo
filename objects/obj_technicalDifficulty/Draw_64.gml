if showTechnical
{
	if technicalBackground >= 0
		draw_sprite(technicalBackground, 0, 0, 0)
	else
		draw_rectangle_colour(0,0,960,540,#7d8bbf,#7d8bbf,#7d8bbf,#7d8bbf,false)
    draw_sprite(technicalSprite, technicalIndex, 0, 0)
}
if showStatic
    draw_sprite(spr_tvstatic, staticIndex, 0, 0)