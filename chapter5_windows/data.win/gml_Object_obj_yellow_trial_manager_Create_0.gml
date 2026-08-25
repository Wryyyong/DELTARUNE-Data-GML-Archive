enum UnknownEnum {
	Value_0,
	Value_1,
	Value_2,
	Value_3,
	Value_4,
	Value_5
}

perp_list = ds_list_create();
evidence_list = ds_list_create();
evidence_counter = 0;
smooth_counter = 0;
evidence_choice = false;
flowery_mode = false;
spotlight_offset = 0;
evidence_caption = stringsetloc("EVIDENCE:#", "obj_yellow_trial_manager_slash_Create_0_gml_14_0");
no_evidence = stringsetloc("N/A", "obj_yellow_trial_manager_slash_Create_0_gml_15_0");
cstate = 0;
alarm[0] = 45;
darkness = 0;
can_control = false;
can_cancel = true;
evidence_mode = false;
perp_aqua = -4;
perp_seth = -4;
perp_green = -4;
perp_blue = -4;
perp_yellow = -4;
perp_flowery = -4;

make_petal_storm = function(arg0, arg1, arg2, arg3, arg4 = -4) {
	var _i = 0;

	repeat (arg3) {
		_i++;

		with (instance_create_depth(arg0, arg1, arg2, obj_orbitparticle)) {
			xstart += random_range(-12, 12);
			ystart += random_range(-18, 18);
			sprite_index = choose(spr_bush_leaf_gold, spr_bush_leaf2_gold, spr_bush_leaf3_gold);
			scr_darksize();
			orbit_depth = depth;
			orbit_target = -4;
			y_target = ystart;
			orbit_dist = 0;
			orbit_target_follow = false;
			orbit_dist_target = 30;
			orbit_speed = 9;
			image_alpha = 0.7;
			event_perform(ev_step, ev_step_normal);

			with (instance_create_depth(x, y, depth - 10, obj_sparkle_fake_particle)) {
				image_xscale = 2;
				image_yscale = 2;
				image_speed = 0.25;
				speed = 3;
				friction = 0.1;
				direction = random(360);
				image_blend = merge_color(c_yellow, c_white, random(0.7));
			}
		}
	}
};

var _podium_exists = false;

with (obj_marker) {
	if (sprite_index == spr_trial_podium)
		_podiumexists = true;
}

if (!_podium_exists) {
	with (obj_herokris) {
		with (instance_create_depth(x + 60, y + 56, depth - 0.1, obj_marker)) {
			sprite_index = spr_trial_podium;
			image_index = 1;
			image_speed = 0;
			scr_darksize();
			scr_script_repeat(function() {
				if (i_ex(obj_herokris)) {
					y = obj_herokris.y + 56;
					depth = obj_herokris.depth - 1;
				} else {
					instance_destroy();
				}
			}, -1, 1);
		}
	}

	with (obj_herosusie) {
		with (instance_create_depth(x + 60, y + 62, depth - 0.1, obj_marker)) {
			sprite_index = spr_trial_podium;
			image_speed = 0;
			scr_darksize();
			scr_script_repeat(function() {
				if (i_ex(obj_herosusie)) {
					y = obj_herosusie.y + 62;
					depth = obj_herosusie.depth - 1;
				} else {
					instance_destroy();
				}
			}, -1, 1);
		}
	}

	with (obj_heroralsei) {
		with (instance_create_depth(x + 60, y + 72, depth - 0.1, obj_marker)) {
			sprite_index = spr_trial_podium;
			image_index = 1;
			image_speed = 0;
			scr_darksize();
			scr_script_repeat(function() {
				if (i_ex(obj_heroralsei)) {
					y = obj_heroralsei.y + 72;
					depth = obj_heroralsei.depth - 1;
				} else {
					instance_destroy();
				}
			}, -1, 1);
		}
	}
}

