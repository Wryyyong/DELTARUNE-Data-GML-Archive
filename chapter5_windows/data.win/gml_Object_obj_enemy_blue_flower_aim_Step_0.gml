timer++;

if (timer > 8)
	image_speed = scr_approach(image_speed, 0.5, 0.01);

if (timer == 12)
	depth = og_depth;

if (timer == 25) {
	with (obj_yellow_enemy) {
		idlesprite = spr_yellow_shoot;
		image_speed = 0;
	}
}

if (spread_type == 0) {
	switch (timer) {
		case 19:
			with (scr_fire_bullet(x + 50, y + 66, obj_blue_flower_reticle, 0, 0, -4, 0, true)) {
				xgoal = obj_growtangle.x + 75;
				ygoal = obj_growtangle.y - 45;
				event_user(0);
				ds_list_add(other.flower_list, id);
			}

			break;

		case 25:
			with (scr_fire_bullet(x + 50, y + 66, obj_blue_flower_reticle, 0, 0, -4, 0, true)) {
				xgoal = obj_growtangle.x + 40;
				ygoal = obj_growtangle.y + 40;
				event_user(0);
				ds_list_add(other.flower_list, id);
			}

			break;

		case 31:
			with (scr_fire_bullet(x + 50, y + 66, obj_blue_flower_reticle, 0, 0, -4, 0, true)) {
				xgoal = obj_growtangle.x - 40;
				ygoal = obj_growtangle.y - 40;
				event_user(0);
				ds_list_add(other.flower_list, id);
			}

			break;

		case 37:
			with (scr_fire_bullet(x + 50, y + 66, obj_blue_flower_reticle, 0, 0, -4, 0, true)) {
				xgoal = obj_growtangle.x - 75;
				ygoal = obj_growtangle.y + 45;
				event_user(0);
				ds_list_add(other.flower_list, id);
			}

			break;

		case 60:
			event_user(0);
			break;
	}
}

if (spread_type == 1) {
	switch (timer) {
		case 20:
			with (scr_fire_bullet(x + 50, y + 66, obj_blue_flower_reticle, 0, 0, -4, 0, true)) {
				xgoal = obj_growtangle.x + 90;
				ygoal = obj_growtangle.y - 55;
				image_xscale = 1.5;
				image_yscale = 1.5;
				event_user(0);
				ds_list_add(other.flower_list, id);
			}

			break;

		case 23:
			with (scr_fire_bullet(x + 50, y + 66, obj_blue_flower_reticle, 0, 0, -4, 0, true)) {
				xgoal = obj_growtangle.x;
				ygoal = obj_growtangle.y - 70;
				image_xscale = 1.5;
				image_yscale = 1.5;
				event_user(0);
				ds_list_add(other.flower_list, id);
			}

			break;

		case 26:
			with (scr_fire_bullet(x + 50, y + 66, obj_blue_flower_reticle, 0, 0, -4, 0, true)) {
				xgoal = obj_growtangle.x - 90;
				ygoal = obj_growtangle.y - 55;
				image_xscale = 1.5;
				image_yscale = 1.5;
				event_user(0);
				ds_list_add(other.flower_list, id);
			}

			break;

		case 29:
			with (scr_fire_bullet(x + 50, y + 66, obj_blue_flower_reticle, 0, 0, -4, 0, true)) {
				xgoal = obj_growtangle.x - 90;
				ygoal = obj_growtangle.y + 55;
				image_xscale = 1.5;
				image_yscale = 1.5;
				event_user(0);
				ds_list_add(other.flower_list, id);
			}

			break;

		case 32:
			with (scr_fire_bullet(x + 50, y + 66, obj_blue_flower_reticle, 0, 0, -4, 0, true)) {
				xgoal = obj_growtangle.x;
				ygoal = obj_growtangle.y + 70;
				image_xscale = 1.5;
				image_yscale = 1.5;
				event_user(0);
				ds_list_add(other.flower_list, id);
			}

			break;

		case 35:
			with (scr_fire_bullet(x + 50, y + 66, obj_blue_flower_reticle, 0, 0, -4, 0, true)) {
				xgoal = obj_growtangle.x + 90;
				ygoal = obj_growtangle.y + 55;
				image_xscale = 1.5;
				image_yscale = 1.5;
				event_user(0);
				ds_list_add(other.flower_list, id);
			}

			break;

		case 60:
			event_user(0);
			break;
	}
}

