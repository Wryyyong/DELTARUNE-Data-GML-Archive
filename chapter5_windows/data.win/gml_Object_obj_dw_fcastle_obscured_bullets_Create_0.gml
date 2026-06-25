fusuma_bg = scr_parallax_background_distance_vtile(6139, 0, 0, 0, 0.5, 16043000, 70);
layer_set_visible("NPCs", 0);
layer_set_visible("bubbleLocs", 0);
con = 0;
timer = 0;
init = 0;
tempblock = -4;
cutscenecon = 0;
room_flag = 1316;
fusuma_break_bit = 1;
green_conversation_bit = 2;
particle_struct = {
	image_angle: 0
};
orange_message_back = stringsetloc("You're back!?", "obj_dw_fcastle_obscured_bullets_slash_Create_0_gml_20_0");
orange_message_ignore = stringsetloc("You KNOW if you guys#IGNORE me... I'm#gonna go OMEGA!!!", "obj_dw_fcastle_obscured_bullets_slash_Create_0_gml_21_0");
orange_message_serious = stringsetloc("I'M SERIOUS!!!", "obj_dw_fcastle_obscured_bullets_slash_Create_0_gml_22_0");
orange_message_omega = stringsetloc("GUYSSS!!!#I'M GOING#OMEGAAA!!!", "obj_dw_fcastle_obscured_bullets_slash_Create_0_gml_23_0");
particle_system = instance_create_depth(x, y, depth + 1, obj_custom_particle_system);
particle_system.shader = 1;
particle_system.blend_mode = 1;
particle_system.default_particle_data.animation_mode = true;
particle_system.default_particle_data.sprite_index = spr_vfx_twinkle;
particle_system.default_particle_data.image_speed = 0.5;
particle_system.image_blend = c_red;
bossorange = -4;
bossorangeactingpatterns = [function() {
	with (bossorange) {
		setxy(2160, 560);
		image_alpha = 0;
		scr_lerpvar("image_alpha", 0, 1, 6, 2, "in");
		image_angle = 0;

		with (puppet) {
			x = 70;
			y = 200;
			image_xscale = 0.25;
			image_yscale = 0.25;
			angle = 0;
			targx = 30;
			targy = 80;
			targxscale = 0.45;
			targyscale = 0.45;
			targangle = 5;
		}

		preset = 11;
		puppetmovement = 2;
		animinit = 0;
	}
}, function() {
	with (bossorange) {
		with (puppet) {
			targx = 160;
			targy = 20;
			targxscale = 0.6;
			targyscale = 0.6;
			targangle = -40;
		}

		preset = 3;
		puppetmovement = 3;
		animinit = 0;
		laughfast = true;
	}
}, function() {
	with (bossorange) {
		laughfast = false;

		with (puppet) {
			targx = 120;
			targy = 90;
			targxscale = 0.37;
			targyscale = 0.37;
			targangle = 5;
		}

		preset = 8;
		puppetmovement = 2;
		animinit = 0;
	}
}, function() {
	with (bossorange) {
		with (puppet) {
			targx = 140;
			targy = 100;
			targxscale = 0.28;
			targyscale = 0.28;
			targangle = -10;
		}

		preset = 4;
		puppetmovement = 2;
		animinit = 0;
	}
}, function() {
	with (bossorange) {
		with (puppet) {
			targx = 50;
			targy = 94;
			targxscale = 0.5;
			targyscale = 0.45;
			targangle = 16;
		}

		preset = 9;
		puppetmovement = 2;
		animinit = 0;
	}
}, function() {
	with (bossorange) {
		with (puppet) {
			targx = 68;
			targy = 14;
			targxscale = 0.58;
			targyscale = 0.67;
			targangle = -14;
		}

		preset = 3;
		laughfast = true;
		puppetmovement = 3;
		animinit = 0;
	}
}, function() {
	with (bossorange) {
		with (puppet) {
			targx = 28;
			targy = 74;
			targxscale = 0.48;
			targyscale = 0.48;
			targangle = 1;
		}

		preset = 11;
		puppetmovement = 2;
		animinit = 0;
	}
}, function() {
	with (bossorange) {
		laughfast = false;

		with (puppet) {
			targx = 140;
			targy = 116;
			targxscale = 0.25;
			targyscale = 0.25;
			targangle = 0;
		}

		preset = 9;
		puppetmovement = 2;
		animinit = 0;
	}
}];
npc_seth_atstart = scr_makenpc_fromasset(findsprite(spr_seth_walk_up));
npc_seth_atstart.marker.image_blend = c_white;
npc_seth_atstart.marker.image_speed = 0;
npc_sign = scr_makenpc_fromasset(findsprite(spr_npc_sign));
npc_sign.marker.image_blend = c_white;
ambient_talk_con = 0;
ambient_talk_timer = 0;
npc_seth = scr_plat_makeactor_fromasset(findspriteinfo(spr_seth_idle));
npc_aqua = scr_plat_makeactor_fromasset(findspriteinfo(spr_enemy_aqua_spin));

with (npc_sign) {
	scr_platswap_init(self);
	scr_platswap_init(marker);
}

