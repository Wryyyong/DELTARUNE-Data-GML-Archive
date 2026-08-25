function scr_platmode_talk(arg0, arg1, arg2, arg3 = true, arg4 = "", arg5 = false) {
	var sequencer = obj_plat_dialogue_sequencer;

	if (!i_ex(obj_plat_dialogue_sequencer))
		sequencer = instance_create(0, 0, obj_plat_dialogue_sequencer);

	sequencer.add_message(arg0, arg1, arg2, arg3, arg4, arg5);
}
