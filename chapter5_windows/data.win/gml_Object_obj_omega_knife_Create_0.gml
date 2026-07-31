event_inherited();
destroyonhit = 0;
wall_destroy = 0;
image_alpha = 0;
looplocked = false;
alphamult = 1;
done = false;
active = false;
alphamod = 0;
scr_lerpvar("alphamod", 0, 3, 20);
alarm[0] = 30;
scr_bullet_inherit_from(id, 822, -1, 2);
damage = 109;

if (global.encounterno == 220) {
	damage = 62;

	if (global.tempflag[51] > 7)
		damage -= 5;

	if (global.tempflag[51] > 8)
		damage -= 5;

	if (global.tempflag[51] > 9)
		damage -= 5;

	if (global.tempflag[51] > 10)
		damage -= 5;
}
