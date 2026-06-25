enum UnknownEnum {
	Value_0,
	Value_1,
	Value_2
}

draw_sprite_ext(bg_seam_shop_ch2, 0, 0, 0, 2, 2, 0, c_white, 1);
draw_sprite_ext(bg_seam_shop_ch2, 2, 0, 0, 2, 2, 0, c_white, abs(sin(siner / 30)));
siner += 1;

if (menu == 1 || menu == 2) {
	if (shopcharx > -20)
		shopcharx -= 4;

	if (shopcharx > -40)
		shopcharx -= 4;

	if (shopcharx > -80)
		shopcharx -= 4;

	if (shopcharx <= -80)
		shopcharx = -80;
} else {
	if (shopcharx < -50)
		shopcharx += 4;

	if (shopcharx < -30)
		shopcharx += 4;

	if (shopcharx < 0)
		shopcharx += 4;

	if (shopcharx > 0)
		shopcharx = 0;
}

talkanim = 0;

if (instance_exists(obj_writer)) {
	if (obj_writer.pos < obj_writer.length) {
		if (talkbuffer < 0)
			talkfacer = 0;

		talkbuffer = 16;
		talkanim = 1;
		idletimer = 0;
		idlefacer = 0;
		talkfacer += 0.2;
	}
}

shopkeepsprite = spr_seam_talk;

if (global.fe == 1)
	shopkeepsprite = spr_seam_oh;

if (global.fe == 2)
	shopkeepsprite = spr_seam_laugh;

if (global.fe == 3)
	shopkeepsprite = spr_seam_impatient;

qualify = 0;

if (global.fe != 0 && talkbuffer < 0)
	talkbuffer = 0;

if (talkbuffer >= 0) {
	if (talkbuffer < 16) {
		if (((talkfacer + 1) % 3) != 0)
			talkfacer += 0.2;
	}

	draw_sprite_ext(shopkeepsprite, talkfacer, shopcharx + 160, 34, 2, 2, 0, c_white, 1);
	qualify = 1;
}

if (qualify == 0) {
	idletimer += 1;

	if (idletimer >= 60)
		idlefacer += 0.2;

	if (idlefacer >= 5) {
		idletimer = 0;
		idlefacer = 0;
	}

	draw_sprite_ext(spr_seam_idle, idlefacer, shopcharx + 160, 34, 2, 2, 0, c_white, 1);
}

talkbuffer -= 1;
draw_set_color(c_black);
d_rectangle(0, 240, 640, 480, false);
scr_shopmenu(0);

if (menu <= 3 || menu >= 10) {
	scr_darkbox_black(0, 240, 415, 480);
	scr_darkbox_black(400, 240, 640, 480);
}

if (menu == 4)
	scr_darkbox_black(0, 240, 640, 480);

if (menu == 0) {
	sell = 0;
	selling = 0;
	sidemessage = 0;
	menuc[1] = 0;
	menuc[2] = 0;
	menuc[3] = 0;
	menuc[4] = 0;

	if (instance_exists(obj_writer) == false) {
		global.typer = 6;
		global.msg[0] = stringsetloc("\\E0* Take your time..^1.&* Ain't like it's&better spent.", "obj_shop1_slash_Draw_0_gml_98_0");

		if (mainmessage == 0)
			global.msg[0] = stringsetloc("\\E0* Hee hee..^1.&* Welcome, travellers.", "obj_shop1_slash_Draw_0_gml_99_0");

		instance_create(30, 270, obj_writer);
	}

	menumax = 3;
	draw_set_color(c_white);
	scr_84_set_draw_font("mainbig");
	draw_text(480, 260, string_hash_to_newline(stringsetloc("Buy", "obj_shop1_slash_Draw_0_gml_106_0")));
	draw_text(480, 300, string_hash_to_newline(stringsetloc("Sell", "obj_shop1_slash_Draw_0_gml_107_0")));
	draw_text(480, 340, string_hash_to_newline(stringsetloc("Talk", "obj_shop1_slash_Draw_0_gml_108_0")));
	draw_text(480, 380, string_hash_to_newline(stringsetloc("Exit", "obj_shop1_slash_Draw_0_gml_109_0")));
	menuc[menu] = min(menuc[menu], menumax);
	draw_sprite(spr_heart, 0, 450, (135 + (menuc[0] * 20)) * 2);

	if (button1_p()) {
		onebuffer = 2;
		mainmessage = 1;

		with (obj_writer)
			instance_destroy();

		if (menuc[0] == 0)
			menu = 1;

		if (menuc[0] == 1) {
			menu = 10;
			sidemessage = 0;
		}

		if (menuc[0] == 2) {
			if (global.chapter == 1)
				menu = 3;

			if (global.chapter >= 2)
				menu = 4;

			sell = 10;
		}

		if (menuc[0] == 3) {
			sell = 2;
			menu = 4;
		}
	}
}

