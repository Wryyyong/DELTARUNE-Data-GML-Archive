image_speed = 0;
block = instance_create(x, y, obj_plat_floor);
block.image_xscale = 0.5 * image_xscale;
block.visible = 0;
y += 4;
alarm[1] = 1;

flip = function() {
	scr_lerpvar("image_index", 0, 4, 10);

	with (block)
		instance_destroy();
};
