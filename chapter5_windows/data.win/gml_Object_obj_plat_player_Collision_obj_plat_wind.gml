if (paused || custom_paused)
	exit;

if (other.boost)
	wind_jumpheight = true;

if (other.controllable) {
	if (instance_exists(obj_dw_fcastle_top_descent)) {
		var holding = 0;
		var minspeed = -12;
		var maxspeed = obj_dw_fcastle_top_descent.maxspeed;
		vspeed = clamp(vspeed - 0.3 - 0.3 - (holding * 0.35), minspeed, maxspeed);
	} else {
		var holding = (button2_h() == 1 || up_h()) - down_h();
		var minspeed = lengthdir_y(other.winddirection, other.strength) * 3;
		var maxspeed = minspeed * 0.8;
		vspeed = clamp(vspeed - 0.3 - 0.35 - (holding * 0.35), minspeed, maxspeed);
	}
}