if (menu == 1 || menu == 2) {
	draw_set_color(c_white);
	scr_84_set_draw_font("mainbig");

	for (i = 0; i < itemtotal; i += 1) {
		draw_text(60, 260 + (i * 40), string_hash_to_newline(shopitemname[i]));
		draw_text(300, 260 + (i * 40), string_hash_to_newline(stringsetsubloc("$~1", string(buyvalue[i]), "obj_shop1_slash_Draw_0_gml_143_0")));
	}

	draw_text(60, 260 + (itemtotal * 40), string_hash_to_newline(stringsetloc("Exit", "obj_shop1_slash_Draw_0_gml_139_0")));

	if (menu == 1) {
		menumax = 4;

		if (instance_exists(obj_writer) == false) {
			if (sidemessage == 0)
				global.msg[0] = stringsetloc("\\E0What do&you like&to buy?", "obj_shop1_slash_Draw_0_gml_148_0");

			if (sidemessage == 1)
				global.msg[0] = stringsetloc("\\E2Thanks for&that.", "obj_shop1_slash_Draw_0_gml_149_0");

			if (sidemessage == 2)
				global.msg[0] = stringsetloc("\\E0What,&not good&enough?", "obj_shop1_slash_Draw_0_gml_150_0");

			if (sidemessage == 3)
				global.msg[0] = stringsetloc("\\E3Not&enough&money.", "obj_shop1_slash_Draw_0_gml_151_0");

			if (sidemessage == 4)
				global.msg[0] = stringsetloc("\\E3You're&carrying&too much.", "obj_shop1_slash_Draw_0_gml_152_0");

			if (sidemessage == 5)
				msgsetloc(0, "\\E2Thanks, it'll&be in your&STORAGE.", "obj_shop1_slash_Draw_0_gml_159_0");

			if (murder == 1)
				global.msg[0] = stringsetloc("/*", "obj_shop1_slash_Draw_0_gml_153_0");

			instance_create(450, 260, obj_writer);
		}

		menuc[menu] = min(menuc[menu], menumax);
		draw_sprite(spr_heart, 0, 30, 270 + (menuc[1] * 40));

		if (button1_p() && onebuffer < 0) {
			menu = 2;
			onebuffer = 2;

			with (obj_writer)
				instance_destroy();

			if (menuc[1] == menumax)
				menu = 0;
		}

		if (button2_p() && twobuffer < 0 && onebuffer < 2) {
			menu = 0;
			twobuffer = 2;
			minimenuy = 220;

			with (obj_writer)
				instance_destroy();
		}

		menuc[2] = 0;
	}

	if (menu == 2) {
		menumax = 1;
		draw_set_color(c_white);
		scr_84_set_draw_font("mainbig");
		var y1_off = langopt(260, 290);
		var y2_off = langopt(290, 260);
		draw_text(460, y1_off, string_hash_to_newline(stringsetloc("Buy it for", "obj_shop1_slash_Draw_0_gml_167_0")));
		draw_text(460, y2_off, string_hash_to_newline(stringsetsubloc("$~1 ?", string(buyvalue[menuc[1]]), "obj_shop1_slash_Draw_0_gml_177_0")));
		draw_text(480, 340, string_hash_to_newline(stringsetloc("Yes", "obj_shop1_slash_Draw_0_gml_169_0")));
		draw_text(480, 370, string_hash_to_newline(stringsetloc("No", "obj_shop1_slash_Draw_0_gml_170_0")));
		menuc[menu] = min(menuc[menu], menumax);
		draw_sprite(spr_heart, 0, 450, 350 + (menuc[2] * 30));

		if (button2_p() && twobuffer < 0) {
			menu = 1;
			sidemessage = 2;
			twobuffer = 2;
			onebuffer = 2;
		}

		if (button1_p() && onebuffer < 0 && twobuffer < 0) {
			if (menuc[2] == 0) {
				afford = 0;

				if (global.gold >= buyvalue[menuc[1]])
					afford = 1;

				if (afford == 1) {
					_pocketed = 0;

					if (itemtype[menuc[1]] == "item")
						scr_itemget(item[menuc[1]]);

					if (itemtype[menuc[1]] == "weapon")
						scr_weaponget(item[menuc[1]]);

					if (itemtype[menuc[1]] == "armor")
						scr_armorget(item[menuc[1]]);

					if (noroom == 0) {
						global.gold -= buyvalue[menuc[1]];
						snd_play(snd_locker);

						if (_pocketed == 1)
							sidemessage = 5;
						else
							sidemessage = 1;
					}

					if (noroom == 1)
						sidemessage = 4;
				} else {
					sidemessage = 3;
				}
			}

			if (menuc[2] == 1)
				sidemessage = 2;

			menu = 1;
		}
	}

	if (menuc[1] != 4) {
		if (minimenuy <= 20)
			minimenuy = 20;

		if (minimenuy > 20)
			minimenuy -= 5;

		if (minimenuy > 50)
			minimenuy -= 5;

		if (minimenuy > 100)
			minimenuy -= 8;

		if (minimenuy > 150)
			minimenuy -= 10;
	} else if (minimenuy < 200) {
		minimenuy += 40;
	}

	if (minimenuy >= 200)
		minimenuy = 200;
}

