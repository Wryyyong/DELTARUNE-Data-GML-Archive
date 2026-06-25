if (i_ex(obj_climb_kris)) {
	with (obj_climb_door) {
		if (doorEntrance == 5)
			cameray_set(max(cameray(), y + 40));
	}
}

with (green_excl)
	visible = other.npc_green.x == (other.npc_green.xstart - 160);

sort_layers();

if (is_new_mode) {
	if (left_bush_state == 1 && right_bush_state == 0) {
		left_bush.image_index = 1;
		center_bush.image_index = 2;
	}

	if (left_bush_state == 0 && right_bush_state == 1) {
		right_bush.image_index = 1;
		center_bush.image_index = 1;
	}

	if (left_bush_state == 1 && right_bush_state == 1) {
		left_bush.image_index = 1;
		right_bush.image_index = 1;
		center_bush.image_alpha = 0;
	}

	left_bush.visible = !do_surface_draw;
	right_bush.visible = !do_surface_draw;
	center_bush.visible = !do_surface_draw;

	if (left_bush.image_index > 0) {
		if (scr_trigcheck("bush_lowdepth") && obj_wateringcan_pedestal_huge.con > 0)
			left_bush.depth = 89559;
		else
			left_bush.depth = 900001;
	}

	if (right_bush.image_index > 0) {
		if (scr_trigcheck("bush_lowdepth") && obj_wateringcan_pedestal_huge.con > 0)
			right_bush.depth = 89559;
		else
			right_bush.depth = 900001;
	}
}

c_bush_hands.image_index = center_bush.image_index;
c_bush_hands.image_alpha = center_bush.image_alpha;
c_bush_hands.visible = center_bush.visible;
c_bush_legs_l.visible = center_bush.visible;
c_bush_legs_l.image_alpha = center_bush.image_alpha;
c_bush_legs_r.visible = center_bush.visible;
c_bush_legs_r.image_alpha = center_bush.image_alpha;
bigbush_left.visible = center_bush.visible;
bigbush_left.image_alpha = left_bush_state == 1;
bigbush_right.visible = center_bush.visible;
bigbush_right.image_alpha = right_bush_state == 1;

if (left_bush_state == 1 || holding_watering_can) {
	bushinteract_l.x = -1000;
} else {
	bushinteract_l.x = left_bush.x - 80;
	bushinteract_l.y = left_bush.y + 60;
}

if (right_bush_state == 1 || holding_watering_can) {
	bushinteract_r.x = -1000;
} else {
	bushinteract_r.x = right_bush.x - 70;
	bushinteract_r.y = right_bush.y + 60;
}

if (center_bush.image_alpha == 0 || holding_watering_can) {
	bushinteract_c.x = -1000;
} else {
	bushinteract_c.x = center_bush.x - 60;
	bushinteract_c.y = center_bush.y + 60;
}

with (sproutinteract) {
	if (manager.sproutmarker.sprite_index == spr_fcastle_foyer_beanstalk_loop || other.holding_watering_can) {
		x = -100;
	} else {
		x = manager.sproutmarker.x - 20;
		y = manager.sproutmarker.y - 40;
	}
}

with (obj_draw_at_depth) {
	if (boss) {
		var holding_can = false;

		with (obj_wateringcan_pedestal_huge)
			holding_can = con != 0 && !watering_can_gone;

		if (scr_trigcheck("bush_lowdepth") && holding_can)
			depth = 89561;
		else
			depth = startdepth - 1;
	}
}

if (con == 3) {
	timer++;
	var timerlimit = 200;
	var lerpvar = scr_ease_inout(timer / (timerlimit + 50), 2);
	cameray_set(floor(lerp(0, room_height - 680, lerpvar)));

	if (timer == timerlimit)
		c_waitcustom_end();

	if (timer == (timerlimit + 50))
		con = 4;
}

with (obj_mainchara) {
	if (depth == 87560)
		depth -= 4;
}
