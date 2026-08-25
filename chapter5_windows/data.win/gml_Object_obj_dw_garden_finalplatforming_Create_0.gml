con = 0;
timer = 0;
init = 0;
econ = 0;
musvol = 1;
muscon = 0;
platremindercon = 0;
platremindertimer = 0;
platmus_con = 0;
music_state = 0;
music_bottom_y = 0;
music_top_y = 0;
music_switch_y = 0;
actdialoguer = -4;
marker_manager = instance_create(0, 0, obj_plat_marker_sequence_manager);

dont_know_acting_activate = function() {
	if (platremindercon == 0) {
		platremindercon = 1;
		platremindertimer = 0;
	}
};

dont_know_acting_deactivate = function() {
	if (platremindercon == 1)
		platremindercon = 0;
};

marker_manager.register_event(255, 2, dont_know_acting_activate);
marker_manager.register_event(255, 1, dont_know_acting_deactivate);
susietalked = false;
turnofflayers("CUTSCENE");
