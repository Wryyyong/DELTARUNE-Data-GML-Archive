if (con == 0) {
	if (y > obj_growtangle.y) {
		setxy(x - footoffsetx, y + footoffsety + floatheight);
		scr_lerpvar("y", y, y - floatheight, 10, 2, "in");
		image_yscale = -2;
	} else {
		setxy(x - footoffsetx, y - footoffsety - floatheight);
		scr_lerpvar("y", y, y + floatheight, 10, 2, "in");
		image_yscale = 2;
	}

	scr_script_delayed(scr_var, 12, "createbullet", 1);
	scr_lerpvar("image_alpha", 0, 0.5, 10, 2, "in");
	scr_script_delayed(scr_var, 16, "con", 2);
	con = 999;
}

if (con == 2) {
	if (image_yscale > 0) {
		scr_lerpvar("image_alpha", 0.5, 0, 10, 2, "in");
		scr_lerpvar("y", y, y - floatheight, 10, 2, "out");
		scr_script_delayed(scr_var, 15, "con", 1);
	} else {
		scr_lerpvar("image_alpha", 0.5, 0, 10, 2, "in");
		scr_lerpvar("y", y, y + floatheight, 10, 2, "out");
		scr_script_delayed(scr_var, 15, "con", 1);
	}

	con = -1;
}

if (createbullet == 1) {
	var ycreate = y + footoffsety;

	if (image_yscale < 0)
		ycreate = y - footoffsety;

	if (i_ex(obj_dbulletcontroller))
		bullet = instance_create(x + footoffsetx, ycreate, obj_attack_blue_flowerbullet);

	bullet.type = type;
	bullet.bulletCount = bulletCount;
	bullet.flowerwait = flowerwait;
	bulspeed = 1;
	bulfrict = -0.25;
	ripple = instance_create(x + footoffsetx, ycreate, obj_effect_ripple);
	createbullet = 0;
}
