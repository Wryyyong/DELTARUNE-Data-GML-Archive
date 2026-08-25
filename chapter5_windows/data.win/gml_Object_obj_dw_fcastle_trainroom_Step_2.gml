with (obj_plat_npc) {
	if (waiting_initialization) {
		with (other) {
			if (con < 3)
				con = 1;
		}

		set_sprite(4776);

		if (waiting_initialization == 1) {
			image_xscale = 1;
			image_yscale = 1;
			vspeed = -8;
			scr_lerpvar("image_xscale", 1, 2, 35, -2, "out");
			scr_lerpvar("image_yscale", 1, 2, 35, -2, "out");
		} else {
			y += 119;
		}

		engaged = false;
		plat = instance_create(x, y, obj_plat_movingplat);
		plat.image_xscale = 4;
		plat.movetype = -1;
		plat.visible = false;
		markersu = instance_create(x, y, obj_plat_movemarker);
		markersu.extflag = "train_su";
		markersu.force_facing = 1;
		markerra = instance_create(x, y, obj_plat_movemarker);
		markerra.extflag = "train_ra";
		markerra.force_facing = 1;
		movedir = 1;
		waiting_initialization = 0;
		custom_behaviour(function() {
			if (vspeed == 0) {
				plat.x = x - (0.5 * plat.sprite_width);
				plat.y = bbox_bottom - 18;
				markersu.x = x - 10;
				markersu.y = y;
				markerra.x = x - 60;
				markerra.y = y;

				if (scr_plat_standing_on("kr", plat)) {
					with (obj_dw_fcastle_trainroom)
						advance_conversation_timer = true;

					hspeed = 1 * movedir;
					engaged = true;

					if (x < xstart) {
						movedir = 1;

						with (obj_dw_fcastle_trainroom.npc_floradinn)
							force_animation(6752);
					}

					if (x > (xstart + 220)) {
						movedir = -1;

						with (obj_dw_fcastle_trainroom.npc_floradinn)
							force_animation(8535);
					}

					if (obj_dw_fcastle_trainroom.con < 3) {
						with (obj_plat_follower) {
							if (caterpillarmode) {
								caterpillarmode = 0;
								state = 1;

								if (name == "susie")
									followtarget = "train_su";

								if (name == "ralsei")
									followtarget = "train_ra";
							} else if (reachedtarget) {
								if (name == "susie")
									x = scr_approach(x, other.markersu.x, 1);
								else
									x = scr_approach(x, other.markerra.x, 1);
							}
						}
					}
				} else if (instance_exists(obj_plat_player) && obj_plat_player.grounded && engaged) {
					engaged = false;

					with (obj_dw_fcastle_trainroom)
						advance_conversation_timer = false;

					if (obj_dw_fcastle_trainroom.con >= 3) {
						with (obj_plat_follower) {
							restore_animation();
							init_caterpillarmode();
						}
					}
				}
			}
		});
	}
}

with (leavingbubble) {
	if (con == 0) {
		if (obj_orange_puppet.puppetmovement == 40) {
			con = 1;
			xstart = x;
			ystart = y;
			xoff = x - (obj_orange_puppet.puppet.x * 2);
			yoff = y - (obj_orange_puppet.puppet.y * 2);
		}
	} else {
		x = (obj_orange_puppet.puppet.x * 2) + xoff;
		y = (obj_orange_puppet.puppet.y * 2) + yoff;
		tx = x;
		ty = y;
	}
}
