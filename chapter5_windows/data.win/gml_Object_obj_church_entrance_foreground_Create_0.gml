var _foreground = scr_marker(0, 0, bg_church_entrance_planks);

if (scr_flag_get(1324) == 1)
	_foreground.sprite_index = spr_festival_scarychurch_top;

with (_foreground)
	depth = 6000;
