if (con < 0)
	exit;

if (con == 0 && global.interact == 0) {
	con = 1;
	alarm[0] = 1;
	global.interact = 1;
	global.facing = 0;
}

if (con == 2) {
	con = 3;
	var ralsei_sleep_sprite = (scr_flag_get(307) == 1) ? 3418 : 6066;
	cutscene_master = scr_cutscene_make();
	scr_maincharacters_actors();
	c_sel(kr);
	c_sprite(spr_flowerbed_kris_sleep);
	c_setxy(400, 180);
	c_sel(su);
	c_autowalk(0);
	c_sprite(spr_flowerbed_susie_sleep);
	c_imagespeed(0.04);
	c_setxy(520, 180);
	c_sel(ra);
	c_sprite(ralsei_sleep_sprite);
	c_setxy(640, 180);
	c_wait(60);
	c_customfunc(function() {
		susie_snore_start();

		with (obj_border_controller)
			show_border(0.022222222222222223);
	});
	c_var_lerp_instance(_blackall, "image_alpha", 1, 0, 45);
	c_pannable(1);
	c_pan(256, cameray(), 45);
	c_wait(30);
	c_var_instance(id, "_button_prompt", true);
	c_waitcustom();
}

if (_button_prompt && customcon == 1) {
	if (sunkus_kb_check_pressed(vk_anykey) || scr_gamepad_check_any()) {
		_button_prompt = false;
		con = 10;
	}
}

if (con == 10 && !d_ex() && customcon == 1) {
	con = 100;
	customcon = 0;
	var ralsei_wake_sprite = (scr_flag_get(307) == 1) ? 7655 : 1142;
	c_waitcustom_end();
	c_customfunc(function() {
		susie_snore_stop();
	});
	c_sel(ra);
	c_sprite(ralsei_wake_sprite);
	c_sel(su);
	c_sprite(spr_flowerbed_susie_wake);
	c_halt();
	c_wait(2);
	c_imageindex(1);
	c_wait(30);
	c_snd_play(snd_jump);
	c_sel(kr);
	c_autowalk(0);
	c_sprite(spr_kris_jump_ball);
	c_addxy(40, 1);
	c_imagespeed(1);
	c_jump(430, 275, 10, 24);
	c_sel(su);
	c_autowalk(0);
	c_sprite(spr_susie_dw_jump_ball);
	c_addxy(40, 1);
	c_imagespeed(1);
	c_jump(546, 263, 10, 24);
	c_sel(ra);
	c_autowalk(0);
	c_sprite(spr_ralsei_jump_ball_hat);
	c_addxy(40, 1);
	c_imagespeed(1);
	c_jump(676, 266, 10, 24);
	c_wait(24);
	c_snd_play(snd_noise);
	c_sel(kr);
	c_sprite(spr_kris_dw_landed);
	c_halt();
	c_shakeobj();
	c_sel(su);
	c_sprite(spr_susie_dw_landed);
	c_halt();
	c_shakeobj();
	c_sel(ra);
	c_sprite(spr_ralsei_hat_landed_stand);
	c_halt();
	c_shakeobj();
	c_mus2("initloop", "birds_ch5.ogg", 0);
	c_mus2("volume", 0, 0);
	c_mus2("volume", 1, 30);
	c_wait(30);
	c_sel(kr);
	c_lerp_var_instance(kr_actor, "image_index", 0, 2, 12);
	c_delayfacing(17, "d");
	c_delaycmd(17, "addxy", 8, 4);
	c_sel(su);
	c_lerp_var_instance(su_actor, "image_index", 0, 2, 12);
	c_delayfacing(17, "d");
	c_delaycmd(17, "addxy", 10, 0);
	c_sel(ra);
	c_lerp_var_instance(ra_actor, "image_index", 0, 2, 12);
	c_delayfacing(17, "d");
	c_delaycmd(17, "imageindex", 0);
	c_wait(17);
	c_pannable(1);
	c_panobj(kr_actor, 20);
	c_wait(21);
	c_pannable(0);
	c_sel(kr);
	c_facing("d");
	c_actortokris();
	c_actortocaterpillar();
	c_terminatekillactors();
}

if (con == 100 && !d_ex() && !i_ex(obj_cutscene_master)) {
	con = -1;
	global.interact = 0;
}
