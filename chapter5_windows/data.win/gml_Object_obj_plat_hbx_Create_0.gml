show = 0;
is_player_hbx = 0;
grounded = 0;
lifetime = 3;
owner = -1;
collided = false;
impact_sfx = 372;
hitstop = 6;
depth = -100;
image_blend = c_yellow;
impact_volume = 1;
invalidated = false;
collision_list = ds_list_create();

function do_hbx_hit(arg0, arg1 = -1, arg2 = 1) {
	audio_stop_sound(impact_sfx);
	snd_play(impact_sfx, impact_volume, arg2);

	with (owner) {
		var _hitstop = arg1;

		if (_hitstop < 0) {
			_hitstop = 4;

			if (!grounded)
				_hitstop = 3;

			if (other.image_index == 2) {
				_hitstop = 7;

				if (!grounded)
					_hitstop = 8;
			}
		}

		if (_hitstop > 0) {
			if (variable_instance_exists(id, "do_hitstop"))
				do_hitstop(_hitstop);

			scr_plat_hitstop_global(_hitstop);
		}
	}

	var _frame_advantage = 4;

	if (instance_exists(arg0) && instance_exists(owner)) {
		with (arg0) {
			var hs = 0;

			if (variable_instance_exists(other.owner.id, "hitstop"))
				hs = other.owner.hitstop;

			if (variable_instance_exists(id, "do_hitstop"))
				do_hitstop(hs + _frame_advantage);
		}
	}
}

hit[0] = -4;
hits = 0;

function hit_check(arg0) {
	if (hits == 0) {
		hit[0] = arg0.id;
		hits++;
		return true;
	}

	for (var i = 0; i < hits; i++) {
		if (hit[i] == arg0.id)
			return false;
	}

	hit[hits] = arg0.id;
	hits++;
	return true;
}

function hit_check_reset() {
	for (var i = 0; i < hits; i++)
		hit[i] = -4;

	hits = 0;
}