if (menu == 3) {
	menumax = 4;
	draw_set_color(c_white);
	scr_84_set_draw_font("mainbig");
	draw_text(80, 260, string_hash_to_newline(stringsetloc("About yourself", "obj_shop1_slash_Draw_0_gml_217_0")));
	draw_text(80, 300, string_hash_to_newline(stringsetloc("Lightners", "obj_shop1_slash_Draw_0_gml_218_0")));

	if (global.flag[241] < 6) {
		draw_text(80, 340, string_hash_to_newline(stringsetloc("Kingdom", "obj_shop1_slash_Draw_0_gml_220_0")));
	} else {
		draw_set_color(c_yellow);
		draw_text(80, 340, string_hash_to_newline(stringsetloc("About JEVIL", "obj_shop1_slash_Draw_0_gml_224_0")));
	}

	if (global.flag[241] == 0) {
		draw_text(80, 380, string_hash_to_newline(stringsetloc("We're legendary", "obj_shop1_slash_Draw_0_gml_227_0")));
	} else {
		_legendstring = stringsetloc("Strange Prisoner", "obj_shop1_slash_Draw_0_gml_241_0");
		draw_set_color(c_yellow);

		if (global.flag[115] >= 1)
			draw_set_color(c_white);

		if (global.flag[241] >= 6) {
			draw_set_color(c_yellow);
			_legendstring = stringsetloc("We Won", "obj_shop1_slash_Draw_0_gml_244_0");
		}

		draw_text(80, 380, string_hash_to_newline(_legendstring));
	}

	draw_set_color(c_white);
	draw_text(80, 420, string_hash_to_newline(stringsetloc("Exit", "obj_shop1_slash_Draw_0_gml_240_0")));

	if (instance_exists(obj_writer) == false) {
		global.msg[0] = stringsetloc("\\E0Don't have&anything&better&to do.", "obj_shop1_slash_Draw_0_gml_255_0");
		instance_create(440, 260, obj_writer);
	}

	menuc[menu] = min(menuc[menu], menumax);
	draw_sprite(spr_heart, 0, 50, 270 + (menuc[3] * 40));

	if (button1_p() && onebuffer < 0) {
		onebuffer = 2;

		with (obj_writer)
			instance_destroy();

		if (menuc[3] < menumax) {
			sell = menuc[3] + 3;
			menu = 4;
		} else {
			menu = 0;
		}
	} else if (button2_p() && twobuffer < 0 && onebuffer < 0) {
		twobuffer = 2;
		menu = 0;

		with (obj_writer)
			instance_destroy();
	}
}

