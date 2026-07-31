if (scr_debug()) {
	if (keyboard_check_pressed(vk_control))
		trashy_beam_go();
}

if (active) {
	with (obj_bullet_trash_small) {
		if (place_meeting(x, y, other.id)) {
			snd_play(snd_explosion_firework, 0.45, 1);

			with (instance_create_depth(x, y, depth, obj_marker)) {
				var _size = 2;
				image_xscale = _size;
				image_yscale = _size;
				sprite_index = spr_cakesmoke;
				direction = 90 + random_range(-10, 10);
				speed = 1;
				scr_lerpvar("image_alpha", 1, 0, 12);
				scr_doom(id, 12);
			}

			var _rng = random(360);

			for (var a = 0; a < 5; a++) {
				with (instance_create(x, y, obj_regularbullet)) {
					scr_bullet_inherit_from(id, 962);
					speed = 1;
					direction = (a * 72) + _rng;
					image_angle = direction;
					sprite_index = spr_ponman_eyebullet;
					image_speed = 0.5;
					gravity_direction = direction;
					gravity = 0.225;
					image_yscale = 1;
					image_xscale = 1.75;
				}
			}

			instance_destroy();
		}
	}
}