current_perp = -1;
current_evidence = -1;
perp_list_id = 0;
control_state = 0;
trial_id = 0;
t1_aqua_test = stringsetloc("Hee hee!&I did it!&I did it!", "obj_yellow_trial_manager_slash_Create_0_gml_126_0");
t1_seth_test = stringsetloc("Me?!^2 I was just...^2&reading a book! Ha!", "obj_yellow_trial_manager_slash_Create_0_gml_127_0");
t1_green_test = "";
t1_blue_test = stringsetloc("Perhaps it was&to preserve it?", "obj_yellow_trial_manager_slash_Create_0_gml_129_0");
t1_yellow_test = stringsetloc("Ain't nothing under&my boot.", "obj_yellow_trial_manager_slash_Create_0_gml_130_0");
t2_aqua_test = stringsetloc("Hee hee!&Burn, burn!", "obj_yellow_trial_manager_slash_Create_0_gml_133_0");
t2_seth_test = stringsetloc("I was reading a&book by lamplight!", "obj_yellow_trial_manager_slash_Create_0_gml_134_0");
t2_green_test = "";
t2_blue_test = stringsetloc("Was it on purpose?", "obj_yellow_trial_manager_slash_Create_0_gml_136_0");
t2_yellow_test = stringsetloc("Who's the liar!?", "obj_yellow_trial_manager_slash_Create_0_gml_137_0");
t3_aqua_test = stringsetloc("It was me!! I killed&the handkerchiefs&with blood!!", "obj_yellow_trial_manager_slash_Create_0_gml_140_0");
t3_seth_test = stringsetloc("Is there&anyone besides&Aqua?", "obj_yellow_trial_manager_slash_Create_0_gml_141_0");
t3_green_test = "";
t3_blue_test = stringsetloc("Was there another&reason for it?", "obj_yellow_trial_manager_slash_Create_0_gml_143_0");
t3_yellow_test = stringsetloc("Very dangerous.", "obj_yellow_trial_manager_slash_Create_0_gml_144_0");
t4_aqua_test = stringsetloc("Hee hee, I couldn't&find them. Too bad.", "obj_yellow_trial_manager_slash_Create_0_gml_147_0");
t4_seth_test = stringsetloc("Gee, I wonder&who it is.", "obj_yellow_trial_manager_slash_Create_0_gml_148_0");
t4_green_test = "";
t4_blue_test = stringsetloc("...", "obj_yellow_trial_manager_slash_Create_0_gml_150_0");
t4_yellow_test = stringsetloc("Admint it, you three!&You took them!!&I know it!!", "obj_yellow_trial_manager_slash_Create_0_gml_151_0");
flowery_placeholder = "This is just a placeholder.";
right_seth_1 = stringsetloc("Nnnrgh..^1. what's...&what's your proof!?/%", "obj_yellow_trial_manager_slash_Create_0_gml_160_0");
right_seth_2 = stringsetloc("Seth...^2 may we see&the inside of&your book?/%", "obj_yellow_trial_manager_slash_Create_0_gml_161_0");
right_seth_3 = stringsetloc("..^1. aren't there some&flower petals pressed&inside there?/%", "obj_yellow_trial_manager_slash_Create_0_gml_162_0");
right_seth_4 = stringsetloc("..^1. I.../%", "obj_yellow_trial_manager_slash_Create_0_gml_163_0");
right_seth_5 = stringsetloc("I admit it!!/%", "obj_yellow_trial_manager_slash_Create_0_gml_164_0");
right_seth_6 = stringsetloc("I wanted to try&pressing flowers!!&I heard it was&scientific!!/%", "obj_yellow_trial_manager_slash_Create_0_gml_165_0");
right_seth_7 = stringsetloc("Great work^1, Blue!!/%", "obj_yellow_trial_manager_slash_Create_0_gml_166_0");
right_seth_8 = stringsetloc("Well^1, you folks proved&one crime not yours.&But what about the rest!?/%", "obj_yellow_trial_manager_slash_Create_0_gml_167_0");
right_green_1 = stringsetloc("What!?^1 Green, you&wanted to make popcorn.../%", "obj_yellow_trial_manager_slash_Create_0_gml_170_0");
right_green_2 = stringsetloc("So you mistook the&corn-patterned shirt&for actual corn!?/%", "obj_yellow_trial_manager_slash_Create_0_gml_171_0");
right_green_3 = stringsetloc("Ooo^1, did it work?/%", "obj_yellow_trial_manager_slash_Create_0_gml_172_0");
right_green_4 = stringsetloc("Yeah^1, did it?/%", "obj_yellow_trial_manager_slash_Create_0_gml_173_0");
right_green_5 = stringsetloc("No^1, you idiots!&Yellow^1, your shirt was&burnt to a crisp!/%", "obj_yellow_trial_manager_slash_Create_0_gml_174_0");
right_green_6 = stringsetloc("Oh^1, Green^1. I know you&didn't mean no harm./%", "obj_yellow_trial_manager_slash_Create_0_gml_175_0");
right_green_7 = stringsetloc("But a justice is&a justice.../%", "obj_yellow_trial_manager_slash_Create_0_gml_176_0");
right_aqua_1 = stringsetloc("Yes, it was me!!&I killed the&handkerchiefs!!/%", "obj_yellow_trial_manager_slash_Create_0_gml_179_0");
right_aqua_2 = stringsetloc("You didn't Aqua.^1&You are.../%", "obj_yellow_trial_manager_slash_Create_0_gml_180_0");
right_aqua_3 = stringsetloc("Wearing them&right now!!/%", "obj_yellow_trial_manager_slash_Create_0_gml_181_0");
right_aqua_4 = stringsetloc("Yes^1, I wanted to make&red ribbons!^1&One color is boring!!/%", "obj_yellow_trial_manager_slash_Create_0_gml_182_0");
right_aqua_5 = stringsetloc("I also wanted&to make a violent&crime scene!!&(With food coloring)/%", "obj_yellow_trial_manager_slash_Create_0_gml_183_0");
right_aqua_6 = stringsetloc("Good job^1, Aqua.&I'll punish you now./%", "obj_yellow_trial_manager_slash_Create_0_gml_184_0");
right_aqua_7 = stringsetloc("Yayyy!!/%", "obj_yellow_trial_manager_slash_Create_0_gml_185_0");
right_blue_1 = stringsetloc("B... Blue!?/%", "obj_yellow_trial_manager_slash_Create_0_gml_188_0");
right_blue_2 = stringsetloc("You'd accuse BLUE&of takin' somethin'&so special?!/%", "obj_yellow_trial_manager_slash_Create_0_gml_189_0");
right_blue_3 = stringsetloc("Why^1, I oughta,&I oughta.../%", "obj_yellow_trial_manager_slash_Create_0_gml_190_0");
right_blue_4 = stringsetloc("..^1. Yellow./%", "obj_yellow_trial_manager_slash_Create_0_gml_191_0");
right_blue_5 = stringsetloc("What^1, Blue?/%", "obj_yellow_trial_manager_slash_Create_0_gml_192_0");
right_blue_6 = stringsetloc(".../%", "obj_yellow_trial_manager_slash_Create_0_gml_193_0");
right_blue_7 = stringsetloc("I did it./%", "obj_yellow_trial_manager_slash_Create_0_gml_194_0");
right_blue_8 = stringsetloc("BLUE!?/%", "obj_yellow_trial_manager_slash_Create_0_gml_195_0");
wrong_aqua_1 = stringsetloc("It's not her.^2&Can she be&arrested though?/%", "obj_yellow_trial_manager_slash_Create_0_gml_199_0");
wrong_aqua_2 = stringsetloc("Can anyone show&me how to commit&the crime^1? Hee hee./%", "obj_yellow_trial_manager_slash_Create_0_gml_200_0");
wrong_aqua_3 = stringsetloc("Not this crime./%", "obj_yellow_trial_manager_slash_Create_0_gml_201_0");
wrong_aqua_4 = stringsetloc("Perhaps not./%", "obj_yellow_trial_manager_slash_Create_0_gml_202_0");
aqua_special_1 = stringsetloc("Uuuu, I'm guilty,&I'm guilty!/%", "obj_yellow_trial_manager_slash_Create_0_gml_204_0");
aqua_special_2 = stringsetloc("Aqua,^1 sorry I gots&to do this.../%", "obj_yellow_trial_manager_slash_Create_0_gml_205_0");
aqua_special_3 = stringsetloc("Wait now^1. That&evidence doesn't&prove anything./%", "obj_yellow_trial_manager_slash_Create_0_gml_206_0");
aqua_special_4 = stringsetloc("Come now^1, I know&you can do better.../%", "obj_yellow_trial_manager_slash_Create_0_gml_207_0");
aqua_special_5 = stringsetloc("(Can we just arrest&her anyway?)/%", "obj_yellow_trial_manager_slash_Create_0_gml_208_0");
aqua_special_2_1 = stringsetloc("Uuuu, wrong evidence!/%", "obj_yellow_trial_manager_slash_Create_0_gml_210_0");
aqua_scissors_1 = stringsetloc("Uuu, yes! I stole&the scissors!&Guilty! Guilty!/%", "obj_yellow_trial_manager_slash_Create_0_gml_212_0");
aqua_scissors_2 = stringsetloc("That's not what&this trial is about!/%", "obj_yellow_trial_manager_slash_Create_0_gml_213_0");
aqua_scissors_3 = stringsetloc("Uuuu^1, Seth says...&I'm innocent...?/%", "obj_yellow_trial_manager_slash_Create_0_gml_214_0");
aqua_scissors_4 = stringsetloc("C-can you just&choose the right&evidence already!?/%", "obj_yellow_trial_manager_slash_Create_0_gml_215_0");
aqua_scissors_5 = stringsetloc("Someone needs to put&this war criminal&behind bars!!/%", "obj_yellow_trial_manager_slash_Create_0_gml_216_0");
aqua_scissors_2_1 = stringsetloc("Uuuu, yes! I&stole the scissors!&Innocent! Innocent!/%", "obj_yellow_trial_manager_slash_Create_0_gml_218_0");
aqua_scissors_2_2 = stringsetloc("Hey^1, does her&ribbon look different&to you...?/%", "obj_yellow_trial_manager_slash_Create_0_gml_219_0");
wrong_seth_1 = stringsetloc("Why are you blaming&ME instead of&fighting THEM!?!?/%", "obj_yellow_trial_manager_slash_Create_0_gml_222_0");
wrong_seth_2 = stringsetloc("Blame Seth,&blame Seth!&Hee hee!/%", "obj_yellow_trial_manager_slash_Create_0_gml_223_0");
wrong_seth_3 = stringsetloc("Maybe not Seth.../%", "obj_yellow_trial_manager_slash_Create_0_gml_224_0");
wrong_seth_4 = stringsetloc("Perhaps not./%", "obj_yellow_trial_manager_slash_Create_0_gml_225_0");
seth_special_1_1 = stringsetloc("Ha! That's the&WRONG EVIDENCE!/%", "obj_yellow_trial_manager_slash_Create_0_gml_227_0");
seth_special_1_2 = stringsetloc("Uhh^1, I mean...^1&uhh..^1. nothing!/%", "obj_yellow_trial_manager_slash_Create_0_gml_228_0");
seth_special_2_1 = stringsetloc("A train!?&You think I&used a TRAIN!?/%", "obj_yellow_trial_manager_slash_Create_0_gml_230_0");
seth_special_2_2 = stringsetloc("What kind of scientific&knowledge could be&gleaned from.../%", "obj_yellow_trial_manager_slash_Create_0_gml_231_0");
seth_special_2_3 = stringsetloc("..^1. I mean^1, uh,^1&r-right to remain&silent!/%", "obj_yellow_trial_manager_slash_Create_0_gml_232_0");
wrong_green_1 = stringsetloc("What?!^2 You know&Green wouldn't&do that!!/%", "obj_yellow_trial_manager_slash_Create_0_gml_235_0");
wrong_green_2 = stringsetloc("We should blame&Seth!^2 Or me!/%", "obj_yellow_trial_manager_slash_Create_0_gml_236_0");
wrong_green_3 = stringsetloc("Sorry Green.../%", "obj_yellow_trial_manager_slash_Create_0_gml_237_0");
wrong_green_4 = stringsetloc("Sorry^1, Green.../%", "obj_yellow_trial_manager_slash_Create_0_gml_238_0");
green_special_1 = stringsetloc("C'mon, Green!&We know it's you!/%", "obj_yellow_trial_manager_slash_Create_0_gml_240_0");
green_special_2 = stringsetloc("Wrong evidence,&wrong!/%", "obj_yellow_trial_manager_slash_Create_0_gml_241_0");
wrong_yellow_1 = stringsetloc("Maybe he did&it by accident./%", "obj_yellow_trial_manager_slash_Create_0_gml_244_0");
wrong_yellow_2 = stringsetloc("Blame Yellow!&Blame Seth!/%", "obj_yellow_trial_manager_slash_Create_0_gml_245_0");
wrong_yellow_3 = stringsetloc("What!^1? Maybe I am&a criminell.../%", "obj_yellow_trial_manager_slash_Create_0_gml_246_0");
wrong_yellow_4 = stringsetloc("There^1, there,&Yellow^1, you&didn't do it.../%", "obj_yellow_trial_manager_slash_Create_0_gml_247_0");
yellow_special_1 = stringsetloc("Huh!? I done oiled&my own shirt!?/%", "obj_yellow_trial_manager_slash_Create_0_gml_249_0");
yellow_special_2 = stringsetloc("That explains why&it's so crispy.../%", "obj_yellow_trial_manager_slash_Create_0_gml_250_0");
yellow_special_3 = stringsetloc("I musta deep-fried it in&a pan as a treat.../%", "obj_yellow_trial_manager_slash_Create_0_gml_251_0");
yellow_special_4 = stringsetloc("Oh^1, I knew I was&a hot-snack&lovin' criminell.../%", "obj_yellow_trial_manager_slash_Create_0_gml_252_0");
yellow_special_5 = stringsetloc("Yellow^1, dear.&You didn't do&anything wrong./%", "obj_yellow_trial_manager_slash_Create_0_gml_253_0");
yellow_special_6 = stringsetloc("Huh!^1? Oh^1, that's right,&I didn't do none of that!/%", "obj_yellow_trial_manager_slash_Create_0_gml_254_0");
yellow_special_7 = stringsetloc("Try again!/%", "obj_yellow_trial_manager_slash_Create_0_gml_255_0");
wrong_blue_1 = stringsetloc("You mean Aqua?/%", "obj_yellow_trial_manager_slash_Create_0_gml_258_0");
wrong_blue_2 = stringsetloc("You mean me?/%", "obj_yellow_trial_manager_slash_Create_0_gml_259_0");
wrong_blue_3 = stringsetloc("Ooo^1, durn you!!&Blue'd never be&a criminell!!^2 Never!!/%", "obj_yellow_trial_manager_slash_Create_0_gml_260_0");
wrong_blue_4 = stringsetloc("Calm down^1, Yellow.&They meant no harm./%", "obj_yellow_trial_manager_slash_Create_0_gml_261_0");
blue_special_1 = stringsetloc(".../%", "obj_yellow_trial_manager_slash_Create_0_gml_263_0");
dog_special_1 = stringsetloc("* You used the Annoying Dog!/%", "obj_yellow_trial_manager_slash_Create_0_gml_266_0");
dog_special_2 = stringsetloc("* It was deployed like an off-brand missile!/%", "obj_yellow_trial_manager_slash_Create_0_gml_267_0");
dog_special_3 = stringsetloc("Well^1, there goes&your evidence.../%", "obj_yellow_trial_manager_slash_Create_0_gml_268_0");
dog_special_4 = stringsetloc("Here^1, how about&these?/%", "obj_yellow_trial_manager_slash_Create_0_gml_269_0");
cstate_1 = stringsetloc("* (Felt as if the evidence was correct...)/%", "obj_yellow_trial_manager_slash_Create_0_gml_273_0");
cstate_2 = stringsetloc("* (Felt as if the perpetrator was correct...)/%", "obj_yellow_trial_manager_slash_Create_0_gml_274_0");
cstate_3 = stringsetloc("* (Felt as if you weren't close at all...)/%", "obj_yellow_trial_manager_slash_Create_0_gml_275_0");
missing_evidence_1 = stringsetloc("You must be&missing the right&evidence.../%", "obj_yellow_trial_manager_slash_Create_0_gml_279_0");
missing_evidence_2 = stringsetloc("Here^1, how about&these?/%", "obj_yellow_trial_manager_slash_Create_0_gml_280_0");
trial_flowery = {
	trial_id: 99,
	trial_perps: [UnknownEnum.Value_5],
	testimony: [flowery_placeholder],
	culprit: UnknownEnum.Value_5,

	resolution: function() {
	}
};
trial_1 = {
	trial_id: 0,
	trial_perps: [UnknownEnum.Value_0, UnknownEnum.Value_1, UnknownEnum.Value_2, UnknownEnum.Value_4, UnknownEnum.Value_3],
	testimony: [t1_aqua_test, t1_seth_test, t1_green_test, t1_blue_test, t1_yellow_test],
	culprit: UnknownEnum.Value_1,

	resolution: function() {
	}
};
trial_2 = {
	trial_id: 1,
	trial_perps: [UnknownEnum.Value_0, UnknownEnum.Value_1, UnknownEnum.Value_2, UnknownEnum.Value_4, UnknownEnum.Value_3],
	testimony: [t2_aqua_test, t2_seth_test, t2_green_test, t2_blue_test, t2_yellow_test],
	culprit: UnknownEnum.Value_2,

	resolution: function() {
	}
};
trial_3 = {
	trial_id: 2,
	trial_perps: [UnknownEnum.Value_0, UnknownEnum.Value_1, UnknownEnum.Value_2, UnknownEnum.Value_4, UnknownEnum.Value_3],
	testimony: [t3_aqua_test, t3_seth_test, t3_green_test, t3_blue_test, t3_yellow_test],
	culprit: UnknownEnum.Value_0,

	resolution: function() {
	}
};
trial_4 = {
	trial_id: 3,
	trial_perps: [UnknownEnum.Value_0, UnknownEnum.Value_1, UnknownEnum.Value_2, UnknownEnum.Value_4, UnknownEnum.Value_3],
	testimony: [t4_aqua_test, t4_seth_test, t4_green_test, t4_blue_test, t4_yellow_test],
	culprit: UnknownEnum.Value_3,

	resolution: function() {
	}
};
trial_array[0] = trial_1;
trial_array[1] = trial_2;
trial_array[2] = trial_3;
trial_array[3] = trial_4;
trial_array[99] = trial_flowery;

