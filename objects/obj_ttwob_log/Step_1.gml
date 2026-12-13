with obj_player
{
	if place_meeting(x,y+1,other) && grounded && !other.actived
	{
		other.alarm[0] = 30;
		other.alarm[1] = 180;
		other.actived = true
	}
}
if falling
{
	vsp += 0.5
	var _r = max(0,16-vsp*2)
	x = xstart + irandom_range(-_r, _r)
	y += vsp
	yy = y
}
else if actived
{
	x = xstart + irandom_range(-16,16)
	y = ystart
	yy = y
}
else if rise
{
	y = -10000
	x = xstart
	if yy == ystart
	{
		rise = false
		yy = ystart + round(vsp)
		vsp = 0
	}
	else
	{
		vsp += 1
		yy = approach(yy, ystart, vsp)
	}
}
else
{
	x = xstart
	y = ystart
	if yy != ystart
	{
		if abs(yy - ystart) < 1
			yy = ystart
		else
		{
			yy = lerp(yy, ystart, 0.1)
			yy = approach(yy, ystart, 0.1)
		}
	}
}

if actived && !falling
{
	if sfx < 0
		sfx = scr_soundeffect(sfx_ttwob_logactivated,,true)
}
else if sfx >= 0
{
	audio_stop_sound(sfx)
	sfx = -4
}