if (spread_type == 2) {
	switch (timer) {
		case 26:
			with (scr_fire_bullet(x + 50, y + 66, obj_blue_flower_reticle, 0, 0, -4, 0, true)) {
				xgoal = obj_growtangle.x + 90;
				ygoal = obj_growtangle.y - 60;
				image_xscale = 1.5;
				image_yscale = 1.5;
				event_user(0);
				ds_list_add(other.flower_list, id);
			}

			break;

		case 28:
			with (scr_fire_bullet(x + 50, y + 66, obj_blue_flower_reticle, 0, 0, -4, 0, true)) {
				xgoal = obj_growtangle.x + 30;
				ygoal = obj_growtangle.y - 60;
				image_xscale = 1.5;
				image_yscale = 1.5;
				event_user(0);
				ds_list_add(other.flower_list, id);
			}

			break;

		case 30:
			with (scr_fire_bullet(x + 50, y + 66, obj_blue_flower_reticle, 0, 0, -4, 0, true)) {
				xgoal = obj_growtangle.x - 30;
				ygoal = obj_growtangle.y - 60;
				image_xscale = 1.5;
				image_yscale = 1.5;
				event_user(0);
				ds_list_add(other.flower_list, id);
			}

			break;

		case 32:
			with (scr_fire_bullet(x + 50, y + 66, obj_blue_flower_reticle, 0, 0, -4, 0, true)) {
				xgoal = obj_growtangle.x - 90;
				ygoal = obj_growtangle.y - 60;
				image_xscale = 1.5;
				image_yscale = 1.5;
				event_user(0);
				ds_list_add(other.flower_list, id);
			}

			break;

		case 48:
			event_user(0);
			break;

		case 72:
			scr_lerpvar("x", x, scr_get_box(0) + 16, 16);
			break;

		case 76:
			with (scr_fire_bullet(x + 50, y + 66, obj_blue_flower_reticle, 0, 0, -4, 0, true)) {
				xgoal = obj_growtangle.x - 90;
				ygoal = obj_growtangle.y + 60;
				image_xscale = 1.5;
				image_yscale = 1.5;
				event_user(0);
				ds_list_add(other.flower_list, id);
			}

			break;

		case 78:
			with (scr_fire_bullet(x + 50, y + 66, obj_blue_flower_reticle, 0, 0, -4, 0, true)) {
				xgoal = obj_growtangle.x - 30;
				ygoal = obj_growtangle.y + 60;
				image_xscale = 1.5;
				image_yscale = 1.5;
				event_user(0);
				ds_list_add(other.flower_list, id);
			}

			break;

		case 80:
			with (scr_fire_bullet(x + 50, y + 66, obj_blue_flower_reticle, 0, 0, -4, 0, true)) {
				xgoal = obj_growtangle.x + 30;
				ygoal = obj_growtangle.y + 60;
				image_xscale = 1.5;
				image_yscale = 1.5;
				event_user(0);
				ds_list_add(other.flower_list, id);
			}

			break;

		case 82:
			with (scr_fire_bullet(x + 50, y + 66, obj_blue_flower_reticle, 0, 0, -4, 0, true)) {
				xgoal = obj_growtangle.x + 90;
				ygoal = obj_growtangle.y + 60;
				image_xscale = 1.5;
				image_yscale = 1.5;
				event_user(0);
				ds_list_add(other.flower_list, id);
			}

			break;

		case 98:
			event_user(0);
			break;

		case 122:
			scr_lerpvar("x", x, scr_get_box(2) - 16 - 98, 16);
			break;

		case 126:
			with (scr_fire_bullet(x + 50, y + 66, obj_blue_flower_reticle, 0, 0, -4, 0, true)) {
				xgoal = obj_growtangle.x + 90;
				ygoal = obj_growtangle.y - 60;
				image_xscale = 1.5;
				image_yscale = 1.5;
				event_user(0);
				ds_list_add(other.flower_list, id);
			}

			break;

		case 128:
			with (scr_fire_bullet(x + 50, y + 66, obj_blue_flower_reticle, 0, 0, -4, 0, true)) {
				xgoal = obj_growtangle.x + 30;
				ygoal = obj_growtangle.y - 60;
				image_xscale = 1.5;
				image_yscale = 1.5;
				event_user(0);
				ds_list_add(other.flower_list, id);
			}

			break;

		case 130:
			with (scr_fire_bullet(x + 50, y + 66, obj_blue_flower_reticle, 0, 0, -4, 0, true)) {
				xgoal = obj_growtangle.x - 30;
				ygoal = obj_growtangle.y - 60;
				image_xscale = 1.5;
				image_yscale = 1.5;
				event_user(0);
				ds_list_add(other.flower_list, id);
			}

			break;

		case 132:
			with (scr_fire_bullet(x + 50, y + 66, obj_blue_flower_reticle, 0, 0, -4, 0, true)) {
				xgoal = obj_growtangle.x - 90;
				ygoal = obj_growtangle.y - 60;
				image_xscale = 1.5;
				image_yscale = 1.5;
				event_user(0);
				ds_list_add(other.flower_list, id);
			}

			break;

		case 148:
			event_user(0);
			break;
	}
}

