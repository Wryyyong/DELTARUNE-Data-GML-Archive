if (!init) {
	if (cutscene == 0)
		green = scr_marker_fromasset(findsprite(spr_enemy_green_behind, "CUTSCENE1"), undefined, 1);
	else if (roomphase < 2)
		makegreen();

	init = 1;
}

if (cutscene == 0) {
	if (scr_trigcheck("cut1")) {
		global.interact = 1;
		cutscene = 1;
	}
}

tableend = function() {
	with (obj_savepoint)
		instance_destroy();

	with (rbeer)
		instance_destroy();

	rbeer = instance_create(0, 0, obj_marker);

	with (rbeer) {
		depth = 96660;
		direction = 0;
		eatcount = 3;
		eating = 0;
		friction = 0;
		gravity = 0;
		hspeed = 0;
		image_angle = 0;
		image_index = 1;
		image_speed = 0;
		image_xscale = 2;
		image_yscale = 2;
		speed = 0;
		sprite_index = spr_dw_garden_diner_rootbeerfloat;
		visible = 1;
		vspeed = 0;
		x = 880;
		y = 278;
	}

	with (grouptable)
		instance_destroy();

	grouptable = scr_marker_fromasset(findsprite(spr_dw_garden_diner_roundtable, "NPCs"), undefined, true);

	with (rbeer) {
		gravity = -1.2;
		scr_doom(id, 99);
	}

	with (grouptable) {
		gravity = -1;
		scr_doom(id, 99);
	}

	makesavepoint(true);
};

