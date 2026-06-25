var yscale = scr_platswap_yscale();
force_yplat = true;
y_plat = y_ow;
y = y_plat;
siner++;

if (!visible)
	exit;

if (place_meeting(x, y, obj_plat_player))
	event_user(1);