if (menu == 10) {
	menuc[11] = 0;
	menuc[12] = 0;
	menuc[13] = 0;
	menumax = 4;
	draw_set_color(c_white);
	scr_84_set_draw_font("mainbig");
	draw_text(80, 260, string_hash_to_newline(stringsetloc("Sell Items", "obj_shop1_slash_Draw_0_gml_278_0")));
	draw_text(80, 300, string_hash_to_newline(stringsetloc("Sell Weapons", "obj_shop1_slash_Draw_0_gml_279_0")));
	draw_text(80, 340, string_hash_to_newline(stringsetloc("Sell Armor", "obj_shop1_slash_Draw_0_gml_280_0")));
	draw_text(80, 380, string_hash_to_newline(stringsetloc("Sell Pocket Items", "obj_shop1_slash_Draw_0_gml_292_0")));
	draw_text(80, 420, string_hash_to_newline(stringsetloc("Return", "obj_shop1_slash_Draw_0_gml_293_0")));

	if (instance_exists(obj_writer) == false) {
		if (sidemessage == 0)
			global.msg[0] = stringsetloc("\\E0What kind&of junk&you got?", "obj_shop1_slash_Draw_0_gml_285_0");

		if (sidemessage == 1)
			global.msg[0] = stringsetloc("\\E0That's it&for that.", "obj_shop1_slash_Draw_0_gml_286_0");

		if (sidemessage == 2)
			global.msg[0] = stringsetloc("\\E3You don't&have&anything!", "obj_shop1_slash_Draw_0_gml_287_0");

		instance_create(460, 260, obj_writer);
	}

	menuc[menu] = min(menuc[menu], menumax);
	draw_sprite(spr_heart, 0, 50, 270 + (menuc[10] * 40));

	if (button1_p() && onebuffer < 0) {
		pagemax = 0;
		sidemessage2 = 0;
		onebuffer = 2;

		with (obj_writer)
			instance_destroy();

		can = 1;
		idealmenu = menuc[10] + 11;

		if (idealmenu == 11) {
			scr_itemcheck(0);

			if (itemcount == 12) {
				sidemessage = 2;
				can = 0;
			}

			nothingcount = itemcount;
			scr_iteminfo_all();
			selltype = "item";
			selltotal = 12;

			for (i = 0; i < selltotal; i++) {
				itemsellvalue[i] = global.itemvalue[i];
				itemsellname[i] = global.itemnameb[i];
			}
		}

		if (idealmenu == 12) {
			scr_weaponcheck_inventory(0);

			if (itemcount == 48) {
				sidemessage = 2;
				can = 0;
			}

			scr_weaponinfo_all();
		}

		if (idealmenu == 13) {
			scr_armorcheck_inventory(0);

			if (itemcount == 48) {
				sidemessage = 2;
				can = 0;
			}

			scr_armorinfo_all();
		}

		if (idealmenu == 14) {
			scr_itemcheck_pocket(0);

			if (itemcount == global.flag[64]) {
				sidemessage = 2;
				can = 0;
			}

			selltype = "pocket";
			nothingcount = 0;
			selltotal = global.flag[64];

			for (i = 0; i < global.flag[64]; i++) {
				scr_iteminfo(global.pocketitem[i]);
				itemsellvalue[i] = value;
				itemsellname[i] = itemnameb;
			}

			idealmenu = 11;
		}

		if (menuc[10] < menumax) {
			if (can == 1)
				menu = idealmenu;

			sidemessage1 = 0;
		} else {
			menu = 0;
		}

		submenu = 0;
		submenuc[1] = 0;
	}

	if (button2_p() && twobuffer < 0 && onebuffer < 0) {
		twobuffer = 2;
		menu = 0;

		with (obj_writer)
			instance_destroy();
	}
}

if (menu == 11 || menu == 12 || menu == 13 || menu == 14) {
	if (instance_exists(obj_writer) == false) {
		if (sidemessage2 == 0 && (menu == 11 || menu == 14))
			global.msg[0] = stringsetloc("\\E0Alright,&give me&an ITEM.", "obj_shop1_slash_Draw_0_gml_347_0");

		if (sidemessage2 == 0 && menu == 12)
			global.msg[0] = stringsetloc("\\E0What WEAPON&will you&give me?", "obj_shop1_slash_Draw_0_gml_348_0");

		if (sidemessage2 == 0 && menu == 13)
			global.msg[0] = stringsetloc("\\E0What ARMOR&will you&give me?", "obj_shop1_slash_Draw_0_gml_349_0");

		if (sidemessage2 == 1)
			global.msg[0] = stringsetloc("\\E2Thanks for&that.", "obj_shop1_slash_Draw_0_gml_350_0");

		if (sidemessage2 == 2)
			global.msg[0] = stringsetloc("\\E0No?", "obj_shop1_slash_Draw_0_gml_351_0");

		if (sidemessage2 == 3)
			global.msg[0] = stringsetloc("\\E3Y'think I&WANT that?", "obj_shop1_slash_Draw_0_gml_352_0");

		if (sidemessage2 == 4)
			global.msg[0] = stringsetloc("\\E0That's&nothing.", "obj_shop1_slash_Draw_0_gml_353_0");

		instance_create(450, 260, obj_writer);
	}
}

