var controller = 745;
var dashing = obj_orangeheart.dashing;
bbox = {
	x1: bbox_left,
	x2: bbox_right,
	y1: bbox_top,
	y2: bbox_bottom
};
var collide = collision_rectangle(bbox.x1, bbox.y1, bbox.x2, bbox.y2, obj_orangeheart, false, true);

if (i_ex(collide)) {
	if (dashing) {
		if (i_ex(obj_flowery_enemy))
			scr_tensionheal(7.5 * obj_flowery_enemy.moar_tension);

		with (obj_orangeheart) {
			height_frames = scr_approach(height_frames, 18, 4);
			var _speed = ((controller.timer_goal * 16) + ((other.x + 24) - (x + 10))) / height_frames;
			controller.fakecamxspeedadditional = -_speed - controller.fakecamxspeedbase;
			snd_play(snd_explosion_firework, 1, 1.5);
			snd_play(snd_splash, 0.5);
			chargetype = 1;
			dashstate = 2;
			self.dashing = 1;
			chargecon = 5;
			dashtimer = 0;
			chargetimer = 1;
			height_val = 0;
		}

		with (instance_create_depth(x, y, depth, obj_marker)) {
			orangeheartControlled = true;
			sprite_index = spr_flowery_splash;
			image_angle = 90;
			image_speed = image_number / 8;
			scr_doom(id, 8);
		}

		repeat (5 + irandom(5)) {
			with (instance_create_depth(x + random_range(-48, 0), y + random_range(-12, 12), depth - 1, obj_particle_generic)) {
				sprite_index = spr_bellsparkle;
				image_blend = merge_color(c_aqua, c_blue, 0.5);
				direction = 45 + random_range(-20, 20);
				speed = 16 + random(12);
				gravity_direction = 270;
				gravity = 0.5 + random(0.5);
				acceleration_type = 1;
				shrink_rate = 0.05 + random(0.05);
				acceleration_rate = 0.9 - random(0.1);
				orangeheartControlled = true;
			}
		}

		for (var a = 0; a < 2; a++) {
			with (instance_create_depth(x, y, depth, obj_marker)) {
				orangeheartControlled = true;
				sprite_index = spr_rouxls_ripple;
				image_index = 0;
				image_speed = 0;
				image_blend = merge_color(c_aqua, c_blue, 0.5);
				image_xscale = 0;
				image_yscale = 0;
				image_speed = 0;
				scr_lerpvar("image_xscale", 0, 3 + (a * 3), 16);
				scr_lerpvar("image_yscale", 0, 3 + (a * 3), 16);
				scr_lerpvar("image_alpha", 1, 0, 16);
				scr_doom(id, 16);
			}
		}
	} else {
		with (obj_orangeheart)
			hurt(other.id);
	}

	instance_destroy();
}

if (x < (camerax() - 20))
	instance_destroy();
