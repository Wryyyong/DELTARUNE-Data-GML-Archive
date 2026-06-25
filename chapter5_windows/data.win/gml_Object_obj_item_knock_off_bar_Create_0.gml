if (appearance_style == 1) {
	ystart += 12;
	y = ystart;
}

shadow = instance_create(x + 60, y + 108, obj_marker);

with (shadow) {
	sprite_index = spr_pxwhite;
	image_xscale = 240;
	image_yscale = 8;
	image_blend = c_black;
	image_alpha = 0.5;
	depth = 999999;
}

scr_depth(self, 26);
trigger = instance_create(x + (image_xscale * 50), y, obj_trigger);

with (trigger) {
	extflag = "knock_off";
	image_xscale = 14;
	image_yscale = 0.05;
}

set_sprite = true;
trigger_y_pos_bottom = 90;
trigger_y_pos_top = 116;
can_knock_off = false;

on_knock_away = function(arg0) {
};
