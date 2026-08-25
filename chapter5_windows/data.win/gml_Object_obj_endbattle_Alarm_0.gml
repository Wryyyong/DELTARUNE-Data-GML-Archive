with (obj_mainchara) {
	if (global.specialbattle != 3)
		cutscene = 0;

	visible = !i_ex(obj_climb_kris);

	if (array_get(scr_platswap_yscale(), 0) == 1) {
		instance_create(x, y, obj_plat_player);
		instance_destroy();
		instance_create(camerax() + 320, cameray() + 240, obj_plat_camera);
		obj_plat_camera.target = 910;

		with (obj_plat_player) {
			act_enabled = false;
			scr_delay_var("act_enabled", true, 2);

			with (instance_place(x, y + 60, obj_plat_twirlflower))
				other.checkpoint_y = ystart - 64;
		}
	}
}

with (obj_caterpillarchara) {
	visible = 1;

	if (encounter_return_offset != undefined) {
		var follower = instance_create(x, y, obj_plat_follower);

		with (follower) {
			get_preset(1 + (other.name == "ralsei"));
			grounded = true;
			groundedprev = true;
			land_anim = -1;
			scr_plat_snap_to_ground();
			caterpillarmode = 0;
			scr_script_delayed(init_caterpillarmode, 1);
		}

		instance_destroy(self);
	}
}

with (obj_climb_kris) {
	visible = 1;
	freeze = false;
}

with (obj_plat_game)
	paused = false;

if (global.specialbattle == 0 || global.specialbattle == 3) {
	for (i = 0; i < (count + 1); i += 1) {
		with (c[i])
			instance_destroy();
	}
}

if (global.specialbattle == 0 || global.specialbattle == 2)
	global.interact = 0;

if (global.flag[9] == 1) {
	snd_free(global.batmusic[0]);
	snd_volume(global.currentsong[1], 0, 0);
	snd_resume(global.currentsong[1]);
	snd_volume(global.currentsong[1], 1, 20);
}

instance_destroy();
