if (mode == 2)
	exit;

instance_destroy();
touchsprite = spr_shinobeetle_hurt;
whichmonster = 0;
myencounter = 203;
scr_plat_encounter(self);
