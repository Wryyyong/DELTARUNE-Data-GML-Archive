last_hit_x = x;
last_hit_y = y;

do_hit_event = function() {
	last_hit_x = mean(x + 20, obj_orangeheart.x + 10);
	last_hit_y = mean(y + sprite_get_height(sprite_index), obj_orangeheart.y + 10);

	with (instance_create(last_hit_x, last_hit_y, obj_marker)) {
		sprite_index = spr_thrash_slash;
		image_speed = 0;
		image_angle = choose(5 + random(25), -5 - random(25));
		image_alpha = 0.8;
		image_xscale = 0.65;
		image_yscale = 6;

		if (abs(obj_debug_orangeheartcontroller.fakecamxspeedadditional) > 13) {
			image_yscale *= 2;
			image_xscale *= 2;
		}

		scr_lerpvar("image_yscale", image_yscale, 0, 2);
		scr_doom(id, 2);
	}

	with (instance_create(last_hit_x, last_hit_y, obj_marker)) {
		sprite_index = spr_explosive_shockwave;
		image_speed = 0;
		image_angle = 0;
		image_alpha = 0.8;
		image_xscale = 2;
		image_yscale = 2;
		scr_lerpvar("image_xscale", 2, 0, 2);
		scr_lerpvar("image_yscale", 2, 0, 2);
		scr_doom(id, 2);
	}

	with (scr_afterimage()) {
		visible = false;

		if (abs(obj_debug_orangeheartcontroller.fakecamxspeedadditional) > 13)
			scr_shakescreen(10);
		else
			scr_shakescreen();

		depth = other.depth - 1;
		sprite_index = spr_explosive_shockwave;
		image_index = 2;
		image_xscale = 2.5;
		image_yscale = 0.75;
		image_speed = 0;
		image_angle = choose(90, 270);
		x = mean(x + 20, obj_orangeheart.x + 10);
		y = mean(y + 70, obj_orangeheart.y + 10);
		image_alpha = 0.85;
		fadeSpeed = 0;
		orangeheartControlled = true;
		daddy = other.id;
		scr_script_delayed(scr_lerpvar, 6, "image_alpha", 0.85, 0, 6);
		scr_script_delayed(scr_lerpvar, 6, "image_index", 2, 5, 6);
		scr_script_delayed(scr_lerpvar, 6, "image_xscale", 2.5, 6, 6);
		scr_script_delayed(scr_lerpvar, 6, "image_yscale", 0.75, 1.5, 6);
		scr_var_delayed("visible", true, 6);
	}

	with (scr_afterimage()) {
		visible = false;
		scr_shakescreen();
		depth = other.depth - 1;
		sprite_index = spr_explosive_shockwave;
		image_index = 2;
		image_xscale = 2.5;
		image_yscale = 0.75;
		image_speed = 0;
		image_angle = choose(90, 270);
		x = mean(x + 20, obj_orangeheart.x + 10);
		y = mean(y + 70, obj_orangeheart.y + 10);
		image_alpha = 0.85;
		fadeSpeed = 0;
		orangeheartControlled = true;
		daddy = other.id;
		scr_script_delayed(scr_lerpvar, 6, "image_alpha", 0.85, 0, 12);
		scr_script_delayed(scr_lerpvar, 6, "image_index", 2, 5, 12);
		scr_script_delayed(scr_lerpvar, 6, "image_xscale", 2.5, 6, 12);
		scr_script_delayed(scr_lerpvar, 6, "image_yscale", 0.75, 1.5, 12);
		scr_var_delayed("hspeed", 12, 6);
		scr_var_delayed("visible", true, 6);
	}

	scr_script_delayed(function() {
		for (var a = 0; a < 6; a++) {
			with (instance_create(last_hit_x, last_hit_y, obj_marker)) {
				sprite_index = spr_whitepixel;

				if (irandom(2)) {
					image_yscale = 2;
					image_xscale = 2;
				} else {
					image_yscale = 4;
					image_xscale = 4;
				}

				direction = irandom(360);
				speed = 12 + random(12);
				hspeed *= 0.35;
				image_angle = direction;
				image_alpha = 0.85;
				x += (hspeed * 2);
				y += (vspeed * 2);
				hspeed += 6;
				my_time = 8 + irandom(16);

				if (image_xscale > 2)
					scr_lerpvar("image_xscale", image_xscale, 2, my_time - 2);

				scr_lerpvar("speed", speed, random(2), my_time - irandom(2), 2, "out");
				scr_lerpvar("image_alpha", 0.85, 0, my_time);
				orangeheartControlled = true;
				scr_doom(id, my_time);
			}
		}
	}, 6);
};

do_hitstop = function(arg0 = 2) {
	obj_debug_orangeheartcontroller.hitstop = arg0;
	obj_orangeheart.hitstop = arg0;
};

if (i_ex(obj_flowery_enemy)) {
	target = obj_flowery_enemy.target;
	damage = obj_flowery_enemy.damage;
}