wrong_accusation = function() {
	snd_play(snd_error);

	with (obj_yellow_enemy) {
		fail_counter++;
		global.actcost[myself][1] = 50;
		just_failed = true;
		justice_cost = 50;
		yellow_justice_check();
	}

	with (obj_trial_perp) {
		do_move = false;
		active = false;
		perp_reset();
	}

	switch (current_perp.perp_index) {
		case UnknownEnum.Value_0:
			if (trial_id == 2) {
				if (array_get(ds_list_find_value(evidence_list, evidence_counter), 2) == 6) {
					if (obj_yellow_enemy.aqua_scissor_counter) {
						aqua_special_scissors_2();
					} else {
						aqua_special_scissors_1();
						obj_yellow_enemy.aqua_scissor_counter++;
					}
				} else if (obj_yellow_enemy.aqua_wrong_counter) {
					aqua_special_wrong_2();
				} else {
					aqua_special_wrong_1();
					obj_yellow_enemy.aqua_wrong_counter++;
				}
			} else {
				wrong_aqua();
			}

			break;

		case UnknownEnum.Value_1:
			if (trial_id == 0) {
				if (array_get(ds_list_find_value(evidence_list, evidence_counter), 2) == 4)
					seth_special_1();
				else
					seth_special_2();
			} else {
				wrong_seth();
			}

			break;

		case UnknownEnum.Value_2:
			if (trial_id == 1)
				green_special();
			else
				wrong_green();

			break;

		case UnknownEnum.Value_3:
			if (trial_id == 3)
				blue_special();
			else
				wrong_blue();

			break;

		case UnknownEnum.Value_4:
			if (trial_id == 1 && array_get(ds_list_find_value(evidence_list, evidence_counter), 2) == 5)
				yellow_special();
			else
				wrong_yellow();

			break;

		case UnknownEnum.Value_5:
			wrong_flowery();
			break;
	}
};

dog_special = function() {
	snd_play(snd_grab);
	var perp_aqua = self.perp_aqua;
	var perp_seth = self.perp_seth;
	var perp_green = self.perp_green;
	var perp_blue = self.perp_blue;
	var perp_yellow = self.perp_yellow;

	with (obj_writer)
		instance_destroy();

	with (obj_blue_enemy) {
		with (instance_create(camerax() + (camerawidth() * 0.5) + 60, cameray() + 280, obj_bulletparent)) {
			sprite_index = spr_dog_walk;
			image_xscale = -2;
			image_yscale = 2;
			image_speed = 0.25;
			depth = -550;
		}

		msgset_add_func(function() {
			global.typer = 6;
			msgset(0, obj_yellow_trial_manager.dog_special_1);

			with (scr_battletext())
				depth = -500;
		});
		msgset_add_func(function() {
			global.typer = 6;
			msgset(0, obj_yellow_trial_manager.dog_special_2);

			with (scr_battletext())
				depth = -500;

			with (obj_bulletparent) {
				if (sprite_index == spr_dog_walk) {
					timer = 0;
					gravity_direction = 90;
					gravity = 0.5;
					snd_play(snd_rocket_long);
					scr_script_repeat(function() {
						timer++;

						if (timer == 20) {
							with (obj_yellow_trial_manager.perp_seth) {
								sprite_index = spr_seth_panic_notice;
								image_xscale *= -1;
								x += 70;
								scr_shakeobj();
							}
						}

						x += choose(-1, 1);
						y += choose(-1, 1);

						with (instance_create(x, y + 10, obj_bulletparent)) {
							depth = -540;
							sprite_index = spr_launchsmoke;
							image_xscale = 2;
							image_yscale = 2;
							image_angle = irandom(360);
							direction = 270 + random_range(-22.5, 22.5);
							speed = 3 + random(3);
							scr_lerpvar("image_alpha", 1, 0, 30);
							scr_doom(id, 30);
						}

						if (timer >= 120)
							instance_destroy();
					}, 240, 1);
				}
			}

			talked = -1;
			scr_var_delay("talked", 1, 100);
		});
		msgset_add(other.dog_special_3, perp_yellow.xstart, perp_yellow.ystart - perph(perp_yellow) - 5, 13, 50, function() {
			with (obj_battleblcon)
				depth = -500;
		});
		msgset_add(other.dog_special_4, perp_blue.xstart - 8, (perp_blue.ystart - perph(perp_blue)) + 5, 13, 50, function() {
			with (obj_battleblcon)
				depth = -500;
		});
		msgset_add_func(function() {
			with (obj_yellow_enemy)
				gain_evidence();

			global.typer = 6;
			snd_play(snd_item);
			msgset(0, obj_blue_enemy.blue_evidence_3);

			with (scr_battletext())
				depth = -500;
		});
		msgset_add_func(function() {
			with (obj_yellow_trial_manager)
				end_trial();
		});
		blue_balloon();
	}
};

right_accusation = function() {
	with (obj_yellow_enemy) {
		just_succeeded = true;
		trial_counter = scr_approach(trial_counter, 3, 1);
		fail_counter = 0;
		global.actcost[myself][1] = 100;
		justice_cost = 100;
		yellow_justice_check();
	}

	with (obj_trial_perp) {
		do_move = false;
		active = false;
		perp_reset();
	}

	switch (current_perp.perp_index) {
		case UnknownEnum.Value_0:
			right_aqua();
			break;

		case UnknownEnum.Value_1:
			right_seth();
			break;

		case UnknownEnum.Value_2:
			right_green();
			break;

		case UnknownEnum.Value_3:
			right_blue();
			break;

		case UnknownEnum.Value_4:
			wrong_yellow();
			break;

		case UnknownEnum.Value_5:
			right_flowery();
			break;
	}
};

how_close = function(arg0 = 0) {
	var perp_aqua = self.perp_aqua;
	var perp_seth = self.perp_seth;
	var perp_green = self.perp_green;
	var perp_blue = self.perp_blue;
	var perp_yellow = self.perp_yellow;
	global.typer = 6;

	switch (cstate) {
		case 0:
			msgset(0, obj_yellow_trial_manager.cstate_1);

			with (scr_battletext())
				depth = -500;

			break;

		case 1:
			msgset(0, obj_yellow_trial_manager.cstate_2);

			with (scr_battletext())
				depth = -500;

			break;

		case 2:
			msgset(0, obj_yellow_trial_manager.cstate_3);

			with (scr_battletext())
				depth = -500;

			break;
	}

	if (!obj_yellow_enemy.evidence_obtained[trial_id]) {
		with (obj_blue_enemy) {
			msgset_insert_func(function() {
				with (obj_yellow_enemy)
					gain_evidence();

				global.typer = 6;
				snd_play(snd_item);
				msgset(0, blue_evidence_3);

				with (scr_battletext())
					depth = -500;
			}, 1);
			msgset_insert(other.missing_evidence_2, perp_blue.xstart + 4, (perp_blue.ystart - perph(perp_blue)) + 20, 13, 50, function() {
				with (obj_battleblcon)
					depth = -500;
			}, 1);
			msgset_insert(other.missing_evidence_1, perp_blue.xstart + 4, (perp_blue.ystart - perph(perp_blue)) + 20, 13, 50, function() {
				with (obj_battleblcon)
					depth = -500;
			}, 1);
		}
	}
};

end_trial = function() {
	if (global.encounterno == 222) {
		audio_stop_sound(global.batmusic[3]);
		global.batmusic[3] = mus_loop_ext(global.batmusic[0], 1, 1);
	}

	scr_lerpvar("darkness", darkness, 0, 10);

	with (obj_flowery_lyrics)
		target_alpha = 1;

	with (obj_flowery_enemy) {
		with (blue_marker)
			scr_move_to_point_over_time(xstart, ystart, 8);

		with (yellow_marker)
			scr_move_to_point_over_time(xstart, ystart, 8);
	}

	with (obj_trial_perp) {
		if (perp_index != UnknownEnum.Value_3 && perp_index != UnknownEnum.Value_4 && perp_index != UnknownEnum.Value_5) {
			scr_lerpvar("image_alpha", 1, 0, 10);
			scr_lerpvar("y", y, y - 20, 10);
		}

		if (perp_index == UnknownEnum.Value_3) {
			scr_lerpvar("x", x, obj_blue_enemy.x, 10);
			scr_lerpvar("y", y, obj_blue_enemy.y, 10);
			depth = obj_blue_enemy.depth;
		}

		if (perp_index == UnknownEnum.Value_4) {
			scr_lerpvar("x", x, obj_yellow_enemy.x, 10);
			scr_lerpvar("y", y, obj_yellow_enemy.y, 10);
			depth = obj_yellow_enemy.depth;
		}

		if (perp_index == UnknownEnum.Value_5) {
			scr_lerpvar("x", x, obj_flowery_enemy.x, 10);
			scr_lerpvar("y", y, obj_flowery_enemy.y, 10);
			depth = obj_flowery_enemy.depth;
		}
	}

	with (obj_marker) {
		if (sprite_index == spr_trial_podium)
			instance_destroy();
	}

	scr_battle_sprite_reset("kris");
	scr_battle_sprite_reset("susie");
	scr_battle_sprite_reset("ralsei");
	scr_script_delayed(function() {
		with (obj_trial_perp)
			instance_destroy();

		instance_destroy();

		with (obj_blue_enemy)
			visible = true;

		with (obj_yellow_enemy)
			visible = true;

		with (obj_flowery_enemy)
			visible = true;

		with (obj_blue_enemy)
			talked = 0;

		with (obj_yellow_enemy) {
			actcon = 1;
			talked = 0;
		}

		with (obj_flowery_enemy) {
			actcon = 1;
			acting = 0;
			talked = 0;
			succeed_trial_count++;

			if (succeed_trial_count == 2)
				phase = 6;

			event_user(0);
		}
	}, 10);
};

right_seth = function() {
	var perp_aqua = self.perp_aqua;
	var perp_seth = self.perp_seth;
	var perp_green = self.perp_green;
	var perp_blue = self.perp_blue;
	var perp_yellow = self.perp_yellow;

	with (obj_writer)
		instance_destroy();

	with (obj_blue_enemy) {
		msgset_add_func(function() {
			sound_play(snd_damage);
			audio_stop_sound(global.batmusic[3]);

			with (obj_yellow_trial_manager.perp_seth) {
				sprite_index = spr_seth_panic;
				scr_shakeobj();
			}

			with (scr_fadein(30))
				image_blend = c_white;

			talked = -1;
			scr_var_delay("talked", 1, 30);
		});
		msgset_add(other.right_seth_1, perp_seth.xstart, perp_seth.ystart - perph(perp_seth) - 5, 13, 50, function() {
			with (obj_battleblcon)
				depth = -500;

			global.batmusic[3] = mus_loop_ext(global.batmusic[2], 1, 1);

			with (obj_yellow_trial_manager.perp_seth)
				sprite_index = spr_seth_surprised_look_away;
		});
		msgset_add(other.right_seth_2, perp_blue.xstart - 8, (perp_blue.ystart - perph(perp_blue)) + 5, 13, 50, function() {
			with (obj_battleblcon)
				depth = -500;
		});
		msgset_add(other.right_seth_3, perp_blue.xstart - 8, (perp_blue.ystart - perph(perp_blue)) + 5, 13, 50, function() {
			with (obj_battleblcon)
				depth = -500;
		});
		msgset_add_func(function() {
			sound_play(snd_damage);

			with (scr_fadein(45))
				image_blend = c_white;

			with (obj_yellow_trial_manager.perp_seth) {
				sprite_index = spr_seth_panic;
				scr_shakeobj();
			}

			talked = -1;
			scr_var_delay("talked", 1, 45);
		});
		msgset_add(other.right_seth_4, perp_seth.xstart, perp_seth.ystart - perph(perp_seth) - 5, 13, 50, function() {
			with (obj_battleblcon)
				depth = -500;

			with (obj_yellow_trial_manager.perp_seth)
				scr_shakeobj();
		});
		msgset_add(other.right_seth_5, perp_seth.xstart, perp_seth.ystart - perph(perp_seth) - 5, 13, 50, function() {
			with (obj_battleblcon)
				depth = -500;

			with (obj_yellow_trial_manager.perp_seth) {
				sprite_index = spr_seth_nervous;
				image_speed = 0.16666666666666666;
			}
		});
		msgset_add(other.right_seth_6, perp_seth.xstart, perp_seth.ystart - perph(perp_seth) - 5, 13, 50, function() {
			with (obj_battleblcon)
				depth = -500;
		});
		msgset_add_func(function() {
			talked = -1;
			scr_var_delay("talked", 1, 15);
		});
		msgset_add_func(function() {
			with (obj_yellow_trial_manager.perp_yellow) {
				sprite_index = spr_yellow_shoot;
				image_index = 0;
				image_speed = 0;
				sound_play(snd_boost);
				flash = 1;
				scr_lerpvar("x", x, x - 30, 10, 1, "out");
				scr_lerpvar("y", y, y + 60, 10, 1, "out");
				scr_lerpvar("xstart", xstart, xstart - 30, 10, 1, "out");
				scr_lerpvar("ystart", ystart, ystart + 60, 10, 1, "out");
			}

			talked = -1;
			scr_var_delay("talked", 1, 15);
		});
		msgset_add_func(function() {
			with (instance_create_depth(x, y, depth - 100, obj_yellow_beam)) {
				setup(obj_yellow_trial_manager.perp_yellow.x, obj_yellow_trial_manager.perp_yellow.y + 46, obj_yellow_trial_manager.perp_seth.x + 27, obj_yellow_trial_manager.perp_seth.y + 40, 12, 0, 24, 8, 8);
				other.last_beam = id;
			}

			sound_play(snd_bump);

			with (obj_yellow_trial_manager.perp_seth) {
				scr_shakeobj();
				sprite_index = spr_seth_lasso;
				image_speed = 0;
				image_index = 0;
			}

			talked = -1;
			scr_var_delay("talked", 1, 30);
		});
		msgset_add_func(function() {
			msgset(0, obj_yellow_trial_manager.right_seth_7);
			global.typer = 50;
			scr_enemyblcon(obj_yellow_trial_manager.perp_yellow.xstart, obj_yellow_trial_manager.perp_yellow.ystart - perph(obj_yellow_trial_manager.perp_yellow), 13);

			with (obj_yellow_trial_manager.perp_yellow) {
				sprite_index = spr_yellow_idle;
				image_index = 1;
			}

			with (obj_yellow_trial_manager.perp_seth)
				image_index = 1;

			with (obj_battleblcon)
				depth = -500;
		});
		msgset_add_func(function() {
			msgset(0, obj_yellow_trial_manager.right_seth_8);
			global.typer = 50;
			scr_enemyblcon(obj_yellow_trial_manager.perp_yellow.xstart, obj_yellow_trial_manager.perp_yellow.ystart - perph(obj_yellow_trial_manager.perp_yellow), 13);

			with (obj_yellow_trial_manager.perp_yellow) {
				sprite_index = spr_yellow_walk_left;
				image_index = 0;
			}

			with (obj_battleblcon)
				depth = -500;

			mus_fade(global.batmusic[3], 60);
		});
		msgset_add_func(function() {
			with (obj_yellow_trial_manager)
				end_trial();
		});
		blue_balloon();
	}
};

