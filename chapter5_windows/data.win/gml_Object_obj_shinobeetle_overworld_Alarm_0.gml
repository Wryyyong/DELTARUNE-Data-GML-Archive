with (instance_create(x, y, obj_overworldenemy_parent)) {
	myencounter = 203;
	sprite_index = spr_shinobeetle;
	touchsprite = sprite_index;
	event_user(0);
	scr_depth();
}

instance_destroy();
