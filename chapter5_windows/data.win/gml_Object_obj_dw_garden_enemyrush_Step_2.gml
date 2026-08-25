if (bcon > 0) {
	with (obj_marker) {
		if (sprite_index == spr_ralseir || sprite_index == spr_ralseil || sprite_index == spr_ralseiu || sprite_index == spr_ralseid)
			visible = false;
	}

	with (obj_afterimage) {
		if (sprite_index == spr_ralseir || sprite_index == spr_ralseil || sprite_index == spr_ralseiu || sprite_index == spr_ralseid)
			visible = false;
	}

	with (obj_heroralsei)
		visible = false;

	with (obj_caterpillarchara) {
		if (name == "ralsei")
			visible = false;
	}
}

var sustart = findspriteinfo(spr_susie_shock_r, "CUT_AFTERBATTLE1");

if (bcon == 3) {
	bcon = 3.01;
	btimer = 0;
}

if (bcon == 3.01) {
	global.myfight = 1;
	global.charturn = 3;
	btimer++;

	if (btimer == 15)
		bcon = 3.1;
}

if (bcon == 9.99) {
	with (obj_battlecontroller)
		skipvictory = true;

	global.cinstance[0].rsprite = spr_susie_sheeh;
	var krstart = findspriteinfo(spr_krisl_dark, "CUT_AFTERBATTLE1");
	var flstart = findspriteinfo(spr_flowery_pose_point_cooler, "CUT_AFTERBATTLE1", #FF0033);
	setxy(krstart.x, krstart.y, 1198);
	setxy(sustart.x, sustart.y, 1389);
	flowerycaterpillar.follow = false;
	setxy(flstart.x, flstart.y, flowerycaterpillar);

	with (obj_caterpillarchara) {
		follow = false;
		scr_caterpillar_facing(1);
	}

	with (obj_chaseenemy)
		instance_destroy();

	rahatnpc.marker.image_index = 0;
	safe_delete(grumbleflower);
	safe_delete(grumble);

	with (door)
		image_index = 1;

	with (plaque) {
		safe_delete(sparkle);
		safe_delete(marker);
		instance_destroy();
	}

	scr_wincombat();
	obj_mainchara.cutscene = 1;
	bcon = 10;
}

if (bcon == 10) {
	if (instance_exists(obj_battleback)) {
		global.interact = 1;

		if (obj_battleback.destroy == 1) {
			global.facing = 1;
			var cam = findspriteinfo(spr_debug_cameraregionpreview, "CUT_AFTERBATTLE1", c_red);
			scr_pan_lerp(cam.x, cam.y, 24);
			var targ = -4;

			with (flowerycaterpillar)
				targ = id;

			with (flowerybattle) {
				scr_lerpvar("x", x, targ.x, 10);
				scr_lerpvar("y", y, targ.y, 10);
			}

			bcon = 11;
			scr_delay_var("bcon", 12, 25);
		}
	}
}

if (bcon == 11) {
	with (obj_mainchara) {
		cutscene = true;
		freeze = 1;
	}

	global.interact = 1;
}

if (bcon == 12) {
	scr_delay_var("cutscene", 7, 1);
	bcon = 0;
	scr_doom(flowerybattle, 1);
	setparty(1, 1);

	with (obj_caterpillarchara) {
		sprite_index = spr_pxwhite;

		if (name == "susie") {
			sprite_index = spr_susie_sheeh;
			setxy(sustart.x, sustart.y, id);
		} else {
			visible = false;
			setxy(999999, 9);
		}
	}
}

if (stayinteract) {
	with (obj_mainchara)
		threebuffer = 20;

	global.interact = 1;

	with (obj_darkcontroller)
		charcon = 0;
}