right_green = function() {
	var perp_aqua = self.perp_aqua;
	var perp_seth = self.perp_seth;
	var perp_green = self.perp_green;
	var perp_blue = self.perp_blue;
	var perp_yellow = self.perp_yellow;

	with (obj_writer)
		instance_destroy();

	with (obj_blue_enemy) {
		mus_fade(global.batmusic[3], 30);
		msgset_add_func(function() {
			talked = -1;
			scr_var_delay("talked", 1, 60);

			with (obj_yellow_trial_manager.perp_green) {
				sprite_index = spr_green_guilty;
				image_speed = 0.16666666666666666;
			}
		});
		msgset_add_func(function() {
			sound_play(snd_damage);

			with (obj_yellow_trial_manager.perp_green) {
				sprite_index = spr_green_shrug;
				image_speed = 0;
				image_index = 0;
				scr_shakeobj();
			}

			with (scr_fadein(30))
				image_blend = c_white;

			talked = -1;
			scr_var_delay("talked", 1, 30);
		});
		msgset_add(other.right_green_1, perp_seth.xstart, perp_seth.ystart - perph(perp_seth) - 5, 13, 50, function() {
			with (obj_battleblcon)
				depth = -500;

			audio_stop_sound(global.batmusic[3]);
			global.batmusic[3] = mus_loop_ext(global.batmusic[2], 1, 1);
		});
		msgset_add(other.right_green_2, perp_seth.xstart, perp_seth.ystart - perph(perp_seth) - 5, 13, 50, function() {
			with (obj_battleblcon)
				depth = -500;
		});
		msgset_add_func(function() {
			talked = -1;
			scr_var_delay("talked", 1, 15);
		});
		msgset_add(other.right_green_3, perp_aqua.xstart, perp_aqua.ystart - perph(perp_aqua) - 5, 13, 50, function() {
			with (obj_battleblcon)
				depth = -500;

			with (obj_writer)
				preventcskip = true;

			talked = -1;
			scr_script_delayed(function() {
				var perp_yellow = obj_yellow_trial_manager.perp_yellow;
				msgset(0, obj_yellow_trial_manager.right_green_4);
				global.typer = 50;
				scr_enemyblcon(perp_yellow.xstart, perp_yellow.ystart - perph(perp_yellow), 13);

				with (obj_writer) {
					clear_all_writers = true;
					preventcskip = false;
				}

				with (obj_battleblcon)
					depth = -500;
			}, 10);
			scr_var_delay("talked", 1, 10);
		});
		msgset_add(other.right_green_5, perp_seth.xstart, perp_seth.ystart - perph(perp_seth) - 5, 13, 50, function() {
			with (obj_battleblcon)
				depth = -500;

			with (obj_yellow_trial_manager.perp_seth) {
				sprite_index = spr_seth_upset;
				scr_shakeobj();
			}
		});
		msgset_add(other.right_green_6, perp_yellow.xstart, perp_yellow.ystart - perph(perp_yellow) - 5, 13, 50, function() {
			with (obj_battleblcon)
				depth = -500;

			with (obj_yellow_trial_manager.perp_yellow)
				sprite_index = spr_yellow_down_hatdown;

			with (obj_yellow_trial_manager.perp_seth) {
				sprite_index = spr_seth_walk_down;
				image_speed = 0;
				image_index = 0;
			}
		});
		msgset_add(other.right_green_7, perp_yellow.xstart, perp_yellow.ystart - perph(perp_yellow) - 5, 13, 50, function() {
			with (obj_battleblcon)
				depth = -500;
		});
		msgset_add_func(function() {
			with (obj_yellow_trial_manager.perp_yellow) {
				sprite_index = spr_yellow_shoot;
				image_index = 0;
				image_speed = 0;
				sound_play(snd_boost);
				flash = 1;
				scr_lerpvar("x", x, x + 30, 10, 1, "out");
				scr_lerpvar("y", y, y + 60, 10, 1, "out");
				scr_lerpvar("xstart", xstart, xstart + 30, 10, 1, "out");
				scr_lerpvar("ystart", ystart, ystart + 60, 10, 1, "out");
			}

			talked = -1;
			scr_var_delay("talked", 1, 15);
		});
		msgset_add_func(function() {
			sound_play(snd_bump);

			with (instance_create_depth(x, y, depth - 100, obj_yellow_beam)) {
				setup(obj_yellow_trial_manager.perp_yellow.x, obj_yellow_trial_manager.perp_yellow.y + 46, obj_yellow_trial_manager.perp_green.x + 31, obj_yellow_trial_manager.perp_green.y + 60, 12, 0, 24, 8, 8);
				other.last_beam = id;
			}

			with (obj_yellow_trial_manager.perp_green) {
				scr_shakeobj();
				sprite_index = spr_green_lasso;
			}

			talked = -1;
			scr_var_delay("talked", 1, 30);
		});
		msgset_add_func(function() {
			with (obj_yellow_trial_manager)
				end_trial();
		});
		blue_balloon();
	}
};

