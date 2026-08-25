if (con == 0) {
	var howlong = 15;

	var doreset = function() {
		organikk1.myinteract = 0;
		organikk2.myinteract = 0;
		con = 0;
	};

	if (organikk1.myinteract != 0) {
		con = 1;
		snd_play(snd_conversion1, undefined, random_range(0.95, 1.1));
		delay_function(doreset, howlong);
		scr_lerpvar("o1red", o1red, 1, howlong, 1, "out");
		scr_lerpvar("o2red", o2red, 1, howlong, 1, "out");

		with (organikk1.marker)
			scr_animate_time(howlong - 2, 5);
	} else if (organikk2.myinteract != 0) {
		con = 1;
		snd_play(snd_conversion2, undefined, random_range(0.95, 1.1));
		delay_function(doreset, howlong);
		scr_lerpvar("o1red", o1red, 0, howlong, 1, "out");
		scr_lerpvar("o2red", o2red, 0, howlong, 1, "out");

		with (organikk2.marker)
			scr_animate_time(howlong - 2, 5);
	}
}