var me_x = x + 50;
var me_y = y + 66;

if (spread_type == 3) {
	switch (timer) {
		case 27:
		case 31:
		case 35:
			with (scr_fire_bullet(x + 50, y + 66, obj_blue_flower_reticle, 0, 0, -4, 0, true)) {
				xgoal = me_x;
				ygoal = (me_y - 60) + irandom_range(-8, 8);
				image_xscale = 1.5;
				image_yscale = 1.5;
				event_user(0);
				ds_list_add(other.flower_list, id);
			}

			break;

		case 48:
			event_user(0);
			break;

		case 72:
			scr_lerpvar("x", x, scr_get_box(0) + 16, 16);
			break;

		case 77:
		case 81:
		case 85:
			with (scr_fire_bullet(x + 50, y + 66, obj_blue_flower_reticle, 0, 0, -4, 0, true)) {
				xgoal = me_x;
				ygoal = me_y + 60 + irandom_range(-8, 8);
				image_xscale = 1.5;
				image_yscale = 1.5;
				event_user(0);
				ds_list_add(other.flower_list, id);
			}

			break;

		case 98:
			event_user(0);
			break;

		case 122:
			scr_lerpvar("x", x, scr_get_box(2) - 16 - 100, 16);
			break;

		case 127:
		case 131:
		case 135:
			with (scr_fire_bullet(x + 50, y + 66, obj_blue_flower_reticle, 0, 0, -4, 0, true)) {
				xgoal = me_x;
				ygoal = (me_y - 60) + irandom_range(-8, 8);
				image_xscale = 1.5;
				image_yscale = 1.5;
				event_user(0);
				ds_list_add(other.flower_list, id);
			}

			break;

		case 148:
			event_user(0);
			break;
	}
}

if (global.turntimer <= 20 && !ending) {
	ending = true;

	with (obj_yellow_enemy) {
		idlesprite = spr_yellow_idle;
		image_speed = 0.16666666666666666;
	}

	image = instance_create(obj_blue_enemy.x, obj_blue_enemy.y - 160, obj_marker);

	with (image) {
		sprite_index = obj_blue_enemy.sprite_index;
		image_index = obj_blue_enemy.image_index;
		image_speed = obj_blue_enemy.image_speed;
		scr_darksize();
		scr_lerpvar("y", y, obj_blue_enemy.y, 18, 2, "in");
		depth = obj_blue_enemy.depth;
	}
}