right_flowery = function() {
	var perp_flowery = self.perp_flowery;

	with (obj_writer)
		instance_destroy();

	with (obj_flowery_enemy) {
		with (obj_trial_perp) {
			testimony_y += 90;
			y += 90;

			with (obj_yellow_trial_manager)
				spotlight_offset = 0;
		}

		msgset_add_func(function() {
			snd_play(snd_damage);

			with (scr_fadein(30))
				image_blend = c_white;

			with (obj_trial_perp) {
				sprite_index = spr_flowery_deflected;
				scr_shakeobj();
			}

			snd_play_x(snd_mercyadd, 0.8, 1);
			__mercydmgwriter = instance_create(global.monsterx[myself] - 110, global.monstery[myself] + 20, obj_dmgwriter);
			__mercydmgwriter.damage = 10;
			__mercydmgwriter.type = 5;
			talked = -1;
			scr_var_delayed("talked", 0, 40);
		});
		msgset_add_func(function() {
			scr_speaker("ralsei");
			scr_anyface_next("ralsei", "R");
			msgsetloc(0, "\\ER* This MOSS was their prison food.../", "obj_yellow_trial_manager_slash_Create_0_gml_1074_0");
			msgnextloc("\\EE* Innocent people don't belong behind bars!/%", "obj_yellow_trial_manager_slash_Create_0_gml_1075_0");
			scr_battletext();
		});
		msgset_add_func(function() {
			talked = -1;
			scr_var_delayed("talked", 0, 30);
		});
		msgset_add_func(function() {
			snd_play_flowery(135);

			with (obj_trial_perp)
				sprite_index = spr_flowery_pose_point_cooler;

			scr_battle_sprite_set("kris", spr_krisb_itemready, 0.16666666666666666, true);
			scr_battle_sprite_set("susie", spr_susieb_hurt, 0.16666666666666666, true);
			scr_battle_sprite_set("ralsei", spr_ralsei_shocked_right, 0.16666666666666666, true);

			with (obj_heroparent)
				scr_shakeobj();

			with (obj_marker) {
				if (sprite_index == spr_trial_podium)
					instance_destroy();
			}

			talked = -1;
			scr_var_delayed("talked", 0, 40);
		});
		msgset_add(stringsetloc("Since when are&thieves innocent!?/%", "obj_yellow_trial_manager_slash_Create_0_gml_1102_0"), perp_flowery.x + 15, perp_flowery.y - 5, 13, 50, function() {
			with (obj_battleblcon)
				depth = -500;
		});
		msgset_add_func(function() {
			snd_play(snd_heavy_passing);

			with (instance_create(obj_trial_perp.x - 60, obj_trial_perp.y - 170, obj_bulletparent)) {
				timer = 0;
				timer2 = 0;
				depth = -550;
				sprite_index = spr_yellow_evidence;
				image_index = 13;
				image_speed = 0;
				direction = 270;
				speed = 16;
				image_xscale = 0;
				image_yscale = 8;
				scr_lerpvar("speed", 16, 0, 30, 1, "out");
				scr_lerpvar("image_xscale", 0, 2, 15);
				scr_lerpvar("image_yscale", 8, 2, 15);
				scr_script_repeat(function() {
					timer++;

					if (timer >= 30)
						timer2++;

					if (timer2)
						vspeed = sin(timer2 * 0.05) * 0.25;
				}, 99999999, 1);
			}

			with (instance_create(obj_trial_perp.x - 60, obj_trial_perp.y - 170, obj_bulletparent)) {
				timer = 0;
				timer2 = 0;
				depth = -549;
				sprite_index = spr_yellow_evidence_angled;
				image_index = 0;
				image_speed = 0;
				direction = 270;
				speed = 16;
				image_xscale = 0;
				image_yscale = 8;
				scr_lerpvar("speed", 16, 0, 30, 1, "out");
				scr_lerpvar("image_xscale", 0, 2, 15);
				scr_lerpvar("image_yscale", 8, 2, 15);
				scr_script_repeat(function() {
					timer++;

					if (timer >= 30)
						timer2++;

					if (timer2)
						vspeed = sin(timer2 * 0.05) * 0.25;
				}, 99999999, 1);
			}

			talked = -1;
			scr_var_delayed("talked", 0, 30);
		});
		msgset_add(stringsetloc("This PETAL FEATHER...&you stole it&from the shrine!/%", "obj_yellow_trial_manager_slash_Create_0_gml_1173_0"), perp_flowery.x + 15, perp_flowery.y - 15, 13, 50, function() {
			with (obj_battleblcon)
				depth = -500;
		});
		msgset_add_func(function() {
			scr_battle_sprite_set("ralsei", spr_ralsei_walk_right_worried, 0, true);
			scr_speaker("ralsei");
			scr_anyface_next("ralsei", "C");
			msgsetloc(0, "\\EC* A..^1. Aqua..^1. it was a gift!/%", "obj_yellow_trial_manager_slash_Create_0_gml_1180_0");
			scr_battletext();
		});
		msgset_add(stringsetloc("Since when was&it hers to&give away?/%", "obj_yellow_trial_manager_slash_Create_0_gml_1183_0"), perp_flowery.x + 15, perp_flowery.y - 15, 13, 50, function() {
			with (obj_trial_perp) {
				sprite_index = spr_flowery_shake_head;
				image_index = 0;
				scr_lerpvar("image_index", 0, 10, 60);
				scr_script_delayed(function() {
					with (obj_trial_perp) {
						if (sprite_index != spr_flowery_idle3) {
							sprite_index = spr_flowery_idle3;
							image_index = 0;
							image_speed = 0.16666666666666666;
						}
					}
				}, 60);
			}

			with (obj_battleblcon)
				depth = -500;
		});
		msgset_add_func(function() {
			obj_yellow_trial_manager.make_petal_storm(obj_herokris.x + 120, obj_herokris.y + 48, obj_heroralsei.depth, 12);
			obj_yellow_trial_manager.make_petal_storm(obj_herosusie.x + 120, obj_herosusie.y + 48, obj_heroralsei.depth, 12);
			obj_yellow_trial_manager.make_petal_storm(obj_heroralsei.x + 120, obj_heroralsei.y + 48, obj_heroralsei.depth, 12);
			talked = -1;
			scr_var_delayed("talked", 0, 30);
		});
		msgset_add(stringsetloc("Too bad^1! Looks&like it's back&to jail for.../%", "obj_yellow_trial_manager_slash_Create_0_gml_1224_0"), perp_flowery.x + 15, perp_flowery.y - 15, 13, 50, function() {
			with (obj_trial_perp) {
				if (sprite_index != spr_flowery_idle3) {
					sprite_index = spr_flowery_idle3;
					image_index = 0;
					image_speed = 0.16666666666666666;
				}
			}

			with (obj_bulletparent) {
				scr_lerpvar("image_alpha", 1, 0, 10);
				scr_doom(id, 10);
			}

			with (obj_battleblcon)
				depth = -500;
		});
		msgset_add_func(function() {
			scr_battle_sprite_set("ralsei", spr_ralsei_annoyed_more_right, 0.16666666666666666, true);
			scr_speaker("ralsei");
			scr_anyface_next("ralsei", "t");
			msgsetloc(0, "\\Et* I did it^1! I..^1. all of it was my idea!!/%", "obj_yellow_trial_manager_slash_Create_0_gml_1243_0");
			scr_battletext();
		});
		msgset_add_func(function() {
			with (obj_marker) {
				if (sprite_index == spr_flowery_trial_petals_placeholder)
					scr_lerpvar("y", y, obj_heroralsei.y + 48, 30, 1, "out");
			}

			with (obj_orbitparticle)
				y_target = obj_heroralsei.y + 48 + random_range(-15, 15);

			msgset(0, stringsetloc("Heh.../%", "obj_yellow_trial_manager_slash_Create_0_gml_1253_0"));
			global.typer = 50;
			scr_enemyblcon(obj_trial_perp.x + 15, obj_trial_perp.y - 15, 13);

			with (obj_battleblcon)
				depth = -500;

			talked = -1;
			scr_var_delayed("talked", 0, 30);
		});
		msgset_add_func(function() {
			scr_battle_sprite_set("ralsei", spr_ralsei_head_down_sad_right, 0.16666666666666666, true);
			scr_speaker("ralsei");
			scr_anyface_next("ralsei", "e");
			msgsetloc(0, "\\Ee* Kris^1, Susie^1, I'm sorry^1! Finish it..^1. without me!/%", "obj_yellow_trial_manager_slash_Create_0_gml_1260_0");
			scr_battletext();
		});
		msgset_add_func(function() {
			scr_script_delayed(function() {
				with (obj_battlecontroller) {
					havechar[2] = 0;
					charpos[2] = 0;

					with (obj_heroralsei) {
						ralsei_marker = instance_create_depth(x, y, depth, obj_marker);
						ralsei_marker.sprite_index = spr_ralsei_shocked_right;
						ralsei_marker.image_speed = 0.16666666666666666;
						ralsei_marker.image_xscale = image_xscale;
						ralsei_marker.image_yscale = image_yscale;
						ralsei_marker.hspeed = -20;
						instance_destroy();
					}

					with (obj_flowery_hero_flower) {
						if (hero == 3)
							hspeed = -20;
					}

					global.hp[3] = 0;
					global.acting[3] = 1;
					global.char[2] = 0;
					global.charmove[2] = 0;
					global.charauto[2] = 0;
					chartotal--;
				}

				with (obj_flowery_enemy)
					ralsei_removed = true;

				with (obj_flowery_enemy)
					remove_ralsei_con = 1;
			}, 10);

			with (obj_orbitparticle) {
				do_movement = false;
				scr_lerpvar("x_center", x_center, x_center - 300, 20);
			}

			with (obj_heroralsei) {
				scr_script_delayed(snd_play, 9, snd_grab);
				scr_script_delayed(scr_lerpvar, 9, "x", x, x - 180, 12);
				scr_script_delayed(scr_battle_sprite_set, 9, "ralsei", 1449, 0.16666666666666666, true);
			}

			talked = -1;
			scr_var_delayed("talked", 0, 30);
		});
		msgset_add(stringsetloc("..^1. not bad,&Raly.../%", "obj_yellow_trial_manager_slash_Create_0_gml_1310_0"), perp_flowery.x + 15, perp_flowery.y - 5, 13, 50, function() {
			with (obj_orbitparticle)
				instance_destroy();

			with (obj_battleblcon)
				depth = -500;
		});
		msgset_add(stringsetloc("But it didn't get&your friends any&closer to the&Dark Fountain!/%", "obj_yellow_trial_manager_slash_Create_0_gml_1318_0"), perp_flowery.x + 15, perp_flowery.y - 5, 13, 50, function() {
			with (obj_battleblcon)
				depth = -500;
		});
		msgset_add_func(function() {
			with (obj_herokris) {
				if (i_ex(obj_flowery_enemy) && i_ex(obj_flowery_enemy.krisflower))
					depth = obj_flowery_enemy.krisflower.depth - 1;
			}

			with (obj_herosusie)
				depth = 180;

			with (obj_heroralsei)
				depth = 160;

			with (yellow_marker)
				sprite_index = spr_yellow_idle;

			with (blue_marker) {
				sprite_index = spr_enemy_blue_ballet;
				image_index = 0;
				image_speed = 0.16666666666666666;
			}

			global.tempflag[70] = 1;

			with (obj_yellow_trial_manager)
				end_trial();

			with (obj_battlecontroller)
				skipsusieturn = true;

			global.faceaction[1] = 0;
			global.charaction[1] = 0;
			global.acting[1] = 0;
			global.actingsingle[1] = 0;

			with (obj_battlecontroller)
				skipralseiturn = true;

			global.faceaction[2] = 0;
			global.charaction[2] = 0;
			global.acting[2] = 0;
			global.actingsingle[2] = 0;

			with (obj_flowery_enemy) {
				global.mercymod[myself] += 10;
				mercyaddcon = 1;
			}
		});
		flowery_balloon();
	}
};

right_aqua = function() {
	var perp_aqua = self.perp_aqua;
	var perp_seth = self.perp_seth;
	var perp_green = self.perp_green;
	var perp_blue = self.perp_blue;
	var perp_yellow = self.perp_yellow;

	with (obj_writer)
		instance_destroy();

	audio_stop_sound(global.batmusic[3]);

	with (obj_blue_enemy) {
		msgset_add_func(function() {
			talked = -1;
			scr_var_delay("talked", 1, 15);
		});
		msgset_add(other.right_aqua_1, perp_aqua.xstart, perp_aqua.ystart - perph(perp_aqua) - 5, 13, 50, function() {
			with (obj_battleblcon)
				depth = -500;
		});
		msgset_add(other.right_aqua_2, perp_blue.xstart, (perp_blue.ystart - perph(perp_blue)) + 5, 13, 50, function() {
			with (obj_battleblcon)
				depth = -500;
		});
		msgset_add(other.right_aqua_3, perp_blue.xstart, (perp_blue.ystart - perph(perp_blue)) + 5, 13, 50, function() {
			with (obj_battleblcon)
				depth = -500;
		});
		msgset_add_func(function() {
			sound_play(snd_damage);
			global.batmusic[3] = mus_loop_ext(global.batmusic[2], 1, 1);

			with (scr_fadein(30))
				image_blend = c_white;

			with (obj_yellow_trial_manager.perp_aqua) {
				sprite_index = spr_aqua_laugh;
				image_index = 0;
				image_speed = 0;
				scr_shakeobj();
			}

			talked = -1;
			scr_var_delay("talked", 1, 30);
		});
		msgset_add(other.right_aqua_4, perp_aqua.xstart, perp_aqua.ystart - perph(perp_aqua) - 5, 13, 50, function() {
			with (obj_battleblcon)
				depth = -500;
		});
		msgset_add(other.right_aqua_5, perp_aqua.xstart, perp_aqua.ystart - perph(perp_aqua) - 5, 13, 50, function() {
			with (obj_battleblcon)
				depth = -500;
		});
		msgset_add(other.right_aqua_6, perp_yellow.xstart, perp_yellow.ystart - perph(perp_yellow) - 5, 13, 50, function() {
			with (obj_battleblcon)
				depth = -500;
		});
		msgset_add(other.right_aqua_7, perp_aqua.xstart, perp_aqua.ystart - perph(perp_aqua) - 5, 13, 50, function() {
			with (obj_battleblcon)
				depth = -500;
		});
		msgset_add_func(function() {
			with (obj_yellow_trial_manager.perp_yellow) {
				sprite_index = spr_yellow_shoot;
				image_index = 0;
				image_speed = 0;
				sound_play(snd_boost);
				flash = 1;
				scr_lerpvar("x", x, x - 30, 10, 1, "out");
				scr_lerpvar("y", y, y + 60, 10, 1, "out");
				scr_lerpvar("xstart", xstart, xstart - 30, 10, 1, "out");
				scr_lerpvar("ystart", ystart, ystart + 60, 10, 1, "out");
			}

			talked = -1;
			scr_var_delay("talked", 1, 15);
		});
		msgset_add_func(function() {
			sound_play(snd_bump);

			with (instance_create_depth(x, y, depth - 100, obj_yellow_beam)) {
				setup(obj_yellow_trial_manager.perp_yellow.x, obj_yellow_trial_manager.perp_yellow.y + 46, obj_yellow_trial_manager.perp_aqua.x + 23, obj_yellow_trial_manager.perp_aqua.y + 40, 12, 0, 24, 8, 8);
				other.last_beam = id;
			}

			with (obj_yellow_trial_manager.perp_aqua) {
				scr_shakeobj();
				sprite_index = spr_aqua_lasso;
			}

			talked = -1;
			scr_var_delay("talked", 1, 30);
		});
		msgset_add_func(function() {
			with (obj_yellow_trial_manager)
				end_trial();
		});
		blue_balloon();
	}
};

