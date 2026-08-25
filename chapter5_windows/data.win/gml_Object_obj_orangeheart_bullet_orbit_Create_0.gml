event_inherited();
sprite_index = spr_enemy_blue_star;
image_index = irandom(360);
rot_val = 0;
rot_speed = 0;

move = function() {
	y = scr_get_box(5) + (sin(rot_val) * 120);
	depth = obj_growtangle.depth - cos(rot_val);
	image_xscale = 1.5 + (0.5 * cos(rot_val));
	image_yscale = 1.5 + (0.5 * cos(rot_val));
};
