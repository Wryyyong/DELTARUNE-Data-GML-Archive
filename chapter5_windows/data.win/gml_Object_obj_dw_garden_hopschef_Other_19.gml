if (funcInit == true)
	exit;

var daddy = id;

with (hopschef) {
	amjumping = false;

	dojump = function(arg0 = -12, arg1 = 1) {
		if (!amjumping) {
			amjumping = true;
			image_index = 0;
			vspeed = arg0;
			gravity = arg1;
			var jumptime = scr_returnwait_gravity(id, y, y, arg1, arg0);
			scr_delay_var("x", x, jumptime - 1);
			scr_delay_var("y", y, jumptime - 1);
			scr_lerpvar("image_index", 0, sprite_get_number(sprite_index) - 1, jumptime);
			scr_delay_var("gravity", 0, jumptime - 1);
			scr_delay_var("vspeed", 0, jumptime - 1);
			scr_delay_var("amjumping", 0, jumptime);
		}
	};
}

funcInit = true;
