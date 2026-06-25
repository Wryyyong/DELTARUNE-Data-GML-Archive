if (con == 2)
	exit;

if (standby)
	exit;

con = 1;
timer = 0;
hspeed = 0;
vspeed = 0;
scr_shakeobj();
scr_oflash();

with (instance_place(x, y, obj_plat_fusumawall)) {
	if (extflag == "bouncy")
		other.fusuma_bounce = true;
}

if (place_meeting(x, y, obj_plat_block) || fusuma_bounce) {
	event_user(9);
	hit_angle = direction;
}

stun();