right_blue = function() {
	var perp_aqua = self.perp_aqua;
	var perp_seth = self.perp_seth;
	var perp_green = self.perp_green;
	var perp_blue = self.perp_blue;
	var perp_yellow = self.perp_yellow;

	with (obj_writer)
		instance_destroy();

	with (obj_yellow_trial_manager.perp_yellow) {
		x = (camerax() + (camerawidth() * 0.5) + 50) - 50;
		y = cameray() + (cameraheight() * 0.5);
		xstart = x;
		ystart = y;
		var w = (sprite_get_width(sprite_index) - sprite_get_xoffset(sprite_index)) * 2;
		var h = (sprite_get_height(sprite_index) - sprite_get_yoffset(sprite_index)) * 2;
		x -= (w * 0.5);
		y -= h;
		anchor_x = x;
		anchor_y = y;
	}

	with (obj_yellow_trial_manager.perp_blue) {
		x = camerax() + (camerawidth() * 0.5) + 50 + 50;
		y = cameray() + (cameraheight() * 0.5);
		xstart = x;
		ystart = y;
		var w = (sprite_get_width(sprite_index) - sprite_get_xoffset(sprite_index)) * 2;
		var h = (sprite_get_height(sprite_index) - sprite_get_yoffset(sprite_index)) * 2;
		x -= (w * 0.5);
		y -= h;
		anchor_x = x;
		anchor_y = y;
	}

	with (obj_blue_enemy) {
		msgset_add_func(function() {
			talked = -1;
			scr_var_delay("talked", 1, 60);
			snd_volume(global.batmusic[3], 0, 60);
			scr_script_delayed(snd_play_x, 10, 537, 0.8, 1);
			scr_script_delayed(snd_play_x, 20, 537, 0.6, 1);
			scr_script_delayed(snd_play_x, 30, 537, 0.4, 1);
			scr_script_delayed(snd_play_x, 40, 537, 0.2, 1);

			with (obj_trial_perp) {
				if (perp_index != UnknownEnum.Value_3 && perp_index != UnknownEnum.Value_4)
					visible = false;
			}

			with (obj_yellow_trial_manager.perp_blue) {
				sprite_index = spr_blue_unhappy_shock;
				y -= 4;
			}

			with (scr_fadein(60)) {
				image_blend = c_white;
				depth = -1000;
			}
		});
		msgset_add(other.right_blue_1, perp_yellow.xstart, perp_yellow.ystart - perph(perp_yellow) - 5, 13, 50, function() {
			with (obj_battleblcon)
				depth = -500;

			with (obj_yellow_trial_manager.perp_yellow)
				sprite_index = spr_yellow_hat_down;

			audio_stop_sound(global.batmusic[3]);
		});
		msgset_add(other.right_blue_2, perp_yellow.xstart, perp_yellow.ystart - perph(perp_yellow) - 5, 13, 50, function() {
			with (obj_battleblcon)
				depth = -500;

			with (obj_yellow_trial_manager.perp_yellow) {
				sprite_index = spr_yellow_point_left;
				x -= 34;
			}
		});
		msgset_add(other.right_blue_3, perp_yellow.xstart, perp_yellow.ystart - perph(perp_yellow) - 5, 13, 50, function() {
			with (obj_battleblcon)
				depth = -500;
		});
		msgset_add(other.right_blue_4, perp_blue.xstart, (perp_blue.ystart - perph(perp_blue)) + 5, 13, 50, function() {
			with (obj_battleblcon)
				depth = -500;

			with (obj_yellow_trial_manager.perp_blue) {
				sprite_index = spr_blue_turn_head_concerned;
				x += 12;
			}
		});
		msgset_add(other.right_blue_5, perp_yellow.xstart, perp_yellow.ystart - perph(perp_yellow) - 5, 13, 50, function() {
			with (obj_battleblcon)
				depth = -500;

			with (obj_yellow_trial_manager.perp_yellow) {
				sprite_index = spr_yellow_quarter_right;
				x += 34;
			}
		});
		msgset_add(other.right_blue_6, perp_blue.xstart, (perp_blue.ystart - perph(perp_blue)) + 5, 13, 50, function() {
			with (obj_battleblcon)
				depth = -500;
		});
		msgset_add(other.right_blue_7, perp_blue.xstart, (perp_blue.ystart - perph(perp_blue)) + 5, 13, 50, function() {
			with (obj_battleblcon)
				depth = -500;
		});
		msgset_add_func(function() {
			talked = -1;
			scr_var_delay("talked", 1, 40);
		});
		msgset_add(other.right_blue_8, perp_yellow.xstart, perp_yellow.ystart - perph(perp_yellow) - 5, 13, 50, function() {
			with (obj_battleblcon)
				depth = -500;

			with (obj_yellow_trial_manager.perp_yellow) {
				sprite_index = spr_yellow_shock;
				scr_shakeobj();
			}
		});
		msgset_add_func(function() {
			sound_play(snd_damage);

			with (obj_yellow_trial_manager.perp_yellow)
				scr_shakeobj();

			with (scr_fadein(30))
				image_blend = c_white;

			talked = -1;
			scr_var_delay("talked", 1, 40);
		});
		msgset_add_func(function() {
			sound_play(snd_damage);

			with (obj_yellow_trial_manager.perp_yellow)
				scr_shakeobj();

			with (scr_fadein(30))
				image_blend = c_white;

			talked = -1;
			scr_var_delay("talked", 1, 20);
		});
		msgset_add_func(function() {
			with (instance_create(0, 0, obj_marker)) {
				sound_play(snd_damage);
				scr_script_delayed(function() {
					sound_play(snd_damage, 0.5);
				}, 10);
				scr_script_delayed(function() {
					sound_play(snd_damage, 0.25);
				}, 20);
				scr_script_delayed(function() {
					sound_play(snd_damage, 0.1);
				}, 30);
				scr_doom(id, 31);
			}

			with (obj_yellow_trial_manager.perp_yellow)
				scr_shakeobj();

			with (scr_fadein(60)) {
				depth = -1000;
				image_blend = c_white;
				fadespeed = 0;
			}

			talked = -1;
			scr_var_delay("talked", 1, 15);

			with (obj_heroparent)
				state = 0;

			with (obj_marker) {
				if (sprite_index == spr_trial_podium)
					instance_destroy();
			}

			with (obj_trial_perp)
				instance_destroy();

			with (obj_yellow_trial_manager)
				instance_destroy();

			snd_free(global.batmusic[0]);
			snd_free(global.batmusic[1]);
			snd_free(global.batmusic[2]);

			with (obj_heroparent)
				state = 0;

			with (obj_battlecontroller)
				skipvictory = 2;

			scr_wincombat();
		});
		blue_balloon();
	}
};

wrong_flowery = function() {
	var perp_flowery = self.perp_flowery;

	with (obj_writer)
		instance_destroy();

	ds_list_delete(evidence_list, evidence_counter);
	evidence_counter = 0;

	with (obj_flowery_enemy) {
		with (obj_trial_perp) {
			testimony_y += 90;
			y += 90;

			with (obj_yellow_trial_manager)
				spotlight_offset = 0;
		}

		msgset_add(stringsetloc("I've never seen&seen this object&in my life.../%", "obj_yellow_trial_manager_slash_Create_0_gml_1628_0"), perp_flowery.x + 15, perp_flowery.y - 5, 13, 50, function() {
			with (obj_battleblcon)
				depth = -500;
		});
		msgset_add_func(function() {
			with (instance_create(obj_herokris.x, obj_herokris.y + 8, obj_marker)) {
				depth = obj_herokris.depth - 1;
				sprite_index = spr_trial_thorns;
				image_speed = 0;
				scr_lerpvar("image_index", 0, 3, 15);
				scr_script_repeat(function() {
					y = obj_herokris.y + 8;
				});
				scr_darksize();
				scr_doom(id, 24);
			}

			with (instance_create(obj_herosusie.x + 10, obj_herosusie.y + 8 + 8, obj_marker)) {
				depth = obj_herosusie.depth - 1;
				sprite_index = spr_trial_thorns;
				image_speed = 0;
				scr_lerpvar("image_index", 0, 3, 15);
				scr_script_repeat(function() {
					y = obj_herosusie.y + 16;
				});
				scr_darksize();
				scr_doom(id, 25);
			}

			with (instance_create(obj_heroralsei.x + 8, obj_heroralsei.y + 18 + 8, obj_marker)) {
				depth = obj_heroralsei.depth - 1;
				sprite_index = spr_trial_thorns;
				image_speed = 0;
				scr_lerpvar("image_index", 0, 3, 15);
				scr_script_repeat(function() {
					y = obj_heroralsei.y + 27;
				});
				scr_darksize();
				scr_doom(id, 25);
			}

			global.inv = -1;
			snd_play(snd_hurt1);
			scr_damage_all(60, false);

			with (obj_dmgwriter)
				depth = -520;

			with (obj_heroparent)
				scr_shakeobj();

			talked = -1;
			scr_var_delayed("talked", 0, 40);
		});
		msgset_add_func(function() {
			scr_speaker("ralsei");
			scr_anyface_next("ralsei", "R");
			msgsetloc(0, "\\ER* Th..^1. then...!/%", "obj_yellow_trial_manager_slash_Create_0_gml_1649_0");
			scr_battletext();

			with (obj_writer)
				depth = -500;

			with (obj_face)
				depth = -500;
		});
		msgset_add_func(function() {
			with (obj_trial_perp) {
				testimony_y -= 90;
				y -= 90;

				with (obj_yellow_trial_manager)
					spotlight_offset = -90;
			}

			with (obj_yellow_trial_manager) {
				can_control = true;
				evidence_mode = true;
			}
		});
		flowery_balloon();
	}
};

wrong_aqua = function() {
	var perp_aqua = self.perp_aqua;
	var perp_seth = self.perp_seth;
	var perp_green = self.perp_green;
	var perp_blue = self.perp_blue;
	var perp_yellow = self.perp_yellow;

	with (obj_writer)
		instance_destroy();

	with (obj_blue_enemy) {
		msgset_add(other.wrong_aqua_1, perp_seth.xstart, (perp_seth.ystart - perph(perp_seth) - 5) + 80, 16, 50, function() {
			var perp_aqua = obj_yellow_trial_manager.perp_aqua;
			var perp_seth = obj_yellow_trial_manager.perp_seth;
			var perp_green = obj_yellow_trial_manager.perp_green;
			var perp_blue = obj_yellow_trial_manager.perp_blue;
			var perp_yellow = obj_yellow_trial_manager.perp_yellow;

			with (perp_aqua) {
				sprite_index = spr_aqua_laugh;
				image_speed = 0.16666666666666666;
				image_index = 0;
			}

			global.typer = 50;
			msgset(0, obj_yellow_trial_manager.wrong_aqua_2);
			scr_enemyblcon(perp_aqua.xstart, perp_aqua.ystart - perph(perp_aqua), 13);
			global.typer = 50;
			msgset(0, obj_yellow_trial_manager.wrong_aqua_3);
			scr_enemyblcon(perp_yellow.xstart, (perp_yellow.ystart - perph(perp_yellow)) + 80, 16);
			global.typer = 50;
			msgset(0, obj_yellow_trial_manager.wrong_aqua_4);
			scr_enemyblcon(perp_blue.xstart, (perp_blue.ystart - perph(perp_blue)) + 10, 13);

			with (obj_writer)
				clear_all_writers = true;

			with (obj_battleblcon)
				depth = -500;
		});
		msgset_add_func(function() {
			with (obj_yellow_trial_manager)
				how_close();
		});
		msgset_add_func(function() {
			with (obj_yellow_trial_manager)
				end_trial();
		});
		blue_balloon();
	}
};

