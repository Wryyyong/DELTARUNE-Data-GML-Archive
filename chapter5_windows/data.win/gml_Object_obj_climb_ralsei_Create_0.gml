event_inherited();

if (scr_flag_get(1311) == 1) {
	climbsprite = 323;
	chargelsprite = 4206;
	chargersprite = 5940;
	jumpsprite = spr_ralsei_climb_jump;
} else {
	climbsprite = 6792;
	chargelsprite = 4206;
	chargersprite = 5940;
	jumpsprite = spr_ralsei_climb_jump;
}

name = "ralsei";
startdelay = 1;
target = 2;
