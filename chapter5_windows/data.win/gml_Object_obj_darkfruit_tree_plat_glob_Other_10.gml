var splashmarker = instance_create_depth(x, y, depth - 2, obj_animation);

with (splashmarker) {
	sprite_index = spr_darkfruit_tree_fruit_glob_splatter;
	image_speed = 1;
	scr_darksize();
}

instance_destroy();
