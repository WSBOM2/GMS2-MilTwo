with obj_player
{
	hsp = 0
	vsp = 0
	state = -4
}

if isSelect
{
	select = 0
	
	var _m = mky_down2 - mky_up2
	if _m != 0
		mainSelect = clamp(mainSelect+_m, 0, array_length(mainText)-1)
	mainSelectLrp = approach(lerp(mainSelectLrp, mainSelect, 0.175), mainSelect, 0.005)
	if mky_jump2
		isSelect = false
}
else
{
	var _opt = options[mainSelect]
	
	var _m = mky_down2 - mky_up2
	if _m != 0
		select = clamp(select+_m, 0, array_length(_opt)-1)
	if mky_jump2
		variable_global_set(_opt[select][1], !variable_global_get(_opt[select][1]))
	
		
	if mky_slap2
		isSelect = true
}

isSelectLrp = approach(lerp(isSelectLrp, isSelect, 0.25), isSelect, 0.005)
bgpos += 1-(isSelectLrp*0.5)
if bgpos >= 400
	bgpos = (bgpos+400) mod 400