layer_set_visible("DEBUG_ASSETS", 0);
layer_set_visible("NPCs", 0);
con = 0;
timer = 0;
init = 0;
PROGRESS_FLAG = 1845;
_WARN_BIT = 0;

if (scr_flag_get_ext(PROGRESS_FLAG, _WARN_BIT) == 1)
	con = 1;