scr_shopmenu(4);

if (menu == 15 || menu == 16 || menu == 17 || menu == 18) {
	menumax = 1;
	draw_set_color(c_white);
	scr_84_set_draw_font("mainbig");
	var y1_off = langopt(260, 290);
	var y2_off = langopt(290, 260);
	draw_text(460, y1_off, string_hash_to_newline(stringsetloc("Sell it for", "obj_shop1_slash_Draw_0_gml_365_0")));
	draw_text(460, y2_off, string_hash_to_newline(stringsetsubloc("$~1 ?", string(sellvalue), "obj_shop1_slash_Draw_0_gml_407_0")));
	draw_text(480, 340, string_hash_to_newline(stringsetloc("Yes", "obj_shop1_slash_Draw_0_gml_367_0")));
	draw_text(480, 370, string_hash_to_newline(stringsetloc("No", "obj_shop1_slash_Draw_0_gml_368_0")));
	menuc[menu] = min(menuc[menu], menumax);
	draw_sprite(spr_heart, 0, 450, 350 + (menuc[menu] * 30));
}

scr_shopmenu(5);

if (menu == 4) {
	if (sell == 0)
		menu = 0;

	if (instance_exists(obj_writer) == false && selling == 0) {
		if (sell == 1) {
		}

		if (sell == 2)
			global.msg[0] = stringsetloc("\\E0* See you again..^1.&* Or not^1.&* Ha ha ha ha.../%", "obj_shop1_slash_Draw_0_gml_395_0");

		if (sell == 10) {
			if (_seam_state == UnknownEnum.Value_2) {
				scr_speaker("no_name");
				msgsetloc(0, "\\E0* Ah^1, Kris^1. I keep telling you^1, my items will never change^1. Nor^1, will I./", "obj_shop1_slash_Draw_0_gml_445_0");
				msgnextloc("\\E0* Though^1, I do find it amusing that you return here to check./", "obj_shop1_slash_Draw_0_gml_446_0");
				msgnextloc("\\E2* I suppose as long as you keep returning here^1, it's worth staying awake a little while longer.../%", "obj_shop1_slash_Draw_0_gml_447_0");

				if (scr_recruited_all_previous()) {
					scr_speaker("no_name");
					msgsetloc(0, "\\E3* Kris^1. These strange witches and fairies you have recruited are quite the showoffs with their \"magic...\" making a racket in the town square./", "obj_shop1_slash_Draw_0_gml_457_0");
					msgnextloc("\\E0* ..^1. of course^1, they've all crumpled when challenged to a little sparring match./", "obj_shop1_slash_Draw_0_gml_458_0");
					msgnextloc("\\E2* Any chances of recruiting any one stronger^1, Kris^1? Ha ha ha.../%", "obj_shop1_slash_Draw_0_gml_459_0");
				}

				if (scr_flag_get(1464) == 0) {
					scr_flag_set(1464, 1);

					if (scr_have_jackenstein()) {
						scr_speaker("no_name");
						msgsetloc(0, "\\E0* Jackenstein..^1. he often visits my shop to buy Dark Candies./", "obj_shop1_slash_Draw_0_gml_466_0");
						msgnextloc("\\E0* He seems to have a habit of placing them in his head^1, and handing them out to people from his mouth.../", "obj_shop1_slash_Draw_0_gml_467_0_b");
						msgnextloc("\\E2* What did he call it^1? Treat or Treat^1? Ha ha ha..^1. next time^1, perhaps I should give him some candy for free./", "obj_shop1_slash_Draw_0_gml_468_0_b");
						msgnextloc("\\E0* Not as if there's any point in selling it anymore.../%", "obj_shop1_slash_Draw_0_gml_469_0");
					}
				}
			} else if (_seam_state == UnknownEnum.Value_0) {
				if (scr_flag_get(1462) == 0) {
					scr_flag_set(1462, 1);
					scr_keyitemremove(13);
					global.writersnd[0] = snd_item;
					scr_speaker("no_name");
					msgsetloc(0, "\\E1* Incredible^1, Kris^1! Once again you have procured a Shadow Crystal...^1! Now^1, give it here^1, give it here!\\S0/", "obj_shop1_slash_Draw_0_gml_482_0");
					msgnextloc("\\E2* Perfect^1. We only need one more..^1. yes^1, the next opponent shall be your final one^1. I'm sure you shall topple them easily!/", "obj_shop1_slash_Draw_0_gml_483_0");
					msgnextloc("\\E0* .../", "obj_shop1_slash_Draw_0_gml_484_0");
					msgnextloc("\\E0* Kris^1, I suppose I owe you an explanation about all this^1. No^1, you no doubt have realized yourself by now.../", "obj_shop1_slash_Draw_0_gml_485_0");
					msgnextloc("\\E3* The Shadow Crystals are far more than mere pieces of glass^1. In actuality^1, they contain a certain power./", "obj_shop1_slash_Draw_0_gml_486_0");
					msgnextloc("\\E0* You could call this the power of \"will\"./", "obj_shop1_slash_Draw_0_gml_487_0_b");
					msgnextloc("\\E1* ..^1. no^1, perhaps \"will\" isn't right^1. The power they contain is.../", "obj_shop1_slash_Draw_0_gml_488_0_b");
					msgnextloc("\\E0* \"The power&of lost dreams.\"/", "obj_shop1_slash_Draw_0_gml_489_0_b");
					msgnextloc("\\E3* When a strong attachment is formed..^1. when a dream is gripped tightly..^1. and then broken off^1. These..^1. are the shards that remain./", "obj_shop1_slash_Draw_0_gml_490_0");
					msgnextloc("\\E0* \"Failed dreams\"..^1. of course^1, these things are useless to you^1, Kris./", "obj_shop1_slash_Draw_0_gml_491_0");
					msgnextloc("\\E0* I^1, however^1, am aware of something interesting we can do with them^1. Something very^1, very^1, interesting./", "obj_shop1_slash_Draw_0_gml_492_0");
					msgnextloc("\\E2* No doubt you will find it quite entertaining^1! Hahaha!!!/%", "obj_shop1_slash_Draw_0_gml_493_0");
				} else {
					scr_speaker("no_name");
					msgsetloc(0, "\\E0* Kris^1, today you will acquire the final Shadow Crystal!/", "obj_shop1_slash_Draw_0_gml_497_0");
					msgnextloc("\\E2* Did you ever find the Mannequin^1? Perhaps it may still be an effective armor for you..^1. hee hee hee./%", "obj_shop1_slash_Draw_0_gml_498_0_b");
				}
			} else if (_seam_state == UnknownEnum.Value_1) {
				if (scr_flag_get(1463) == 0)
					scr_flag_set(1463, 1);

				_seam_state = UnknownEnum.Value_2;
				scr_speaker("no_name");
				msgsetloc(0, "\\E1* ..^1. ah^1. I see^1. You failed to receive the Shadow Crystal./", "obj_shop1_slash_Draw_0_gml_510_0");
				msgnextloc("\\E3* No^1, no^1, don't worry about disappointing me^1. It's only my own fault for putting such a burden on you.../", "obj_shop1_slash_Draw_0_gml_511_0_b");
				msgnextloc("\\E0* You three have a very important adventure^1, don't you?/", "obj_shop1_slash_Draw_0_gml_512_0_b");
				msgnextloc("\\E2* The whims of a scruffy old cat shouldn't be your priority^1. Well then^1, be on your way./%", "obj_shop1_slash_Draw_0_gml_513_0_b");
			}
		}

		instance_create(30, 270, obj_writer);
		selling = 1;
	}

	if (selling == 1 && instance_exists(obj_writer) == false) {
		if (took_crystal) {
			took_crystal = false;
			snd_play(snd_item);
		}

		if (sell == 2) {
			selling = 2;
			event_user(1);
		} else {
			if (sell == 1 || sell == 7 || sell == 10)
				menu = 0;
			else
				menu = 3;

			sell = 0;
			selling = 0;
		}
	}
}

if (down_p()) {
	if (menu != 11 && menu != 12 && menu != 13) {
		menuc[menu] += 1;

		if (menuc[menu] > menumax)
			menuc[menu] = 0;
	}
}

if (up_p()) {
	if (menu != 11 && menu != 12 && menu != 13) {
		menuc[menu] -= 1;

		if (menuc[menu] < 0)
			menuc[menu] = menumax;
	}
}

if (menu < 4 || menu >= 10) {
	draw_text(440, 420, "$" + string_hash_to_newline(string(global.gold)));

	if (menu == 1 || menu == 2) {
		if (menuc[1] < 4)
			scr_shop_space_display(menuc[1]);
	}
}

onebuffer -= 1;
twobuffer -= 1;
