if (!i_ex(obj_pink_enemy))
	exit;

r = 3;

if (obj_pink_enemy.datecount > 1)
	r = 2;

for (var i = 0; i < r; i += 1) {
	j = irandom_range(i, r);
	temp = rand_array[i];
	rand_array[i] = rand_array[j];
	rand_array[j] = temp;
}

if (global.lang != "ja") {
	choicetextxscale[0] = 3;
	choicetextxscale[1] = 3;
	choicetextxscale[2] = 3;
	choicetextxscale[3] = 3;
}

draw_box_selected = 0;

if (obj_pink_enemy.datecount == 1) {
	if (questioncount == 1) {
		if (global.flag[1706] == true) {
			choicetext[0] = stringsetloc("No", "obj_date_controller_slash_Other_11_gml_28_0");
			choicetext[1] = stringsetloc("Yes", "obj_date_controller_slash_Other_11_gml_29_0");
			choicetext[2] = stringsetloc("Yes", "obj_date_controller_slash_Other_11_gml_29_0");
		} else {
			choicetext[0] = stringsetloc("No", "obj_date_controller_slash_Other_11_gml_28_0");
			choicetext[1] = stringsetloc("Yes", "obj_date_controller_slash_Other_11_gml_29_0");
			choicetext[2] = stringsetloc("Yes", "obj_date_controller_slash_Other_11_gml_29_0");
		}

		choicetextxscale[0] = 3;
		choicetextxscale[1] = 3;
		choicetextxscale[2] = 3;

		if (global.lang == "ja") {
			choicetextxscale[0] = 1;
			choicetextxscale[1] = 1;
			choicetextxscale[2] = 1;
		}

		choiceiscorrect[0] = 0;

		if (global.flag[1706] == true)
			choiceiscorrect[0] = 1;

		choiceiscorrect[1] = 1;
		choiceiscorrect[2] = 1;
		boxcount = 3;
	}

	if (questioncount == 2) {
		choicetext[0] = stringsetloc("Right", "obj_date_controller_slash_Other_11_gml_68_0");
		choicetext[1] = stringsetloc("Exactly", "obj_date_controller_slash_Other_11_gml_69_0");
		choicetext[2] = stringsetloc("Of course", "obj_date_controller_slash_Other_11_gml_71_0");
		choicetext[3] = stringsetloc("No", "obj_date_controller_slash_Other_11_gml_70_0");
		choicetext[4] = stringsetloc("Of course", "obj_date_controller_slash_Other_11_gml_71_0");
		choicetext[5] = stringsetloc("Exactly", "obj_date_controller_slash_Other_11_gml_69_0");
		choicetextxscale[0] = 3;
		choicetextxscale[1] = 3;
		choicetextxscale[2] = 3;
		choicetextxscale[3] = 3;
		choicetextxscale[4] = 3;
		choicetextxscale[5] = 3;

		if (string_width(choicetext[0]) > 30)
			choicetextxscale[0] = round(70 / string_width(choicetext[0]));

		if (string_width(choicetext[1]) > 30)
			choicetextxscale[1] = round(70 / string_width(choicetext[1]));

		if (string_width(choicetext[2]) > 30)
			choicetextxscale[2] = round(70 / string_width(choicetext[2]));

		if (string_width(choicetext[3]) > 30)
			choicetextxscale[3] = round(70 / string_width(choicetext[3]));

		if (string_width(choicetext[4]) > 30)
			choicetextxscale[4] = round(70 / string_width(choicetext[4]));

		if (string_width(choicetext[5]) > 30)
			choicetextxscale[5] = round(70 / string_width(choicetext[5]));

		if (global.lang == "ja") {
			choicetextxscale[0] = 3;
			choicetextxscale[1] = 2.5;
			choicetextxscale[2] = 2;
			choicetextxscale[3] = 3;
			choicetextxscale[4] = 2;
			choicetextxscale[5] = 2.5;
		}

		if (global.lang == "ja") {
			choicetextxscale[0] = 1;
			choicetextxscale[1] = 1;
			choicetextxscale[2] = 1;
			choicetextxscale[3] = 1;
			choicetextxscale[4] = 1;
			choicetextxscale[5] = 1;
		}

		choiceiscorrect[0] = 0;
		choiceiscorrect[1] = 0;
		choiceiscorrect[2] = 0;
		choiceiscorrect[3] = 1;
		choiceiscorrect[4] = 0;
		choiceiscorrect[5] = 0;
		boxcount = 6;
	}
}

