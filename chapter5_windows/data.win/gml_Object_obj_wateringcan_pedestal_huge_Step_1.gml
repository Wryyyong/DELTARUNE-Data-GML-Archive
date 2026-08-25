if (con == 1) {
	cutscene_master = scr_cutscene_make();
	scr_maincharacters_actors();
	con = 2;
	var targetposx = watering_can_x;
	var targetposy = (watering_can_y - 8) + 14;
	var can_dip = 20;
	targetx = targetposx;
	lastx = targetposx;
	targety = targetposy + can_dip;
	c_sel(kr);
	c_walkdirect(targetposx - 18, targetposy + can_dip, 20);
	c_sel(ra);
	c_walkdirect((targetposx - 18) + 40, (targetposy - 12) + can_dip, 20);
	c_sel(su);
	c_walkdirect(targetposx - 18 - 40, (targetposy - 14) + can_dip, 20);
	c_wait(10);
	c_snd_play_x(snd_item, 1, 0.5);
	c_var_instance(id, "watercan_bounce", 1);
	c_wait(10);
	c_pannable(1);
	global.menuno = -1;
	c_panobj(kr_actor, 5);
	c_sel(kr);
	c_sprite(spr_kris_walkd_hold);
	c_sel(su);
	c_sprite(spr_susie_walkd_hold);
	c_sel(ra);
	c_sprite(spr_ralsei_walkd_hold);
	c_wait(8);
	c_pannable(0);
	c_actortokris();
	c_actortocaterpillar();
	c_terminatekillactors();
}

if (con == 4) {
	holding_huge_watering_can = false;
	cutscene_master = scr_cutscene_make();
	scr_maincharacters_actors();
	con = 5;
	lastx = watering_can_x;
	targetx = x + (0.5 * sprite_width);
	targety = y + 6;
	c_sel(kr);
	c_facing("u");
	c_sel(ra);
	c_facing("u");
	c_setxy(obj_mainchara.x + 40, obj_mainchara.y - 12);
	c_sel(su);
	c_facing("u");
	c_setxy(obj_mainchara.x - 40, obj_mainchara.y - 14);
	c_wait(10);
	c_snd_play_x(snd_item, 1, 0.25);
	c_var_instance(id, "watercan_bounce", 1);
	c_wait(10);
	c_sel(kr);
	c_facing("d");
	c_wait(8);
	c_actortokris();
	c_actortocaterpillar();
	c_terminatekillactors();
}

if (holding_huge_watering_can) {
	mainchara_last_x = obj_mainchara.x;
	mainchara_last_y = obj_mainchara.y;
}

if (watercan_bounce > 0) {
	if (watercan_bounce < 10) {
		watering_can_x = lastx + (((targetx - lastx) / 10) * watercan_bounce);
		watering_can_y -= ((10 - watercan_bounce) * 0.5);
	} else {
		watering_can_y += ((watercan_bounce - 10) * 0.75);
	}

	watercan_bounce += 1;

	if (watering_can_y >= targety && watercan_bounce >= 10) {
		watering_can_x = targetx;
		watering_can_y = targety;
		watercan_bounce = 0;
		snd_play(snd_locker);
		scr_shakescreen();
	}
}
