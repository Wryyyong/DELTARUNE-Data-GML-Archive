scr_depth();

if (!bust && i_ex(obj_mainchara_dash) && !obj_mainchara_dash.impacted) {
	if (collision_rectangle(bbox_left - 20, bbox_top - 20, bbox_right + 20, bbox_bottom + 20, obj_mainchara_dash, false, true))
		event_user(11);
}