if (obj_pink_enemy.datecount == 2 || obj_pink_enemy.datecount == 3) {
	var _questioncount = 0;
	obj_pink_enemy.global_question_count++;

	if (obj_pink_enemy.global_question_count > 11)
		obj_pink_enemy.global_question_count = 1;

	_questioncount = obj_pink_enemy.questionsave[obj_pink_enemy.global_question_count];

	if (questioncount == 3) {
		minigame_won = true;
		exit;
	}

	if (question_count == 0)
		date1question_number = _questioncount;

	if (question_count == 1) {
		if (date1question_number == _questioncount)
			_questioncount++;

		if (_questioncount == 12)
			_questioncount = 0;
	}

	if (question_count == 1)
		date2question_number = _questioncount;

	if (question_count == 2) {
		if (date1question_number == _questioncount)
			_questioncount++;

		if (_questioncount == 12)
			_questioncount = 0;

		if (date2question_number == _questioncount)
			_questioncount++;

		if (_questioncount == 12)
			_questioncount = 0;
	}

	question_count++;

	if (_questioncount <= 0) {
		portraitshakecon = 1;
		portraitshaketimer = 0;
		portraitshakecon2 = 1;
		portraitshaketimer2 = 0;
		pinkportrait2 = 7505;
		pinkportrait = 7354;
		talktimer = 0;
		talktimer2 = 0;
		portrait1_talkspeed = 0.2;
		portrait2_talkspeed = 1/3;
		snd_play(snd_pink_mew, 1, 1.1);
		snd_play_delayed(71, 12, 1, 1.4);
		snd_play(snd_pink_trip);
		second_text = stringsetloc("Take a HIKE!!!", "obj_date_controller_slash_Other_11_gml_149_0");
		first_text = stringsetloc("Date location?", "obj_date_controller_slash_Other_11_gml_150_0");
		choicetext[rand_array[0]] = stringsetloc("Go to mountain", "obj_date_controller_slash_Other_11_gml_152_0");
		choicetext[rand_array[1]] = stringsetloc("Get lost!", "obj_date_controller_slash_Other_11_gml_153_0");
		choicetext[rand_array[2]] = stringsetloc("Planetarium", "obj_date_controller_slash_Other_11_gml_154_0");
		choicetextxscale[rand_array[0]] = 50 / string_width(choicetext[rand_array[0]]);
		choicetextxscale[rand_array[1]] = 50 / string_width(choicetext[rand_array[1]]);
		choicetextxscale[rand_array[2]] = 50 / string_width(choicetext[rand_array[2]]);

		if (global.lang == "ja") {
			choicetextxscale[0] = 0.8;
			choicetextxscale[1] = 0.8;
			choicetextxscale[2] = 0.8;
			choicetextyscale[0] = 0.8;
			choicetextyscale[1] = 0.8;
			choicetextyscale[2] = 0.8;
		}

		choiceiscorrect[rand_array[0]] = 1;
		choiceiscorrect[rand_array[1]] = 3;
		choiceiscorrect[rand_array[2]] = 2;
		boxcount = 3;
	} else if (_questioncount == 1) {
		portraitshakecon = 1;
		portraitshaketimer = 0;
		portraitshakecon2 = 1;
		portraitshaketimer2 = 0;
		pinkportrait2 = 7505;
		pinkportrait = 7354;
		second_text = stringsetloc("Destroy her letter!", "obj_date_controller_slash_Other_11_gml_176_0");
		first_text = stringsetloc("Were you... moved?", "obj_date_controller_slash_Other_11_gml_177_0");
		talktimer = 0;
		talktimer2 = 0;
		portrait1_talkspeed = 0.2;
		portrait2_talkspeed = 0.2;
		snd_play(snd_pink_mew, 1, 1.1);
		snd_play_delayed(71, 12, 1, 1.4);
		snd_play(snd_pink_throw);
		snd_play_delayed(722, 8, 1, 0.8);
		choicetext[rand_array[0]] = stringsetloc("Tear up", "obj_date_controller_slash_Other_11_gml_190_0");
		choicetext[rand_array[1]] = stringsetloc("Rip up", "obj_date_controller_slash_Other_11_gml_191_0");
		choicetext[rand_array[2]] = stringsetloc("Cry", "obj_date_controller_slash_Other_11_gml_192_0");
		choicetextxscale[rand_array[0]] = 50 / string_width(choicetext[rand_array[0]]);
		choicetextxscale[rand_array[1]] = 50 / string_width(choicetext[rand_array[1]]);
		choicetextxscale[rand_array[2]] = 50 / string_width(choicetext[rand_array[2]]);

		if (global.lang == "ja") {
			choicetextxscale[rand_array[0]] = 1;
			choicetextxscale[rand_array[1]] = 0.8;
			choicetextxscale[rand_array[2]] = 1;
			choicetextyscale[rand_array[0]] = 1;
			choicetextyscale[rand_array[1]] = 0.8;
			choicetextyscale[rand_array[2]] = 1;
		}

		choiceiscorrect[rand_array[0]] = 1;
		choiceiscorrect[rand_array[1]] = 3;
		choiceiscorrect[rand_array[2]] = 2;
		boxcount = 3;
	} else if (_questioncount == 2) {
		pinkportrait2 = 7505;
		pinkportrait = 7354;
		talktimer = 0;
		talktimer2 = 0;
		portrait1_talkspeed = 0.2;
		portrait2_talkspeed = 0.2;
		snd_play(snd_pink_mew, 1, 1.1);
		snd_play_delayed(71, 12, 1, 1.4);
		snd_play(snd_pink_throw);
		snd_play_delayed(722, 8, 1, 0.8);
		second_text = stringsetloc("Call me ROTTEN!", "obj_date_controller_slash_Other_11_gml_220_0");
		first_text = stringsetloc("A gift for me?", "obj_date_controller_slash_Other_11_gml_221_0");
		choicetext[rand_array[0]] = stringsetloc("Stinky fish", "obj_date_controller_slash_Other_11_gml_222_0");
		choicetext[rand_array[1]] = stringsetloc("Rotten", "obj_date_controller_slash_Other_11_gml_223_0");
		choicetext[rand_array[2]] = stringsetloc("Diamond", "obj_date_controller_slash_Other_11_gml_224_0");
		choicetextxscale[rand_array[0]] = 50 / string_width(choicetext[rand_array[0]]);
		choicetextxscale[rand_array[1]] = 50 / string_width(choicetext[rand_array[1]]);
		choicetextxscale[rand_array[2]] = 50 / string_width(choicetext[rand_array[2]]);

		if (global.lang == "ja") {
			choicetextxscale[rand_array[0]] = 0.8;
			choicetextxscale[rand_array[1]] = 0.8;
			choicetextxscale[rand_array[2]] = 0.7;
			choicetextyscale[rand_array[0]] = 0.8;
			choicetextyscale[rand_array[1]] = 0.8;
			choicetextyscale[rand_array[2]] = 0.7;
		}

		choiceiscorrect[rand_array[0]] = 1;
		choiceiscorrect[rand_array[1]] = 3;
		choiceiscorrect[rand_array[2]] = 2;
		boxcount = 3;
	} else if (_questioncount == 3) {
		portraitshakecon = 1;
		portraitshaketimer = 0;
		portraitshakecon2 = 1;
		portraitshaketimer2 = 0;
		pinkportrait2 = 7505;
		pinkportrait = 7354;
		talktimer = 0;
		talktimer2 = 0;
		portrait1_talkspeed = 0.2;
		portrait2_talkspeed = 0.2;
		snd_play(snd_pink_mew, 1, 1.1);
		snd_play_delayed(71, 12, 1, 1.4);
		snd_play(snd_pink_throw);
		snd_play_delayed(722, 8, 1, 0.8);
		second_text = stringsetloc("Wrinkled fruit!", "obj_date_controller_slash_Other_11_gml_257_0");
		first_text = stringsetloc("Did you want to...", "obj_date_controller_slash_Other_11_gml_258_0");
		choicetext[rand_array[0]] = stringsetloc("Date", "obj_date_controller_slash_Other_11_gml_259_0");
		choicetext[rand_array[1]] = stringsetloc("Raisin Face", "obj_date_controller_slash_Other_11_gml_260_0");
		choicetext[rand_array[2]] = stringsetloc("Sports Day", "obj_date_controller_slash_Other_11_gml_261_0");
		choicetextxscale[rand_array[0]] = 50 / string_width(choicetext[rand_array[0]]);
		choicetextxscale[rand_array[1]] = 50 / string_width(choicetext[rand_array[1]]);
		choicetextxscale[rand_array[2]] = 50 / string_width(choicetext[rand_array[2]]);

		if (global.lang == "ja") {
			choicetextxscale[rand_array[0]] = 0.8;
			choicetextxscale[rand_array[1]] = 0.8;
			choicetextxscale[rand_array[2]] = 0.8;
			choicetextyscale[rand_array[0]] = 0.8;
			choicetextyscale[rand_array[1]] = 0.8;
			choicetextyscale[rand_array[2]] = 0.8;
		}

		choiceiscorrect[rand_array[0]] = 1;
		choiceiscorrect[rand_array[1]] = 3;
		choiceiscorrect[rand_array[2]] = 2;
		boxcount = 3;
	} else if (_questioncount == 4) {
		portraitshakecon = 1;
		portraitshaketimer = 0;
		portraitshakecon2 = 1;
		portraitshaketimer2 = 0;
		pinkportrait2 = 7505;
		pinkportrait = 7354;
		talktimer = 0;
		talktimer2 = 0;
		portrait1_talkspeed = 0.2;
		portrait2_talkspeed = 0.2;
		snd_play(snd_pink_mew, 1, 1.1);
		snd_play_delayed(71, 12, 1, 1.4);
		snd_play(snd_pink_throw);
		snd_play_delayed(722, 8, 1, 0.8);
		second_text = stringsetloc("Disappoint us!", "obj_date_controller_slash_Other_11_gml_294_0");
		first_text = stringsetloc("Where? I just wrote it.", "obj_date_controller_slash_Other_11_gml_295_0");
		choicetext[rand_array[0]] = stringsetloc("Letter down", "obj_date_controller_slash_Other_11_gml_297_0");
		choicetext[rand_array[1]] = stringsetloc("Schlock up", "obj_date_controller_slash_Other_11_gml_298_0");
		choicetext[rand_array[2]] = stringsetloc("Love poem", "obj_date_controller_slash_Other_11_gml_299_0");
		choicetextxscale[rand_array[0]] = 50 / string_width(choicetext[rand_array[0]]);
		choicetextxscale[rand_array[1]] = 50 / string_width(choicetext[rand_array[1]]);
		choicetextxscale[rand_array[2]] = 50 / string_width(choicetext[rand_array[2]]);

		if (global.lang == "ja") {
			choicetextxscale[rand_array[0]] = 0.8;
			choicetextxscale[rand_array[1]] = 0.7;
			choicetextxscale[rand_array[2]] = 1;
			choicetextyscale[rand_array[0]] = 0.8;
			choicetextyscale[rand_array[1]] = 0.7;
			choicetextyscale[rand_array[2]] = 1;
		}

		choiceiscorrect[rand_array[0]] = 1;
		choiceiscorrect[rand_array[1]] = 3;
		choiceiscorrect[rand_array[2]] = 2;
		boxcount = 3;
	} else if (_questioncount == 5) {
		portraitshakecon = 1;
		portraitshaketimer = 0;
		portraitshakecon2 = 1;
		portraitshaketimer2 = 0;
		pinkportrait2 = 7505;
		pinkportrait = 7354;
		talktimer = 0;
		talktimer2 = 0;
		portrait1_talkspeed = 0.2;
		portrait2_talkspeed = 0.2;
		snd_play(snd_pink_mew, 1, 1.1);
		snd_play_delayed(71, 12, 1, 1.4);
		snd_play(snd_pink_throw);
		snd_play_delayed(722, 8, 1, 0.8);
		second_text = stringsetloc("Act bored!", "obj_date_controller_slash_Other_11_gml_332_0");
		first_text = stringsetloc("My bike part?", "obj_date_controller_slash_Other_11_gml_333_0");
		choicetext[rand_array[0]] = stringsetloc("I tire", "obj_date_controller_slash_Other_11_gml_335_0");
		choicetext[rand_array[1]] = stringsetloc("I yawn", "obj_date_controller_slash_Other_11_gml_336_0");
		choicetext[rand_array[2]] = stringsetloc("I steering", "obj_date_controller_slash_Other_11_gml_337_0");
		choicetextxscale[rand_array[0]] = 50 / string_width(choicetext[rand_array[0]]);
		choicetextxscale[rand_array[1]] = 50 / string_width(choicetext[rand_array[1]]);
		choicetextxscale[rand_array[2]] = 50 / string_width(choicetext[rand_array[2]]);

		if (global.lang == "ja") {
			choicetextxscale[rand_array[0]] = 1;
			choicetextxscale[rand_array[1]] = 1;
			choicetextxscale[rand_array[2]] = 0.7;
			choicetextyscale[rand_array[0]] = 1;
			choicetextyscale[rand_array[1]] = 1;
			choicetextyscale[rand_array[2]] = 0.7;
		}

		choiceiscorrect[rand_array[0]] = 1;
		choiceiscorrect[rand_array[1]] = 3;
		choiceiscorrect[rand_array[2]] = 2;
		boxcount = 3;
	} else if (_questioncount == 6) {
		portraitshakecon = 1;
		portraitshaketimer = 0;
		portraitshakecon2 = 1;
		portraitshaketimer2 = 0;
		pinkportrait2 = 7505;
		pinkportrait = 7354;
		talktimer = 0;
		talktimer2 = 0;
		portrait1_talkspeed = 0.2;
		portrait2_talkspeed = 0.2;
		snd_play(snd_pink_mew, 1, 1.1);
		snd_play_delayed(71, 12, 1, 1.4);
		snd_play(snd_pink_throw);
		snd_play_delayed(722, 8, 1, 0.8);
		second_text = stringsetloc("Call us scrap!", "obj_date_controller_slash_Other_11_gml_370_0");
		first_text = stringsetloc("Which metal could?", "obj_date_controller_slash_Other_11_gml_371_0");
		choicetext[rand_array[0]] = stringsetloc("Tin can", "obj_date_controller_slash_Other_11_gml_373_0");
		choicetext[rand_array[1]] = stringsetloc("Broken tire", "obj_date_controller_slash_Other_11_gml_374_0");
		choicetext[rand_array[2]] = stringsetloc("Steel should", "obj_date_controller_slash_Other_11_gml_375_0");
		choicetextxscale[rand_array[0]] = 50 / string_width(choicetext[rand_array[0]]);
		choicetextxscale[rand_array[1]] = 50 / string_width(choicetext[rand_array[1]]);
		choicetextxscale[rand_array[2]] = 50 / string_width(choicetext[rand_array[2]]);

		if (global.lang == "ja") {
			choicetextxscale[0] = 1;
			choicetextxscale[1] = 1;
			choicetextxscale[2] = 1;
		}

		choiceiscorrect[rand_array[0]] = 1;
		choiceiscorrect[rand_array[1]] = 3;
		choiceiscorrect[rand_array[2]] = 2;
		boxcount = 3;
	} else if (_questioncount == 7) {
		portraitshakecon = 1;
		portraitshaketimer = 0;
		portraitshakecon2 = 1;
		portraitshaketimer2 = 0;
		pinkportrait2 = 7505;
		pinkportrait = 7354;
		talktimer = 0;
		talktimer2 = 0;
		portrait1_talkspeed = 0.2;
		portrait2_talkspeed = 0.2;
		snd_play(snd_pink_mew, 1, 1.1);
		snd_play_delayed(71, 12, 1, 1.4);
		snd_play(snd_pink_throw);
		snd_play_delayed(722, 8, 1, 0.8);
		second_text = stringsetloc("Chicken meat!!", "obj_date_controller_slash_Other_11_gml_408_0");
		first_text = stringsetloc("How'll you hold me?", "obj_date_controller_slash_Other_11_gml_409_0");
		choicetext[rand_array[0]] = stringsetloc("Tender", "obj_date_controller_slash_Other_11_gml_411_0");
		choicetext[rand_array[1]] = stringsetloc("Nugget", "obj_date_controller_slash_Other_11_gml_412_0");
		choicetext[rand_array[2]] = stringsetloc("Sweetly", "obj_date_controller_slash_Other_11_gml_413_0");
		choicetextxscale[rand_array[0]] = 50 / string_width(choicetext[rand_array[0]]);
		choicetextxscale[rand_array[1]] = 50 / string_width(choicetext[rand_array[1]]);
		choicetextxscale[rand_array[2]] = 50 / string_width(choicetext[rand_array[2]]);

		if (global.lang == "ja") {
			choicetextxscale[0] = 1;
			choicetextxscale[1] = 1;
			choicetextxscale[2] = 1;
		}

		choiceiscorrect[rand_array[0]] = 1;
		choiceiscorrect[rand_array[1]] = 3;
		choiceiscorrect[rand_array[2]] = 2;
		boxcount = 3;
	} else if (_questioncount == 8) {
		portraitshakecon = 1;
		portraitshaketimer = 0;
		portraitshakecon2 = 1;
		portraitshaketimer2 = 0;
		pinkportrait2 = 7505;
		pinkportrait = 7354;
		talktimer = 0;
		talktimer2 = 0;
		portrait1_talkspeed = 0.2;
		portrait2_talkspeed = 0.2;
		snd_play(snd_pink_mew, 1, 1.1);
		snd_play_delayed(71, 12, 1, 1.4);
		snd_play(snd_pink_throw);
		snd_play_delayed(722, 8, 1, 0.8);
		second_text = stringsetloc("Female dog!!!", "obj_date_controller_slash_Other_11_gml_446_0");
		first_text = stringsetloc("Susie's jeans?", "obj_date_controller_slash_Other_11_gml_447_0");
		choicetext[rand_array[0]] = stringsetloc("Husky", "obj_date_controller_slash_Other_11_gml_449_0");
		choicetext[rand_array[1]] = stringsetloc("Rottweiler", "obj_date_controller_slash_Other_11_gml_450_0");
		choicetext[rand_array[2]] = stringsetloc("Ripped", "obj_date_controller_slash_Other_11_gml_451_0");
		choicetextxscale[rand_array[0]] = 50 / string_width(choicetext[rand_array[0]]);
		choicetextxscale[rand_array[1]] = 50 / string_width(choicetext[rand_array[1]]);
		choicetextxscale[rand_array[2]] = 50 / string_width(choicetext[rand_array[2]]);

		if (global.lang == "ja") {
			choicetextxscale[0] = 1;
			choicetextxscale[1] = 1;
			choicetextxscale[2] = 1;
		}

		choiceiscorrect[rand_array[0]] = 1;
		choiceiscorrect[rand_array[1]] = 3;
		choiceiscorrect[rand_array[2]] = 2;
		boxcount = 3;
	} else if (_questioncount == 9) {
		portraitshakecon = 1;
		portraitshaketimer = 0;
		portraitshakecon2 = 1;
		portraitshaketimer2 = 0;
		pinkportrait2 = 7505;
		pinkportrait = 7354;
		talktimer = 0;
		talktimer2 = 0;
		portrait1_talkspeed = 0.2;
		portrait2_talkspeed = 0.2;
		snd_play(snd_pink_mew, 1, 1.1);
		snd_play_delayed(71, 12, 1, 1.4);
		snd_play(snd_pink_throw);
		snd_play_delayed(722, 8, 1, 0.8);
		second_text = stringsetloc("Prefer Noelle!", "obj_date_controller_slash_Other_11_gml_484_0");
		first_text = stringsetloc("Pay attention to me?", "obj_date_controller_slash_Other_11_gml_485_0");
		choicetext[rand_array[0]] = stringsetloc("Fawn over her", "obj_date_controller_slash_Other_11_gml_487_0");
		choicetext[rand_array[1]] = stringsetloc("Worse than Deer", "obj_date_controller_slash_Other_11_gml_488_0");
		choicetext[rand_array[2]] = stringsetloc("Dote on her", "obj_date_controller_slash_Other_11_gml_489_0");
		choicetextxscale[rand_array[0]] = 50 / string_width(choicetext[rand_array[0]]);
		choicetextxscale[rand_array[1]] = 50 / string_width(choicetext[rand_array[1]]);
		choicetextxscale[rand_array[2]] = 50 / string_width(choicetext[rand_array[2]]);

		if (global.lang == "ja") {
			choicetextxscale[0] = 1;
			choicetextxscale[1] = 1;
			choicetextxscale[2] = 1;
		}

		choiceiscorrect[rand_array[0]] = 1;
		choiceiscorrect[rand_array[1]] = 3;
		choiceiscorrect[rand_array[2]] = 2;
		boxcount = 3;
	} else if (_questioncount == 10) {
		portraitshakecon = 1;
		portraitshaketimer = 0;
		portraitshakecon2 = 1;
		portraitshaketimer2 = 0;
		pinkportrait2 = 7505;
		pinkportrait = 7354;
		talktimer = 0;
		talktimer2 = 0;
		portrait1_talkspeed = 0.2;
		portrait2_talkspeed = 0.2;
		snd_play(snd_pink_mew, 1, 1.1);
		snd_play_delayed(71, 12, 1, 1.4);
		snd_play(snd_pink_throw);
		snd_play_delayed(722, 8, 1, 0.8);
		second_text = stringsetloc("Be a weenie!", "obj_date_controller_slash_Other_11_gml_522_0");
		first_text = stringsetloc("Be honest?", "obj_date_controller_slash_Other_11_gml_523_0");
		choicetext[rand_array[0]] = stringsetloc("Frank", "obj_date_controller_slash_Other_11_gml_525_0");
		choicetext[rand_array[1]] = stringsetloc("Hot dog", "obj_date_controller_slash_Other_11_gml_526_0");
		choicetext[rand_array[2]] = stringsetloc("Serious", "obj_date_controller_slash_Other_11_gml_527_0");
		choicetextxscale[rand_array[0]] = 50 / string_width(choicetext[rand_array[0]]);
		choicetextxscale[rand_array[1]] = 50 / string_width(choicetext[rand_array[1]]);
		choicetextxscale[rand_array[2]] = 50 / string_width(choicetext[rand_array[2]]);

		if (global.lang == "ja") {
			choicetextxscale[0] = 1;
			choicetextxscale[1] = 1;
			choicetextxscale[2] = 1;
		}

		choiceiscorrect[rand_array[0]] = 1;
		choiceiscorrect[rand_array[1]] = 3;
		choiceiscorrect[rand_array[2]] = 2;
		boxcount = 3;
	} else {
		portraitshakecon = 1;
		portraitshaketimer = 0;
		portraitshakecon2 = 1;
		portraitshaketimer2 = 0;
		pinkportrait2 = 7505;
		pinkportrait = 7354;
		talktimer = 0;
		talktimer2 = 0;
		portrait1_talkspeed = 0.2;
		portrait2_talkspeed = 0.2;
		snd_play(snd_pink_mew, 1, 1.1);
		snd_play_delayed(71, 12, 1, 1.4);
		snd_play(snd_pink_throw);
		snd_play_delayed(722, 8, 1, 0.8);
		second_text = stringsetloc("Set wardrobe aflame!", "obj_date_controller_slash_Other_11_gml_560_0");
		first_text = stringsetloc("Coordinate outfits?", "obj_date_controller_slash_Other_11_gml_561_0");
		choicetext[rand_array[0]] = stringsetloc("Match her style", "obj_date_controller_slash_Other_11_gml_563_0");
		choicetext[rand_array[1]] = stringsetloc("Burn her clothes", "obj_date_controller_slash_Other_11_gml_564_0");
		choicetext[rand_array[2]] = stringsetloc("Join her colors", "obj_date_controller_slash_Other_11_gml_565_0");
		choicetextxscale[rand_array[0]] = 50 / string_width(choicetext[rand_array[0]]);
		choicetextxscale[rand_array[1]] = 50 / string_width(choicetext[rand_array[1]]);
		choicetextxscale[rand_array[2]] = 50 / string_width(choicetext[rand_array[2]]);

		if (global.lang == "ja") {
			choicetextxscale[0] = 1;
			choicetextxscale[1] = 1;
			choicetextxscale[2] = 1;
		}

		choiceiscorrect[rand_array[0]] = 1;
		choiceiscorrect[rand_array[1]] = 3;
		choiceiscorrect[rand_array[2]] = 2;
		boxcount = 3;
	}
}