with (npc_aqua) {
	visible_is_active = true;
	visible = 0;
	con = 0;
	timer = 0;
	gravity = 0;
	entity_gravity = 0;
	wallcollision = 0;
	physics = 0;
	x_anchor = x;
	y_anchor = y;
	seth = other.npc_seth;
	manager = other;
	custom_behaviour(function() {
		if (!global.pause_plat) {
			timer++;

			if (con == 1) {
				if (timer == 45) {
					force_animation(7721);
					image_speed = 0.2;
				}

				if (timer == 195)
					force_animation(2396);

				if (timer == 225) {
					with (manager) {
						with (su_actor) {
							turn(false);
							x += 6;
							force_animation(8207);
						}

						with (ra_actor) {
							turn(false);
							x += 6;
							force_animation(7918);
						}
					}
				}

				if (timer == 305) {
					con = 2;
					force_animation(7721);

					with (manager) {
						with (su_actor) {
							x -= 6;
							restore_animation();
							turn(true);
						}

						with (ra_actor) {
							turn(true);
							restore_animation();
							x -= 6;
						}
					}

					timer = 0;
				}
			} else if (con == 2) {
			}

			if (con < 10) {
				x = x_anchor;
				y = y_anchor + (sin(timer * 0.15) * 8);

				if (seth.con == 1) {
					seth.x = x + 30;
					seth.y = y - 4;
				}
			}

			if (con < 10) {
				if ((timer % 4) == 0 && visible)
					obj_dw_fcastle_obscured_bullets.spawn_aqua_petals(x, y, depth, 0.3);
			}
		}
	});
}

with (npc_seth) {
	visible_is_active = true;
	visible = 0;
	con = 0;
	entity_gravity = 0;
	y += 40;
	gravity = 0;
	force_animation(1638);
	image_speed = 0;
	turn(false);
	aqua = other.npc_aqua;
}

orange_bubble = -4;

if (scr_flag_get_ext(room_flag, green_conversation_bit))
	ambient_talk_con = -1;

orange_ambient_con = 0;

if (global.flag[1455] >= 40 && global.flag[1455] < 49) {
	orange_ambient_con = global.flag[1455] - 40;
} else if (global.flag[1455] >= 49) {
	orange_ambient_con = -1;

	with (npc_seth)
		instance_destroy();

	with (npc_aqua)
		instance_destroy();
}

override_set = false;
fistbumpcon = 0;
fistbumptimer = 0;
talkstartcon = 0;
talkstarttimer = 0;

if (global.flag[1455] >= 40)
	talkstartcon = 2;

attack_override = function() {
	if (!obj_plat_player.grounded)
		return true;

	if (obj_plat_player.image_xscale > 2)
		return true;

	global.interact = 1;

	if (fistbumpcon == 0) {
		fistbumpcon = 1;
		fistbumptimer = 0;
	}

	return false;
};

seth_bubble = -4;

make_seth_bubble = function(arg0, arg1, arg2, arg3) {
	with (seth_bubble)
		instance_destroy();

	seth_bubble = scr_messagebubble(arg0, arg1, arg2, arg3, -2);
	seth_bubble.tx = seth_bubble.x;
	seth_bubble.ty = seth_bubble.y;
	seth_bubble.depth = 50000;
	seth_bubble.parallax_depth = 0;
	seth_bubble.dropColor = merge_color(c_fuchsia, c_black, 0.25);
	seth_bubble.textbubbleColor = merge_color(c_fuchsia, c_white, 0.75);
};

make_orange_bubble = function(arg0, arg1 = true, arg2 = -4) {
	var target = -4;

	with (obj_orange_puppet) {
		if (image_alpha > 0.1) {
			target = self;
			break;
		}
	}

	if (target == -4 && arg2 == -4)
		exit;

	with (orange_bubble)
		instance_destroy();

	orange_bubble = scr_messagebubble(arg0, target.x, target.y, target, -2);
	orange_bubble.depth = target.depth - 1000;
	orange_bubble.parallax_depth = target.parallax * 0.25 * arg1;
	orange_bubble.dropColor = merge_color(c_orange, c_black, 0.25);
	orange_bubble.textbubbleColor = merge_color(c_orange, c_white, 0.75);

	if (arg2 != -4) {
		with (orange_bubble) {
			x = arg2.x;
			y = arg2.y;
			tx = arg2.x;
			ty = arg2.y;
		}
	}
};

orangebub = function(arg0, arg1 = {
	x: x,
	y: y
}, arg2 = false) {
	with (orange_bubble)
		instance_destroy();

	orange_bubble = scr_messagebubble(arg0, arg1.x, arg1.y, id, -2);
	orange_bubble.depth = arg2 ? (obj_orange_puppet.depth - 1000) : 5000;
	orange_bubble.dropColor = merge_color(c_orange, c_black, 0.25);
	orange_bubble.textbubbleColor = merge_color(c_orange, c_white, 0.75);

	with (orange_bubble) {
		tx = x;
		ty = y;
	}
};

