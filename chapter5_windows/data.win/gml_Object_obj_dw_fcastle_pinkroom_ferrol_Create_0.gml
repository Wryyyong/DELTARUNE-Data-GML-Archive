cliffs = false;

with (obj_dw_cliff_silver_hammer)
	other.cliffs = true;

var alt = cliffs;
vol = 1;

if (!alt) {
	ferrol = scr_makenpc_fromasset(findsprite(spr_npc_ferroll_idle));
} else {
	ferrol = scr_makenpc_fromasset(findsprite(spr_npc_ferroll_hammer));

	with (ferrol) {
		markerstick = false;
		scr_sizeexact(65, 52);
		x += 32;
		y += 65;
	}
}

with (ferrol) {
	bought = false;

	with (marker) {
		sprite_index = spr_npc_ferroll_idle;
		image_index = 0;
		image_speed = 1/15;
	}

	coincheck = function() {
		haveallcoins = false;
		coincount = 19;
		gardencount = scr_flag_get_ext(1825, 0) + scr_flag_get_ext(1442, 9) + scr_flag_get(1827) + scr_flag_get(1304);
		cliffscount = scr_flag_get_ext(1310, 4) + scr_flag_get_ext(1731, 16) + scr_flag_get_ext(1731, 17) + scr_flag_get_ext(1859, 10);
		fcastlercount = scr_flag_get(1835) + scr_flag_get(1836) + scr_flag_get(1840) + scr_flag_get(1875) + scr_flag_get_ext(1310, 3) + scr_flag_get_ext(1317, 5) + scr_flag_get_ext(1318, 10);
		fcastlelcount = scr_flag_get_ext(1310, 1) + scr_flag_get_ext(1310, 2);
		fcastletcount = scr_flag_get_ext(1845, 1) + scr_flag_get_ext(1818, 10);
		remainingcoins = abs((gardencount + cliffscount + fcastlercount + fcastlelcount + fcastletcount) - coincount);
		show_debug_message_concat("remainingcoins=", remainingcoins);

		if ((gardencount + cliffscount + fcastlercount + fcastlelcount + fcastletcount) == coincount)
			haveallcoins = true;
	};

	coincheck();
}