if (obj_pink_enemy.datecount == 4) {
	rr++;

	if (questioncount == 0) {
		choicetext[rand_array[0]] = stringsetloc("I liked it", "obj_date_controller_slash_Other_11_gml_585_0");
		choicetext[rand_array[1]] = stringsetloc("I loved it", "obj_date_controller_slash_Other_11_gml_586_0");
		choicetext[rand_array[2]] = stringsetloc("I got scared", "obj_date_controller_slash_Other_11_gml_587_0");
		choicetextxscale[rand_array[0]] = 2;
		choicetextxscale[rand_array[1]] = 2;
		choicetextxscale[rand_array[2]] = 1;

		if (global.lang == "ja") {
			choicetextxscale[0] = 0.7;
			choicetextxscale[1] = 0.7;
			choicetextxscale[2] = 0.7;
		}

		choiceiscorrect[rand_array[0]] = 4;
		choiceiscorrect[rand_array[1]] = 4;
		choiceiscorrect[rand_array[2]] = 1;
		boxcount = 3;
	}

	if (questioncount == 1) {
		choicetext[rand_array[0]] = stringsetloc("Anyone else's", "obj_date_controller_slash_Other_11_gml_604_0");
		choicetext[rand_array[1]] = stringsetloc("Mine", "obj_date_controller_slash_Other_11_gml_605_0");
		choicetext[rand_array[2]] = stringsetloc("Jealous too", "obj_date_controller_slash_Other_11_gml_606_0");
		choicetextxscale[rand_array[0]] = 1;
		choicetextxscale[rand_array[1]] = 2;
		choicetextxscale[rand_array[2]] = 2;

		if (global.lang == "ja") {
			choicetextxscale[0] = 0.7;
			choicetextxscale[1] = 0.7;
			choicetextxscale[2] = 0.7;
			choicetextyscale[rand_array[0]] = 0.7;
			choicetextyscale[rand_array[1]] = 0.7;
			choicetextyscale[rand_array[2]] = 0.7;
		}

		choiceiscorrect[rand_array[0]] = 1;
		choiceiscorrect[rand_array[1]] = 4;
		choiceiscorrect[rand_array[2]] = 4;
		boxcount = 3;
	}

	if (questioncount == 2) {
		choicetext[rand_array[0]] = stringsetloc("Love us both", "obj_date_controller_slash_Other_11_gml_623_0");
		choicetext[rand_array[1]] = stringsetloc("Ignore your needs", "obj_date_controller_slash_Other_11_gml_624_0");
		choicetext[rand_array[2]] = stringsetloc("Destroy them", "obj_date_controller_slash_Other_11_gml_625_0");
		choicetextxscale[rand_array[0]] = 2;
		choicetextxscale[rand_array[1]] = 1;
		choicetextxscale[rand_array[2]] = 2;

		if (global.lang == "ja") {
			choicetextxscale[0] = 0.7;
			choicetextxscale[1] = 0.7;
			choicetextxscale[2] = 0.7;
			choicetextyscale[rand_array[0]] = 0.7;
			choicetextyscale[rand_array[1]] = 0.7;
			choicetextyscale[rand_array[2]] = 0.7;
		}

		choiceiscorrect[rand_array[0]] = 1;
		choiceiscorrect[rand_array[1]] = 4;
		choiceiscorrect[rand_array[2]] = 4;
		boxcount = 3;
	}
}

drawn_box_text[0] = choicetext[0];
drawn_box_text[1] = choicetext[1];
drawn_box_text[2] = choicetext[2];
drawn_box_text[3] = choicetext[3];
drawn_box_text[4] = choicetext[4];
drawn_box_text[5] = choicetext[5];
drawn_box_text[6] = choicetext[6];
drawn_box_text[7] = choicetext[7];
drawn_box_text[8] = choicetext[8];
drawn_box_text[9] = choicetext[9];
var _rr = 0;

repeat (10) {
	if (choicetextxscale[_rr] > 3)
		choicetextxscale[_rr] = 3;

	_rr++;
}