spawn_aqua_petals = function(arg0, arg1, arg2, arg3 = 1) {
	var _dir = 270 + irandom_range(-15, 15);
	var _len = irandom(50);

	with (instance_create(arg0 + lengthdir_x(_len, _dir), arg1 + 20 + lengthdir_y(_len * 0.5, _dir), obj_marker_fancy)) {
		sprite_index = spr_falling_petal;
		image_index = irandom(4);
		is = 0.125 * choose(1, 0.5, 0.75);

		if (obj_dw_fcastle_obscured_bullets.npc_aqua.con == 3)
			image_blend = merge_color(c_aqua, c_black, 0.5);
		else
			image_blend = c_aqua;

		scr_darksize();
		depth = arg2 + choose(-1, 1);
		direction = _dir;
		gravity_direction = 270;
		ys = random_range(0.15, 0.25) * arg3;
		image_xscale *= choose(1, -1);
		timer = 0;

		step_func = function() {
			if (!global.pause_plat) {
				timer++;
				image_speed = is;
				vspeed -= ys;
				x = xstart + (sin(timer * 0.12) * ((timer * 0.5) + 4) * image_xscale);
				hspeed = scr_approach(hspeed, 0, 0.05);
				image_alpha -= 0.016666666666666666;

				if (image_alpha <= 0)
					instance_destroy(id);
			} else {
				vspeed = 0;
				image_speed = 0;
			}
		};
	}
};

blast_seth_aqua_offscreen = function() {
	with (npc_seth) {
		con = 10;
		hspeed = 7;
		vspeed = -4;
		scr_doom(self, 60);
		entity_gravity = 1;
		wallcollision = 0;
		physics = 0;
		force_animation(3880);
	}

	with (npc_aqua) {
		con = 10;
		hspeed = 5;
		vspeed = -6;
		scr_doom(self, 60);
		entity_gravity = 1;
		wallcollision = 0;
		physics = 0;
		force_animation(4551);
	}
};

if (global.flag[1455] >= 50) {
	with (npc_aqua)
		y -= 1000;

	with (npc_seth)
		y -= 1000;
}

last_yscale = -1;
npc_netskie_left = -4;
npc_netskie_right = -4;
npc_orange_backtrack = -4;

if (global.flag[1455] >= 100) {
	scr_miniface_init_flowers();
	npc_netskie_left = scr_makenpc_fromasset(findsprite(spr_tree_fox_laugh, "NPCs", c_red));
	npc_netskie_left.marker.image_blend = c_white;

	with (npc_netskie_left)
		scr_platswap_init(self, true);

	scr_setnpclogic(npc_netskie_left, {
		animspeed: 0.25,
		alwaysanimate: true
	}, function(arg0) {
		if (arg0) {
			scr_speaker("no_name");
			msgsetloc(0, "* Ha ha^1! I'm drooling with tongue showing!/%", "obj_dw_fcastle_obscured_bullets_slash_Create_0_gml_461_0");
		} else {
			scr_speaker("no_name");
			msgsetloc(0, "* Lady Orange^1! Asgore really likes when FOXES eat MUSHROOMS!/%", "obj_dw_fcastle_obscured_bullets_slash_Create_0_gml_464_0");
		}
	});
	npc_netskie_right = scr_makenpc_fromasset(findsprite(spr_tree_fox_laugh, "NPCs", c_lime));
	npc_netskie_right.marker.image_blend = c_white;

	with (npc_netskie_right)
		scr_platswap_init(self, true);

	scr_setnpclogic(npc_netskie_right, {
		animspeed: 0.25,
		alwaysanimate: true
	}, function(arg0) {
		if (arg0) {
			scr_speaker("no_name");
			msgsetloc(0, "* Your tail should be big and swisch around like a helicopter!/", "obj_dw_fcastle_obscured_bullets_slash_Create_0_gml_473_0");
			msgnextloc("* Ahhhh!!^1! I'm flying!!^1! Ahhh!!^1! I'm reaching outer space!!!/%", "obj_dw_fcastle_obscured_bullets_slash_Create_0_gml_474_0");
		} else {
			scr_speaker("no_name");
			msgsetloc(0, "* Lady Orange^1! We must make you prim and proper^1! For Asgore!/%", "obj_dw_fcastle_obscured_bullets_slash_Create_0_gml_477_0");
		}
	});
	npc_orange_backtrack = scr_makenpc_fromasset(findsprite(spr_enemy_orange_walk_up, "NPCs"));
	npc_orange_backtrack.marker.image_index = 3;
	npc_orange_backtrack.timer = 0;

	with (npc_orange_backtrack)
		scr_platswap_init(self, true);

	scr_setnpclogic(npc_orange_backtrack, {
		animspeed: 0,
		alwaysanimate: true
	}, function(arg0) {
		scr_speaker("orange");
		msgsetsubloc(0, "~1* I..^1. I'm already perfect^1!~2Shut up^1, you giant chibbies!/%", (global.lang == "ja") ? "\\m2\t\t\t" : "\\m2\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_fcastle_obscured_bullets_slash_Create_0_gml_486_0");
	});
}
