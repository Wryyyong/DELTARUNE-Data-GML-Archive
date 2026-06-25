function scr_messagebubble(arg0, arg1, arg2, arg3, arg4 = -1, arg5 = false) {
	var me = id;
	var talklength = 40;
	var _tail_x = arg3.x + 56;
	var _tail_y = arg3.y + 56;
	var tail_direction = 180 + point_direction(_tail_x, _tail_y, arg1, arg2);
	var txloc = _tail_x + lengthdir_x(-talklength, tail_direction);
	var tyloc = _tail_y + lengthdir_y(-talklength, tail_direction);
	var bubble = instance_create(arg1, arg2, obj_talkbubble);

	with (bubble) {
		tail_target = arg3;
		bubbletype = 0;
		tx = txloc;
		ty = tyloc;
		text = arg0;
		lifetime = arg4;
		dropColor = 2181609;
		follow = true;
		taillength = 60;
		clear = arg5;
	}

	return bubble;
}
