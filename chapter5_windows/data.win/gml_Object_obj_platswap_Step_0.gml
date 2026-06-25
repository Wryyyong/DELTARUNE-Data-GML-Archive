transition_time = max(transition_time - 1, -1);
sound_cooldown--;

if (transition_time == 0) {
	if (mode == 0) {
		var _target = prop_player;

		if (!instance_exists(_target))
			exit;

		if (!instance_exists(obj_mainchara))
			instance_create(_target.x - 17, _target.y - 38, obj_mainchara);

		with (obj_plat_game)
			paused = false;

		var _fall = 0;

		with (obj_mainchara)
			scr_depth();

		if (_fall) {
		} else {
			camera_set_view_target(view_camera[0], 1675);
		}

		with (obj_platswap_prop) {
			if (name != "") {
				var cp = instance_create(x, y, obj_caterpillarchara);

				with (cp) {
					name = other.name;

					if (name == "ralsei") {
						target = 24;
						global.cinstance[1] = id;
					} else {
						global.cinstance[0] = id;
					}

					x -= 24;
					y -= 46;
					initialize();
					image_alpha = 1;
					image_blend = c_white;
					scr_caterpillar_interpolate();
				}
			}
		}

		with (obj_platswap_prop)
			instance_destroy();
	} else {
		var _target = prop_player;

		if (!instance_exists(_target))
			_target = 1198;

		var sc = sound_cooldown;

		if (sound_cooldown <= 0)
			snd_play(snd_dtrans_flip, 1, 1.3);

		if (instance_exists(_target)) {
			instance_create(_target.x, _target.y, obj_plat_player);

			with (obj_plat_player) {
				var _ground = instance_place(x, y + 12, obj_plat_floor);

				if (instance_exists(_ground)) {
					ground = _ground.id;
					grounded = true;
					scr_plat_snap_to_ground();
					groundedprev = true;
					land_anim = -1;
				}
			}

			with (obj_platswap_prop) {
				if (id != _target.id) {
					var follower = instance_create(x, y, obj_plat_follower);

					with (follower) {
						get_preset(1 + (other.name == "ralsei"));

						if (sc > 0) {
							x -= (obj_plat_player.image_xscale * 50);
							y -= 50;
						}

						depth = other.depth;
						grounded = true;
						groundedprev = true;
						land_anim = -1;
						scr_plat_snap_to_ground();
						caterpillarmode = 0;
						init_caterpillarmode();
						image_xscale = obj_plat_player.image_xscale;
					}

					instance_destroy();
				}
			}
		}

		instance_destroy(_target);
		camera_set_view_target(view_camera[0], 221);
		obj_plat_camera.target = 910;
		camera_set_view_border(view_camera[0], 640, 480);
	}
}