if (cutscene == 1) {
	scr_cutscene_make();
	scr_maincharacters_actors();
	pos_flowery = findspriteinfo(spr_flowery_diner_leaning, "CUTSCENE1");
	flas = instance_create(pos_flowery.x, pos_flowery.y, obj_garden_diner_flas);
	as = flas.as;
	fl = flas.fl;
	c_pannable(1);
	var campos1 = findspriteinfo(spr_debug_cameraregionpreview, "CUTSCENE1", #FFFF5E);
	c_customfunc(function() {
		snd_volume(global.currentsong[1], 0, 30);
	});
	c_pan(campos1.x, campos1.y, 30);
	c_wait(30);
	c_customfunc(function() {
		resumetrackpos = audio_sound_get_track_position(global.currentsong[1]);
		show_debug_message_concat("resumetrackpos=", resumetrackpos);
		snd_free_all();
		scr_musicer("flowery_diner_romantic.ogg");
	});
	c_wait(5);
	c_msgside("bottom");
	c_speaker("flowery");
	c_msgsetloc(0, "\\E0\\VY* Ah^1, yeah^1, the diner^1. What a style./", "obj_dw_garden_diner_slash_Step_0_gml_137_0");
	c_msgnextloc("\\E2\\VQ* Feels just like old trees^1. I mean old times./", "obj_dw_garden_diner_slash_Step_0_gml_138_0");
	c_facenext("asgore", "3");
	c_msgnextloc("\\E3* Yes^1, it's certainly been a while since I've been..^1. to one of these./", "obj_dw_garden_diner_slash_Step_0_gml_140_0");
	c_msgnextloc("\\E2* With..^1. someone else./%", "obj_dw_garden_diner_slash_Step_0_gml_141_0");
	c_talk();
	c_wait_box(4);
	c_var_instance(as, "sprite_index", spr_asgore_diner_lowerhead);
	c_wait_talk();
	c_var_instance(id, "moveourparty", true);
	c_wait(15);
	c_speaker("flowery");
	c_msgsetloc(0, "\\E3\\Vb* Hey^1. Don't worry about that anymore^1. You're with the boys./", "obj_dw_garden_diner_slash_Step_0_gml_154_0");
	c_msgnextloc("\\E0\\Vx* Here^1, have an orange juice./%", "obj_dw_garden_diner_slash_Step_0_gml_155_0");
	c_talk();
	c_var_instance(as, "sprite_index", spr_asgore_diner_solo);
	c_wait_box(0);
	c_customfunc(function() {
		with (fl) {
			depth = obj_garden_diner_flas.mg.depth + 1;
			sprite_index = spr_flowery_diner_spinhand;
			scr_lerpvar("image_index", 0, 5, 30);
		}
	});
	c_wait_box(1);
	c_customfunc(function() {
		with (fl) {
			with (obj_lerpvar) {
				if (target == other.id) {
					show_debug_message_concat("killd");
					instance_destroy();
				}
			}

			image_speed = 0;
			image_index = 0;
			sprite_index = spr_flowery_diner_solo;
		}
	});
	c_wait_talk();
	c_wait(15);
	c_customfunc(function() {
		with (flas) {
			fljump();
			delay_function(flgetorange, 21);
			delay_function(flcrackorange, 38);
		}
	});
	c_wait_if(1661, "flowerylanded", "=", true);
	c_speaker("flowery");
	c_msgsetloc(0, "\\E2\\Vy* Freshly hatched./%", "obj_dw_garden_diner_slash_Step_0_gml_200_0");
	c_talk_wait();
	c_customfunc(function() {
		with (as) {
			sprite_index = spr_asgore_diner_grab_and_drink;
			image_index = 0;

			var grabjuice = function() {
				image_index = 1;
				snd_play(snd_noise, 0.6, 1.2);

				with (obj_garden_diner_flas)
					juice.visible = false;
			};

			var drink = function() {
				sprite_index = spr_asgore_diner_drink;
				image_index = 0;
				snd_play_delay(snd_swallow, 4);
				scr_lerpvar("image_index", 0, 2, 12);
			};

			var endseq = function() {
				sprite_index = spr_asgore_diner_grab_and_drink;
				image_index = 1;
				image_speed = 0;

				with (obj_dw_garden_diner)
					c_waitcustom_end();
			};

			delay_function(grabjuice, 6);
			scr_delay_var("image_index", 3, 12);
			delay_function(drink, 19);
			delay_function(endseq, 47);
		}
	});
	c_waitcustom();
	c_wait(15);
	c_speaker("asgore");
	c_msgstay(4);
	c_msgsetloc(0, "\\EX* Wow...^1! It's so fresh it's..^1. still warm^1! Thank you!/%", "obj_dw_garden_diner_slash_Step_0_gml_242_0");
	c_talk_wait();
	c_speaker("silent");
	c_msgside("bottom");
	var option1 = stringsetloc("#Call out#to Asgore", "obj_dw_garden_diner_slash_Step_0_gml_249_0");
	var option2 = stringsetloc("#Don't", "obj_dw_garden_diner_slash_Step_0_gml_250_0");
	scr_readychoicer(option1, option2, undefined, undefined, undefined, true);
	c_talk_wait();
	cutscene = 2;
}

if (cutscene == 2 && global.choice != -1) {
	cutscene = 3;
	c_msgside("bottom");
	k_d();
}

if (cutscene == 3) {
	var waittarg = 2;
	c_speaker("asgore");

	if (global.choice == 0) {
		c_customfunc(function() {
			with (obj_garden_diner_flas) {
				with (as) {
					with (scr_marker_ext(x + 76, (y + 42) - 4, spr_exc, 2, 2, 0, undefined, undefined, depth)) {
						scr_limitval_upper(id, "y", y);
						gravity = 1.5;
						vspeed = -6;
						scr_doom(id, 20);
					}
				}
			}
		});
		c_wait(15);
		c_msgsetloc(0, "\\E2* Did you^1, erm^1, hear something just now?/", "obj_dw_garden_diner_slash_Step_0_gml_287_0");
		c_facenext("flowery", "3");
		c_msgnextloc("\\E3\\VO* Oh^1. Sorry^1. That was just the mixtape I made for you./", "obj_dw_garden_diner_slash_Step_0_gml_289_0");
		c_msgnextloc("\\E0\\Vw* The one that sounds like your child^1, calling for help./%", "obj_dw_garden_diner_slash_Step_0_gml_290_0");
		c_talk();
	}

	if (global.choice == 1) {
		c_speaker("flowery");
		c_msgsetloc(0, "\\E0\\Vo* That's right^1. Leave your dad's smiles to me./", "obj_dw_garden_diner_slash_Step_0_gml_296_0");
		c_facenext("asgore", "2");
		c_msgnextloc("\\E2* Ummm^1, are you..^1. talking to someone?/", "obj_dw_garden_diner_slash_Step_0_gml_298_0");
		c_facenext("flowery", "3");
		c_msgnextloc("\\E3\\Vw* Haha^1, no^1, it's all in a name^1. \"Your Dad's Smiles.\"/", "obj_dw_garden_diner_slash_Step_0_gml_300_0");
		c_msgnextloc("\\E0\\Vw* Just what I call a little tape I found for your birthday./%", "obj_dw_garden_diner_slash_Step_0_gml_301_0");
		c_talk();
		c_wait_box(0);
		c_customfunc(function() {
			with (fl) {
				depth = obj_garden_diner_flas.mg.depth - 4;
				sprite_index = spr_flowery_diner_leaning;
			}
		});
		c_wait_box(2);
		c_wait_box(4);
		c_customfunc(function() {
			with (fl)
				sprite_index = spr_flowery_diner_solo;
		});
		waittarg = 5;
	}

	c_wait_box(waittarg);
	c_customfunc(function() {
		with (fl) {
			depth = obj_garden_diner_flas.mg.depth + 1;
			sprite_index = spr_flowery_diner_spinhand;
			scr_lerpvar("image_index", 0, 5, 30);
		}
	});
	c_wait_talk();
	c_customfunc(function() {
		with (obj_garden_diner_flas)
			doheadphones();
	});
	c_wait(30);
	c_customfunc(function() {
		global.writersnd[0] = snd_flowery_voiceclip_its_all_yours;
	});
	c_speaker("flowery");
	c_msgsetloc(0, "\\E0\\Vz* Take a listen off^1, oldbuddy./", "obj_dw_garden_diner_slash_Step_0_gml_355_0");
	c_facenext("asgore", "4");
	c_msgnextloc("\\E4* Oh..^1. wow^1, I love this song!!/", "obj_dw_garden_diner_slash_Step_0_gml_357_0");
	c_facenext("flowery", "0");
	c_msgnextloc("\\E0\\Vo* All the greatest country hits^1. Drown your tears away./", "obj_dw_garden_diner_slash_Step_0_gml_359_0");
	c_msgnextloc("\\E0\\Vp* Just forget about it all and live your dreams./", "obj_dw_garden_diner_slash_Step_0_gml_360_0");
	c_facenext("asgore", "5");
	c_msgnextloc("\\E5* ..^1. you're right^1! I will!!/%", "obj_dw_garden_diner_slash_Step_0_gml_362_0");
	c_talk();
	c_wait_box(2);
	c_customfunc(function() {
		with (obj_garden_diner_flas) {
			fl.sprite_index = spr_flowery_diner_leaning;
			fl.depth -= 5;
			as.sprite_index = spr_asgore_diner_headphones_hand;
			headphones.visible = false;
		}
	});
	c_wait_box(5);
	c_var_instance(fl, "sprite_index", spr_flowery_diner_leanforward);
	c_wait_talk();
	c_wait(15);
	c_msgzurasu(true);
	c_speaker("flowery");
	c_msgsetloc(0, "\\E0\\VE* Now^1, Chef^1, a big rootbeer float./", "obj_dw_garden_diner_slash_Step_0_gml_387_0");
	c_msgnextloc("\\EC\\VU* For those three./%", "obj_dw_garden_diner_slash_Step_0_gml_388_0");
	c_talk();
	c_wait_box(0);
	c_customfunc(function() {
		fl.sprite_index = spr_flowery_diner_right;
		var grpos = findspriteinfo(spr_enemy_green_walk, undefined, #FF6565);
		green.sprite_index = spr_enemy_green_walk;
		green.image_index = 0;
		green.image_speed = 0;
		setxy(grpos.x, grpos.y, green);
	});
	c_wait_box(1);
	c_wait_box_end(1);
	c_sel(su);
	c_facing("d");
	c_sel(kr);
	c_facing("r");
	c_sel(ra);
	c_facing("u");
	var camloc2 = findspriteinfo(spr_debug_cameraregionpreview, "CUTSCENE1", #FF33F5);
	c_pan(camloc2.x, camloc2.y, 60);
	c_wait(60);
	c_wait_talk();
	c_customfunc(function() {
		var grpos = findspriteinfo(spr_enemy_green_walk, undefined, #FF6565);
		var grpos2 = findspriteinfo(spr_enemy_green_walk, undefined, #FFFF87);
		green.sprite_index = spr_enemy_green_walk;
		green.image_index = 0;
		green.image_speed = 0;
		setxy(grpos.x, grpos.y, green);
		var dist = scr_returnwait_instance(grpos, grpos2, 6);

		with (green) {
			sprite_index = spr_enemy_green_walk_right;
			scr_lerpvar("x", x, grpos2.x, dist);
			image_speed = 0.2;
			scr_delay_var("image_speed", 0, dist + 1);
			scr_delay_var("image_index", 0, dist + 1);
			scr_delay_var("sprite_index", 7455, dist + 1);
		}
	});
	c_customfunc(function() {
		global.writersnd[0] = snd_flowery_voiceclip_its_all_yours;
	});
	c_speaker("susie");
	c_msgsetloc(0, "\\E6* Huh^1? Really^1? For us?/", "obj_dw_garden_diner_slash_Step_0_gml_446_0");
	c_facenext("flowery", "2");
	c_msgnextloc("\\E2\\Vz* On the house^1, Princess./%", "obj_dw_garden_diner_slash_Step_0_gml_448_0");
	c_talk();
	c_sel(su);
	c_facing("l");
	c_sel(ra);
	c_facing("l");
	c_wait_talk();
	var grpos2 = findspriteinfo(spr_enemy_green_walk, undefined, #FFFF87);
	c_wait_if(green, "x", "=", grpos2.x);
	c_wait(15);
	c_customfunc(function() {
		var rbeerpos1 = findspriteinfo(spr_dw_garden_diner_rootbeerfloat, undefined, #111111);
		snd_play(snd_whip_hard);
		rbeer = scr_marker_ext(rbeerpos1.x, rbeerpos1.y, spr_dw_garden_diner_rootbeerfloat, 2, 2, 0, undefined, undefined, 5000);
		rbeer.eating = false;
	});
	c_sel(su);
	c_facing("u");
	c_sel(kr);
	c_facing("r");
	c_sel(ra);
	c_facing("u");
	c_wait(15);
	c_customfunc(function() {
		var greenpos = findspriteinfo(spr_enemy_green_pan_widerswing);
		green.sprite_index = spr_enemy_green_pan_widerswing;
		green.image_index = 0;
		setxy(greenpos.x, greenpos.y, green);
	});
	c_wait(4);
	c_customfunc(function() {
		snd_play(snd_swing);
		snd_play(snd_noise);
		green.image_index = 1;

		with (green)
			scr_delay_var("image_index", 2, 2);

		var rbeerpos1 = findspriteinfo(spr_dw_garden_diner_rootbeerfloat, undefined, #111111);
		var rbeerpos2 = findspriteinfo(spr_dw_garden_diner_rootbeerfloat, undefined, #222222);

		with (rbeer) {
			gravity = 1.2;
			vspeed = -12;
			var waittime = scr_returnwait_gravity(id, y, rbeerpos2.y, gravity, vspeed);
			show_debug_message_concat("waittime=", waittime);
			scr_lerpvar("x", x, rbeerpos2.x, waittime, 1, "out");
			scr_delay_var("vspeed", 0, waittime);
			scr_delay_var("gravity", 0, waittime);
			scr_delay_var("x", rbeerpos2.x, waittime);
			scr_delay_var("y", rbeerpos2.y, waittime);
			snd_play_delay(snd_impact, waittime, 0.7, 1);
		}
	});
	c_wait(23);
	c_sel(su);
	c_sprite(spr_susie_down_excited);
	c_sel(kr);
	c_facing("r");
	c_sel(ra);
	c_facing("l");
	c_wait(30);
	c_customfunc(function() {
		var grpos2 = findspriteinfo(spr_enemy_green_walk, undefined, #FFFF87);
		green.sprite_index = spr_enemy_green_walk;
		green.image_index = 0;
		green.image_speed = 0;
		setxy(grpos2.x, grpos2.y, green);
	});
	c_sel(su);
	c_visible(0);
	c_sel(ra);
	c_autodepth(0);
	c_customfunc(function() {
		ra_actor.depth = rbeer.depth - 1;

		with (rbeer) {
			eating = true;
			var pos = findspriteinfo(spr_dw_garden_diner_susie_eatingrootbeer);
			sprite_index = pos.sprite_index;
			setxy(pos.x, pos.y);
			image_speed = 0.16666666666666666;
		}
	});
	c_wait(15);
	c_msgside("bottom");
	c_speaker("susie");
	c_msgsetloc(0, "\\Ep* Mmmm..^1. hey^1, this guy's not so bad./", "obj_dw_garden_diner_slash_Step_0_gml_555_0");
	c_msgnextloc("\\E2* I mean^1, he's keeping your dad distracted^1, right?/", "obj_dw_garden_diner_slash_Step_0_gml_556_0");
	c_facenext("ralsei", "4");
	c_msgnextloc("\\E4* ..^1. I suppose it's helpful until we reach the Fountain..^1./", "obj_dw_garden_diner_slash_Step_0_gml_558_0");
	c_msgnextloc("\\EC* ..^1. but^1, doesn't something seem..^1. off^1? To you?/", "obj_dw_garden_diner_slash_Step_0_gml_559_0");
	c_msgnextloc("\\E9* I mean..^1. this root beer has actual..^1. roots^1, growing in it./%", "obj_dw_garden_diner_slash_Step_0_gml_560_0");
	c_talk();
	c_wait_box(4);
	c_sel(ra);
	c_sprite(spr_ralsei_lowerhead_left_hat);
	c_wait_talk();
	c_sel(ra);
	c_facing("l");
	c_customfunc(function() {
		with (rbeer) {
			eating = false;
			snd_play(snd_wing, 0.6, 1.2);
			var pos = findspriteinfo(spr_dw_garden_diner_susie_eatingrootbeer_pause);
			sprite_index = pos.sprite_index;
			setxy(pos.x, pos.y);
			image_speed = 0;
		}
	});
	c_wait(15);
	c_speaker("susie");
	c_msgsetloc(0, "\\Ep* Eh^1, seems fine to me./", "obj_dw_garden_diner_slash_Step_0_gml_598_0");
	c_facenext("flowery", "0");
	c_msgnextloc("\\E0\\V0* Same./", "obj_dw_garden_diner_slash_Step_0_gml_600_0");
	c_facenext("ralsei", "C");
	c_msgnextloc("\\EC* ..^1. let's just finish and get going./%", "obj_dw_garden_diner_slash_Step_0_gml_602_0");
	c_talk();
	c_wait_box(2);
	c_sel(ra);
	c_sprite(spr_ralseil_annoyed);
	c_customfunc(function() {
		with (rbeer) {
			eating = true;
			var pos = findspriteinfo(spr_dw_garden_diner_susie_eatingrootbeer);
			sprite_index = pos.sprite_index;
			setxy(pos.x, pos.y);
			image_speed = 0.16666666666666666;
		}
	});
	c_wait_box(4);
	c_sel(ra);
	c_facing("l");
	c_wait_talk();
	c_customfunc(function() {
		var rbeerpos2 = findspriteinfo(spr_dw_garden_diner_rootbeerfloat, undefined, #222222);
		setxy(rbeerpos2.x, rbeerpos2.y, rbeer);
		rbeer.sprite_index = spr_dw_garden_diner_rootbeerfloat;
		rbeer.image_index = 1;
		rbeer.image_speed = 0;
		rbeer.eating = false;
		snd_play(snd_wing, 0.6, 1.2);
		scr_depth(rbeer, -10);
	});
	c_sel(su);
	c_autowalk(1);
	c_facing("d");
	c_visible(true);
	c_imagespeed(0);
	var kpos = findspriteinfo(spr_debug_krmarker, "CUTSCENE1");
	var rpos = findspriteinfo(spr_debug_ramarker, "CUTSCENE1");
	c_sel(kr);
	c_walkdirect_speed(kpos.x, kpos.y, 4);
	c_sel(ra);
	c_walkdirect_speed(rpos.x, rpos.y, 4);
	var camposfinal = findspriteinfo(spr_debug_cameraregionpreview, "CUTSCENE1", #FFEB16);
	c_pan(camposfinal.x, camposfinal.y, 15);
	c_customfunc(function() {
		snd_volume(global.currentsong[1], 0, 15);
	});
	c_wait(15);
	c_sel(kr);
	c_facing("d");
	c_customfunc(function() {
		global.facing = 0;
		makegreen();
		scr_doom(green, 2);
	});
	c_wait(1);
	c_actortokris();
	c_pannable(0);
	c_actortocaterpillar();
	c_terminatekillactors();
	cutscene = 4;
}

if (cutscene == 4 && !instance_exists(obj_cutscene_master)) {
	tableend();
	global.plot = plot1;
	global.interact = 0;
	cutscene = -1;
	snd_free_all();
	scr_musicer("field_of_hopes_insaneintherain_loop.ogg", 0.7, undefined, undefined, 30);
	audio_sound_set_track_position(global.currentsong[1], resumetrackpos);
	drawshine = true;
}

if (moveourparty) {
	var _su = -4;
	var _ra = -4;
	var _kr = -4;

	with (obj_actor) {
		if (name == "susie")
			_su = id;
		else if (name == "kris")
			_kr = id;
		else if (name == "ralsei")
			_ra = id;
	}

	var krmarker = scr_heromarker("kr", "krtel");
	var sumarker = scr_heromarker("su", "sutel");
	var ramarker = scr_heromarker("ra", "ratel");
	setxy(krmarker[0], krmarker[1], _kr);
	setxy(sumarker[0], sumarker[1], _su);
	setxy(ramarker[0], ramarker[1], _ra);
	moveourparty = false;
}

event_user(1);

with (rbeer) {
	if (!variable_instance_exists(id, "eatcount"))
		eatcount = 0;

	if (eating == true) {
		if (image_index == 1) {
			eatcount++;
			var pitch = 1;

			if ((eatcount % 2) == 0)
				pitch = 1.1;

			if ((eatcount % 3) == 0)
				pitch = 1.2;

			snd_play(snd_swallow, 0.7, pitch);
		}
	}
}

if (endwaitcustom) {
	endwaitcustom = false;
	c_waitcustom_end();
}

event_user(9);
