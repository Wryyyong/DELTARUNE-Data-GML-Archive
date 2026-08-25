event_inherited();

if (scr_flag_get(1311) == 1) {
	climbsprite = 323;
	chargelsprite = 4205;
	chargersprite = 5939;
	jumpsprite = spr_ralsei_climb_jump;
} else {
	climbsprite = 6791;
	chargelsprite = 4205;
	chargersprite = 5939;
	jumpsprite = spr_ralsei_climb_jump;
}

name = "ralsei";
startdelay = 1;
target = 2;
