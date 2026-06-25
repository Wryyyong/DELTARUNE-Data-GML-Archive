scr_setnpclogic(npc_floradinn_bush_left, {
	animspeed: 0.2
}, function(arg0) {
	if (instance_exists(npc_floradinn_enemy)) {
		global.interact = 0;
		return -3;
	}

	if (npc_floradinn_bush_left.watered) {
		scr_speaker("no_name");
		msgsetloc(0, "* Way to rain on my parade..^1. I love it./%", "obj_dw_garden_floradinnencounter_slash_Other_10_gml_22_0");
	} else if (arg0) {
		scr_speaker("no_name");
		msgsetloc(0, "* ..^1. but^1, after my break^1, I'm going to look at Flowery./%", "obj_dw_garden_floradinnencounter_slash_Other_10_gml_25_0");
	} else {
		with (npc_floradinn_bush_left.marker) {
			with (instance_create(x, y, obj_animation)) {
				scr_spritematch(other);
				image_speed = 0.25;
				depth = other.depth - 1;
			}

			visible = 1;
		}

		scr_script_delayed(function() {
			snd_play(snd_wing);

			with (npc_floradinn_bush_left) {
				sprite_index = spr_enemy_floradin;
				marker.sprite_index = spr_enemy_floradin;
				markerstick = false;
				marker.x += 18;
				marker.y += 12;
			}

			with (obj_dw_garden_floradinnencounter) {
				var _leaf_spawner = instance_create(npc_floradinn_bush_left.x + 48, npc_floradinn_bush_left.y, obj_leaf_confetti);
				var _bush = npc_floradinn_bush_left.marker;

				with (_leaf_spawner)
					scr_spritematch(_bush);

				_leaf_spawner.y += 10;
				_leaf_spawner.direction = 270;
				_leaf_spawner.spread = 170;
				_leaf_spawner.count = 9;
				_leaf_spawner.visible = false;
				_leaf_spawner.strength = 0.6;
				_leaf_spawner.depth = _bush.depth + 10;
				waiting_exit = true;
			}

			scr_speaker("no_name");
			msgsetloc(0, "* What^1? I'm on break./%", "obj_dw_garden_floradinnencounter_slash_Other_10_gml_60_0");
			d_make();
		}, 10);
		return -2;
	}
});
scr_setnpclogic(npc_floradinn_bush_right, {
	animspeed: 0.2
}, function(arg0) {
	if (instance_exists(npc_floradinn_enemy)) {
		global.interact = 0;
		return -3;
	}

	if (npc_floradinn_bush_right.watered) {
		scr_speaker("no_name");
		msgsetloc(0, "* Waoh^1, it's raining^1, raining^1, raining in this one spot!/", "obj_dw_garden_floradinnencounter_slash_Other_10_gml_74_0");
		msgnextloc("* Total opposite of backtracking to talk to somebody while holding an umbrella!/%", "obj_dw_garden_floradinnencounter_slash_Other_10_gml_75_0");
	} else if (arg0) {
		scr_speaker("no_name");
		msgsetloc(0, "* Handsome^1, perfect^1, and normal^1. Could a man want anything else?/%", "obj_dw_garden_floradinnencounter_slash_Other_10_gml_78_0");
	} else {
		with (npc_floradinn_bush_right.marker) {
			with (instance_create(x, y, obj_animation)) {
				scr_spritematch(other);
				image_speed = 0.25;
				depth = other.depth - 1;
			}

			visible = 1;
		}

		scr_script_delayed(function() {
			snd_play(snd_wing);

			with (npc_floradinn_bush_right) {
				sprite_index = spr_enemy_floradin;
				marker.sprite_index = spr_enemy_floradin;
				markerstick = false;
				marker.x += 18;
				marker.y += 12;
			}

			with (obj_dw_garden_floradinnencounter) {
				var _leaf_spawner = instance_create(npc_floradinn_bush_right.x + 48, npc_floradinn_bush_right.y, obj_leaf_confetti);
				var _bush = npc_floradinn_bush_right.marker;

				with (_leaf_spawner)
					scr_spritematch(_bush);

				_leaf_spawner.y += 10;
				_leaf_spawner.direction = 270;
				_leaf_spawner.spread = 170;
				_leaf_spawner.count = 9;
				_leaf_spawner.visible = false;
				_leaf_spawner.strength = 0.6;
				_leaf_spawner.depth = _bush.depth + 10;
				waiting_exit = true;
			}

			scr_speaker("no_name");
			msgsetloc(0, "* Thanks^1. I was trapped in that bush after Flowery defeated me./", "obj_dw_garden_floradinnencounter_slash_Other_10_gml_113_0");
			msgnextloc("* He leapt right into your dad's arms to protect him^1. My hero.../%", "obj_dw_garden_floradinnencounter_slash_Other_10_gml_114_0");
			d_make();
		}, 10);
		return -2;
	}
});