aqua_special_wrong_1 = function() {
	var perp_aqua = self.perp_aqua;
	var perp_seth = self.perp_seth;
	var perp_green = self.perp_green;
	var perp_blue = self.perp_blue;
	var perp_yellow = self.perp_yellow;

	with (obj_writer)
		instance_destroy();

	with (obj_blue_enemy) {
		msgset_add(other.aqua_special_1, perp_aqua.xstart, perp_aqua.ystart - perph(perp_aqua), 13, 50, function() {
			with (obj_battleblcon)
				depth = -500;
		});
		msgset_add(other.aqua_special_2, perp_yellow.xstart, perp_yellow.ystart - perph(perp_yellow) - 5, 13, 50, function() {
			with (obj_battleblcon)
				depth = -500;

			with (obj_yellow_trial_manager.perp_yellow)
				sprite_index = spr_yellow_down_hatdown;
		});
		msgset_add(other.aqua_special_3, perp_blue.xstart - 8, (perp_blue.ystart - perph(perp_blue)) + 5, 13, 50, function() {
			with (obj_battleblcon)
				depth = -500;

			with (obj_yellow_trial_manager.perp_yellow)
				sprite_index = spr_yellow_walk_down;
		});
		msgset_add(other.aqua_special_4, perp_blue.xstart - 8, (perp_blue.ystart - perph(perp_blue)) + 5, 13, 50, function() {
			with (obj_battleblcon)
				depth = -500;
		});
		msgset_add(other.aqua_special_5, perp_seth.xstart, perp_seth.ystart - perph(perp_seth) - 5, 13, 50, function() {
			with (obj_battleblcon)
				depth = -500;
		});
		msgset_add_func(function() {
			with (obj_yellow_trial_manager)
				how_close();
		});
		msgset_add_func(function() {
			with (obj_yellow_trial_manager)
				end_trial();
		});
		blue_balloon();
	}
};

aqua_special_wrong_2 = function() {
	var perp_aqua = self.perp_aqua;
	var perp_seth = self.perp_seth;
	var perp_green = self.perp_green;
	var perp_blue = self.perp_blue;
	var perp_yellow = self.perp_yellow;

	with (obj_writer)
		instance_destroy();

	with (obj_blue_enemy) {
		msgset_add(other.aqua_special_2_1, perp_aqua.xstart, perp_aqua.ystart - perph(perp_aqua), 13, 50, function() {
			with (obj_battleblcon)
				depth = -500;
		});
		msgset_add_func(function() {
			with (obj_yellow_trial_manager)
				how_close();
		});
		msgset_add_func(function() {
			with (obj_yellow_trial_manager)
				end_trial();
		});
		blue_balloon();
	}
};

aqua_special_scissors_1 = function() {
	var perp_aqua = self.perp_aqua;
	var perp_seth = self.perp_seth;
	var perp_green = self.perp_green;
	var perp_blue = self.perp_blue;
	var perp_yellow = self.perp_yellow;

	with (obj_writer)
		instance_destroy();

	with (obj_blue_enemy) {
		msgset_add(other.aqua_scissors_1, perp_aqua.xstart, perp_aqua.ystart - perph(perp_aqua), 13, 50, function() {
			with (obj_battleblcon)
				depth = -500;
		});
		msgset_add(other.aqua_scissors_2, perp_seth.xstart, perp_seth.ystart - perph(perp_seth) - 5, 13, 50, function() {
			with (obj_battleblcon)
				depth = -500;
		});
		msgset_add(other.aqua_scissors_3, perp_aqua.xstart, perp_aqua.ystart - perph(perp_aqua), 13, 50, function() {
			with (obj_battleblcon)
				depth = -500;
		});
		msgset_add(other.aqua_scissors_4, perp_seth.xstart, perp_seth.ystart - perph(perp_seth) - 5, 13, 50, function() {
			with (obj_battleblcon)
				depth = -500;
		});
		msgset_add(other.aqua_scissors_5, perp_seth.xstart, perp_seth.ystart - perph(perp_seth) - 5, 13, 50, function() {
			with (obj_battleblcon)
				depth = -500;
		});
		msgset_add_func(function() {
			with (obj_yellow_trial_manager)
				how_close();
		});
		msgset_add_func(function() {
			with (obj_yellow_trial_manager)
				end_trial();
		});
		blue_balloon();
	}
};

aqua_special_scissors_2 = function() {
	var perp_aqua = self.perp_aqua;
	var perp_seth = self.perp_seth;
	var perp_green = self.perp_green;
	var perp_blue = self.perp_blue;
	var perp_yellow = self.perp_yellow;

	with (obj_writer)
		instance_destroy();

	with (obj_blue_enemy) {
		msgset_add(other.aqua_scissors_2_1, perp_aqua.xstart, perp_aqua.ystart - perph(perp_aqua), 13, 50, function() {
			with (obj_battleblcon)
				depth = -500;
		});
		msgset_add(other.aqua_scissors_2_2, perp_seth.xstart, perp_seth.ystart - perph(perp_seth) - 5, 13, 50, function() {
			with (obj_battleblcon)
				depth = -500;
		});
		msgset_add_func(function() {
			with (obj_yellow_trial_manager)
				how_close();
		});
		msgset_add_func(function() {
			with (obj_yellow_trial_manager)
				end_trial();
		});
		blue_balloon();
	}
};

wrong_seth = function() {
	var perp_aqua = self.perp_aqua;
	var perp_seth = self.perp_seth;
	var perp_green = self.perp_green;
	var perp_blue = self.perp_blue;
	var perp_yellow = self.perp_yellow;

	with (obj_writer)
		instance_destroy();

	with (obj_blue_enemy) {
		with (obj_battleblcon)
			depth = -500;

		with (obj_yellow_trial_manager.perp_seth) {
			sprite_index = spr_seth_upset;
			scr_shakeobj();
		}

		global.typer = 50;
		msgset(0, obj_yellow_trial_manager.wrong_seth_1);
		scr_enemyblcon(perp_seth.xstart, (perp_seth.ystart - perph(perp_seth)) + 95, 16);
		global.typer = 50;
		msgset(0, obj_yellow_trial_manager.wrong_seth_2);
		scr_enemyblcon(perp_aqua.xstart, perp_aqua.ystart - perph(perp_aqua), 13);
		global.typer = 50;
		msgset(0, obj_yellow_trial_manager.wrong_seth_3);
		scr_enemyblcon(perp_yellow.xstart, (perp_yellow.ystart - perph(perp_yellow)) + 80, 16);
		global.typer = 50;
		msgset(0, obj_yellow_trial_manager.wrong_seth_4);
		scr_enemyblcon(perp_blue.xstart, (perp_blue.ystart - perph(perp_blue)) + 10, 13);

		with (obj_writer)
			clear_all_writers = true;

		with (obj_battleblcon)
			depth = -500;

		msgset_add_func(function() {
			talked = -1;
			scr_var_delay("talked", 1, 1);
		});
		msgset_add_func(function() {
			with (obj_yellow_trial_manager)
				how_close();
		});
		msgset_add_func(function() {
			with (obj_yellow_trial_manager)
				end_trial();
		});
		blue_balloon();
	}
};

seth_special_1 = function() {
	var perp_aqua = self.perp_aqua;
	var perp_seth = self.perp_seth;
	var perp_green = self.perp_green;
	var perp_blue = self.perp_blue;
	var perp_yellow = self.perp_yellow;

	with (obj_writer)
		instance_destroy();

	with (obj_blue_enemy) {
		msgset_add(other.seth_special_2_1, perp_seth.xstart, perp_seth.ystart - perph(perp_seth) - 5, 13, 50, function() {
			with (obj_battleblcon)
				depth = -500;

			with (obj_yellow_trial_manager.perp_seth) {
				sprite_index = spr_seth_upset;
				scr_shakeobj();
			}
		});
		msgset_add(other.seth_special_2_2, perp_seth.xstart, perp_seth.ystart - perph(perp_seth) - 5, 13, 50, function() {
			with (obj_battleblcon)
				depth = -500;
		});
		msgset_add(other.seth_special_2_3, perp_seth.xstart, perp_seth.ystart - perph(perp_seth) - 5, 13, 50, function() {
			with (obj_battleblcon)
				depth = -500;

			with (obj_yellow_trial_manager.perp_seth)
				sprite_index = spr_seth_nervous;
		});
		msgset_add_func(function() {
			with (obj_yellow_trial_manager)
				how_close();
		});
		msgset_add_func(function() {
			with (obj_yellow_trial_manager)
				end_trial();
		});
		blue_balloon();
	}
};

seth_special_2 = function() {
	var perp_aqua = self.perp_aqua;
	var perp_seth = self.perp_seth;
	var perp_green = self.perp_green;
	var perp_blue = self.perp_blue;
	var perp_yellow = self.perp_yellow;

	with (obj_writer)
		instance_destroy();

	with (obj_blue_enemy) {
		msgset_add(other.seth_special_1_1, perp_seth.xstart, perp_seth.ystart - perph(perp_seth) - 5, 13, 50, function() {
			with (obj_battleblcon)
				depth = -500;
		});
		msgset_add(other.seth_special_1_2, perp_seth.xstart, perp_seth.ystart - perph(perp_seth) - 5, 13, 50, function() {
			with (obj_battleblcon)
				depth = -500;

			with (obj_yellow_trial_manager.perp_seth)
				sprite_index = spr_seth_nervous;
		});
		msgset_add_func(function() {
			with (obj_yellow_trial_manager)
				how_close();
		});
		msgset_add_func(function() {
			with (obj_yellow_trial_manager)
				end_trial();
		});
		blue_balloon();
	}
};

wrong_green = function() {
	with (obj_writer)
		instance_destroy();

	with (obj_blue_enemy) {
		var perp_aqua = obj_yellow_trial_manager.perp_aqua;
		var perp_seth = obj_yellow_trial_manager.perp_seth;
		var perp_green = obj_yellow_trial_manager.perp_green;
		var perp_blue = obj_yellow_trial_manager.perp_blue;
		var perp_yellow = obj_yellow_trial_manager.perp_yellow;
		msgset_add_func(function() {
			talked = -1;
			scr_var_delay("talked", 1, 30);

			with (obj_yellow_trial_manager.perp_green)
				sprite_index = spr_enemy_green_sad;
		});
		msgset_add_func(function() {
			var perp_aqua = obj_yellow_trial_manager.perp_aqua;
			var perp_seth = obj_yellow_trial_manager.perp_seth;
			var perp_green = obj_yellow_trial_manager.perp_green;
			var perp_blue = obj_yellow_trial_manager.perp_blue;
			var perp_yellow = obj_yellow_trial_manager.perp_yellow;
			snd_play(snd_whack_absurdlyloud, 0.5, 0.75);
			scr_script_delayed(snd_play, 10, 6, 0.25, 0.75);
			scr_script_delayed(snd_play, 20, 6, 0.125, 0.75);

			with (perp_green) {
				sprite_index = spr_enemy_green_behind_shadow;
				x += 6;
				y += 4;
			}

			global.typer = 50;
			msgset(0, obj_yellow_trial_manager.wrong_green_1);
			scr_enemyblcon(perp_seth.xstart, (perp_seth.ystart - perph(perp_seth)) + 75, 16);
			global.typer = 50;
			msgset(0, obj_yellow_trial_manager.wrong_green_2);
			scr_enemyblcon(perp_aqua.xstart, perp_aqua.ystart - perph(perp_aqua), 13);
			global.typer = 50;
			msgset(0, obj_yellow_trial_manager.wrong_green_3);
			scr_enemyblcon(perp_yellow.xstart, perp_yellow.ystart - perph(perp_yellow) - 10, 13);
			global.typer = 50;
			msgset(0, obj_yellow_trial_manager.wrong_green_4);
			scr_enemyblcon(perp_blue.xstart, (perp_blue.ystart - perph(perp_blue)) + 100, 16);

			with (obj_writer)
				clear_all_writers = true;

			with (obj_battleblcon)
				depth = -500;
		});
		msgset_add_func(function() {
			talked = -1;
			scr_var_delay("talked", 1, 1);
		});
		msgset_add_func(function() {
			with (obj_yellow_trial_manager)
				how_close();
		});
		msgset_add_func(function() {
			with (obj_yellow_trial_manager)
				end_trial();
		});
		blue_balloon();
	}
};

