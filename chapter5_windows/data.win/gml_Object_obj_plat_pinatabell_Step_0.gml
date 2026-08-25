if (!visible_in_ow_mode)
	visible = instance_exists(obj_plat_player);

if (!variable_instance_exists(id, "y_plat"))
	exit;

var xprev = x;
var yprev = y;
event_inherited();

if (instance_exists(obj_plat_windcontroller_new)) {
	rope_active = true;

	if ((floor(current_time / 100) % 2) == 1 && is_simulating) {
		var wc = 1421;
		add_force(lengthdir_x(0.15, wc.winddirection), lengthdir_y(0.15, wc.winddirection));
		rope_active = true;
	}
}

if (!broken && array_get(scr_platswap_yscale(), 0) > 0.9 && point_distance(xprev, yprev, x, y) > 6)
	scr_afterimage().image_alpha = 0.2;

image_angle = 90 + point_direction(nodes[(nodecount * 4) - 8], nodes[(nodecount * 4) - 7], nodes[(nodecount * 4) - 4], nodes[(nodecount * 4) - 3]);
su_act.active = !broken;
