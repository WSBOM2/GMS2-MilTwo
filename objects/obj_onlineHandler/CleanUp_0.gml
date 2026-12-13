if is_struct(oldplayer)
	delete oldplayer
if buffer_exists(playerBuff)
	buffer_delete(playerBuff)
ds_map_destroy(plrs)
ds_map_destroy(plrsconnected)