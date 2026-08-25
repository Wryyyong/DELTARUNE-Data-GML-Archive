scr_enemy_object_init();
recruitcount = 1;
do_postturn = false;
image_speed = 0.16666666666666666;
idlesprite = spr_traffic_car_side_legs_small_left;
hurtsprite = spr_traffic_car_side_legs_small_left;
sparedsprite = spr_traffic_car_side_legs_small_left;
custom_draw_example = 0;
cantalk = true;
talked = 1;
talkmax = 90;

trashy_balloon = function(arg0 = x - 20, arg1 = y + 25) {
	if (i_ex(obj_balloon_queue)) {
		msgset_fromqueue();
	} else {
		global.typer = 50;
		talked = 1;
		talktimer = 0;
		rtimer = 0;
		return scr_enemyblcon(arg0, arg1, 10);
	}
};

trashy_balloon_control = function() {
	if ((button3_p() && talktimer > 15) || !instance_exists(obj_writer)) {
		with (obj_writer)
			instance_destroy();

		if (i_ex(obj_balloon_queue))
			msgset_fromqueue();
	}
};
