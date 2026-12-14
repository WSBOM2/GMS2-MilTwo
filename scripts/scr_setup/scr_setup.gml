global.setupversion = 1

function scr_setup_clean()
{
	var _fn = file_find_first(game_save_id + "*.txt", fa_none)
	while _fn != ""
	{
		if string_starts_with(_fn, "setupdone") && _fn != $"setupdone_v{global.setupversion}.txt"
			file_delete(game_save_id + _fn)
		_fn = file_find_next()
	}
	file_find_close()
}
function scr_setup_delete()
{
	var _fn = file_find_first(game_save_id + "*.txt", fa_none)
	while _fn != ""
	{
		if string_starts_with(_fn, "setupdone")
			file_delete(game_save_id + _fn)
		_fn = file_find_next()
	}
	file_find_close()
}