green_special = function() {
	with (obj_writer)
		instance_destroy();

	with (obj_blue_enemy) {
		var perp_aqua = obj_yellow_trial_manager.perp_aqua;
		var perp_seth = obj_yellow_trial_manager.perp_seth;
		var perp_green = obj_yellow_trial_manager.perp_green;
		var perp_blue = obj_yellow_trial_manager.perp_blue;
		var perp_yellow = obj_yellow_trial_manager.perp_yellow;
		msgset_add_func(function() {
			talked = -1;
			scr_var_delay("talked", 1, 60);

			with (obj_yellow_trial_manager.perp_green) {
				sprite_index = spr_green_guilty;
				image_speed = 0.16666666666666666;
			}
		});
		msgset_add_func(function() {
			with (obj_yellow_trial_manager.perp_green) {
				sprite_index = spr_green_shrug;
				image_speed = 0;
				image_index = 0;
				scr_shakeobj();
			}

			talked = -1;
			scr_var_delay("talked", 1, 30);
		});
		msgset_add(other.green_special_1, perp_seth.xstart, perp_seth.ystart - perph(perp_seth) - 5, 13, 50, function() {
			with (obj_battleblcon)
				depth = -500;
		});
		msgset_add("/%", -99999, -99999, 0, 36, function() {
			with (obj_yellow_trial_manager.perp_green) {
				sprite_index = spr_green_sign_big;

				if (global.lang == "ja")
					sprite_index = spr_green_sign_big_jp;

				image_index = 1;
				image_speed = 0;
				depth -= 5;
			}

			talked = -1;
			scr_var_delay("talked", 1, 45);
		});
		msgset_add(other.green_special_2, perp_aqua.xstart, perp_aqua.ystart - perph(perp_aqua), 13, 50, function() {
			with (obj_battleblcon)
				depth = -500;

			with (obj_yellow_trial_manager.perp_green) {
				sprite_index = spr_enemy_green_walk;
				image_index = 0;
				image_speed = 0;
				depth += 5;
			}
		});
		msgset_add_func(function() {
			talked = -1;
			scr_var_delay("talked", 1, 1);
		});
		msgset_add_func(function() {
			with (obj_yellow_trial_manager)
				how_close();
		});
		msgset_add_func(function() {
			with (obj_yellow_trial_manager)
				end_trial();
		});
		blue_balloon();
	}
};

wrong_blue = function() {
	var perp_aqua = self.perp_aqua;
	var perp_seth = self.perp_seth;
	var perp_green = self.perp_green;
	var perp_blue = self.perp_blue;
	var perp_yellow = self.perp_yellow;

	with (obj_writer)
		instance_destroy();

	with (obj_blue_enemy) {
		with (perp_blue)
			sprite_index = spr_enemy_blue_ohno;

		global.typer = 50;
		msgset(0, obj_yellow_trial_manager.wrong_blue_1);
		scr_enemyblcon(perp_seth.xstart, (perp_seth.ystart - perph(perp_seth)) + 75, 16);
		global.typer = 50;
		msgset(0, obj_yellow_trial_manager.wrong_blue_2);
		scr_enemyblcon(perp_aqua.xstart, perp_aqua.ystart - perph(perp_aqua), 13);
		global.typer = 50;
		msgset(0, obj_yellow_trial_manager.wrong_blue_3);
		scr_enemyblcon(perp_yellow.xstart, perp_yellow.ystart - perph(perp_yellow), 13);
		global.typer = 50;
		msgset(0, obj_yellow_trial_manager.wrong_blue_4);
		scr_enemyblcon(perp_blue.xstart, (perp_blue.ystart - perph(perp_blue)) + 120, 16);

		with (obj_writer)
			clear_all_writers = true;

		with (obj_battleblcon)
			depth = -500;

		msgset_add_func(function() {
			talked = -1;
			scr_var_delay("talked", 1, 1);
		});
		msgset_add_func(function() {
			with (obj_yellow_trial_manager)
				how_close();
		});
		msgset_add_func(function() {
			with (obj_yellow_trial_manager)
				end_trial();
		});
		blue_balloon();
	}
};

blue_special = function() {
	var perp_aqua = self.perp_aqua;
	var perp_seth = self.perp_seth;
	var perp_green = self.perp_green;
	var perp_blue = self.perp_blue;
	var perp_yellow = self.perp_yellow;

	with (obj_writer)
		instance_destroy();

	with (obj_blue_enemy) {
		msgset_add(other.blue_special_1, perp_blue.xstart + 4, (perp_blue.ystart - perph(perp_blue)) + 20, 13, 50, function() {
			with (obj_battleblcon)
				depth = -500;

			with (obj_yellow_trial_manager.perp_blue) {
				sprite_index = spr_blue_poses_unhappy;
				image_index = 2;
				image_speed = 0;
			}
		});
		msgset_add_func(function() {
			with (obj_yellow_trial_manager)
				how_close();
		});
		msgset_add_func(function() {
			with (obj_yellow_trial_manager)
				end_trial();
		});
		blue_balloon();
	}
};

wrong_yellow = function() {
	var perp_aqua = self.perp_aqua;
	var perp_seth = self.perp_seth;
	var perp_green = self.perp_green;
	var perp_blue = self.perp_blue;
	var perp_yellow = self.perp_yellow;

	with (obj_writer)
		instance_destroy();

	with (perp_yellow) {
		sprite_index = spr_yellow_dumbfounded;
		x -= 8;
		scr_shakeobj();
	}

	with (obj_blue_enemy) {
		global.typer = 50;
		msgset(0, obj_yellow_trial_manager.wrong_yellow_1);
		scr_enemyblcon(perp_seth.xstart, perp_seth.ystart - perph(perp_seth) - 15, 13);
		global.typer = 50;
		msgset(0, obj_yellow_trial_manager.wrong_yellow_2);
		scr_enemyblcon(perp_aqua.xstart, (perp_aqua.ystart - perph(perp_aqua)) + 75, 16);
		global.typer = 50;
		msgset(0, obj_yellow_trial_manager.wrong_yellow_3);
		scr_enemyblcon(perp_yellow.xstart, (perp_yellow.ystart - perph(perp_yellow)) + 110, 16);
		global.typer = 50;
		msgset(0, obj_yellow_trial_manager.wrong_yellow_4);
		scr_enemyblcon(perp_blue.xstart, (perp_blue.ystart - perph(perp_blue)) + 10, 13);

		with (obj_writer)
			clear_all_writers = true;

		with (obj_battleblcon)
			depth = -500;

		msgset_add_func(function() {
			talked = -1;
			scr_var_delay("talked", 1, 1);
		});
		msgset_add_func(function() {
			with (obj_yellow_trial_manager)
				how_close();
		});
		msgset_add_func(function() {
			with (obj_yellow_trial_manager)
				end_trial();
		});
		blue_balloon();
	}
};

yellow_special = function() {
	var perp_aqua = self.perp_aqua;
	var perp_seth = self.perp_seth;
	var perp_green = self.perp_green;
	var perp_blue = self.perp_blue;
	var perp_yellow = self.perp_yellow;

	with (obj_writer)
		instance_destroy();

	with (perp_yellow) {
		sprite_index = spr_yellow_dumbfounded;
		x -= 8;
		scr_shakeobj();
	}

	with (obj_blue_enemy) {
		msgset_add(other.yellow_special_1, perp_yellow.xstart, perp_yellow.ystart - perph(perp_yellow) - 5, 13, 50, function() {
			with (obj_battleblcon)
				depth = -500;
		});
		msgset_add(other.yellow_special_2, perp_yellow.xstart, perp_yellow.ystart - perph(perp_yellow) - 5, 13, 50, function() {
			with (obj_battleblcon)
				depth = -500;
		});
		msgset_add(other.yellow_special_3, perp_yellow.xstart, perp_yellow.ystart - perph(perp_yellow) - 5, 13, 50, function() {
			with (obj_battleblcon)
				depth = -500;
		});
		msgset_add(other.yellow_special_4, perp_yellow.xstart, perp_yellow.ystart - perph(perp_yellow) - 5, 13, 50, function() {
			with (obj_battleblcon)
				depth = -500;
		});
		msgset_add(other.yellow_special_5, perp_blue.xstart - 8, (perp_blue.ystart - perph(perp_blue)) + 5, 13, 50, function() {
			with (obj_battleblcon)
				depth = -500;
		});
		msgset_add(other.yellow_special_6, perp_yellow.xstart, perp_yellow.ystart - perph(perp_yellow) - 5, 13, 50, function() {
			with (obj_battleblcon)
				depth = -500;

			with (obj_yellow_trial_manager.perp_yellow) {
				x += 8;
				sprite_index = spr_yellow_scratchinghead;
				image_index = 0;
				image_speed = 0;
			}
		});
		msgset_add(other.yellow_special_7, perp_yellow.xstart, perp_yellow.ystart - perph(perp_yellow) - 5, 13, 50, function() {
			with (obj_battleblcon)
				depth = -500;
		});
		msgset_add_func(function() {
			with (obj_yellow_trial_manager)
				how_close();
		});
		msgset_add_func(function() {
			with (obj_yellow_trial_manager)
				end_trial();
		});
		blue_balloon();
	}
};

begin_trial = function() {
	with (obj_blue_enemy)
		visible = false;

	with (obj_yellow_enemy)
		visible = false;

	with (obj_flowery_enemy)
		visible = false;

	if (global.encounterno == 222) {
		audio_stop_sound(global.batmusic[3]);
		global.batmusic[3] = mus_loop_ext(global.batmusic[1], 1, 1);
	}

	if (flowery_mode)
		snd_play(snd_impact);
	else
		snd_play(snd_boost);

	darkness = 0.5;
	can_control = true;
	var perp_amount = array_length(trial_array[trial_id].trial_perps);
	var cam_h = camerax() + (camerawidth() * 0.5);
	var cam_v = cameray() + (cameraheight() * 0.5);
	var trial_gap = 80;
	var trial_h = (cam_h - (perp_amount * (trial_gap * 0.5))) + 100;

	for (var a = 0; a < perp_amount; a++) {
		var new_perp = instance_create(trial_h + (trial_gap * a), cam_v, obj_trial_perp);
		new_perp.perp_init(trial_array[trial_id].trial_perps[a]);
		ds_list_add(perp_list, new_perp);

		switch (trial_array[trial_id].trial_perps[a]) {
			case UnknownEnum.Value_0:
				perp_aqua = new_perp;
				break;

			case UnknownEnum.Value_1:
				perp_seth = new_perp;
				break;

			case UnknownEnum.Value_2:
				perp_green = new_perp;
				break;

			case UnknownEnum.Value_3:
				perp_blue = new_perp;
				break;

			case UnknownEnum.Value_4:
				perp_yellow = new_perp;
				break;

			case UnknownEnum.Value_5:
				perp_flowery = new_perp;
				break;
		}

		if (a == 0) {
			current_perp = new_perp;
			new_perp.active = true;

			with (new_perp)
				testimony_balloon();
		}
	}
};
