con = 0;
timer = 0;
phase = 1;
yoffset = 0;
targets = [];
lanterns = [];
next_lanterns = [];
timeleft = 600;
counts_down = 0;
count_up = scr_flag_get_ext(1399, 0, 2) >= 2;

if (count_up)
	timeleft = 0;

act_lenient = 30;
timer_x = 65;
timer_y = 580;
lasttimer_x = 0;
lasttimer_y = 0;
timer_follow_mode = true;
timer_failcount = 0;
timer_failtimer = timeleft;
timer_takeoff_mode = false;
timer_puzzle_phase = 0;
timer_stepsound_play = false;
timer_state = 0;
timer_bonus_alpha = 0;
timer_bonus_col = 65280;
timer_bonus_delay = 0;
timer_bonus_delay_amount_frames = 8;
timer_tick = 0;
timer_timer = 0;
timer_nottriedyet = true;
timer_frame = 3;
timer_stillflying = false;
timer_showfinaltime = 0;
timer_startuptime = 3;
timer_mainsprite = 7757;
timer_cutscene_mode = 0;
timer_introcutscene = 0;
remaining_bread = 0;
init = 0;
won_challenge = 0;
depth = 5050;

activate_timer = function() {
	scr_lerpvar("timer_x", timer_x, 65, 30, 1, "out");
	scr_lerpvar("timer_y", timer_y, 320, 30, 1, "out");
	timer_cutscene_mode = 1;
};

activate_timer();

give_up = function() {
	if (button1_p()) {
		timeleft = 2970;
		counts_down = false;
		con = -1;
	}

	with (obj_dw_garden_hopschef)
		bread_sequence_end(false);
};

best_time = global.flag[1858];
su_act = scr_configure_platmode_act(give_up, "all", stringsetloc("Quit", "obj_plat_bread_manager_slash_Create_0_gml_78_0"), stringsetsubloc("Press ~1 to quit", scr_get_input_name(4), "obj_plat_bread_manager_slash_Create_0_gml_78_1"));
su_act.active = true;
su_act.button1_activated = true;
su_act.blocked = false;
