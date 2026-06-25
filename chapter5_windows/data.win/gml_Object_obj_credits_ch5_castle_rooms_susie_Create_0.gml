_credits_audio = instance_find(obj_credits_ch5_audio, 0);
_credits_audio.add_event_listener(id);
global.interact = 1;

with (obj_mainchara) {
	freeze = 1;
	cutscene = 1;
	visible = false;
	x = -100;
	y = -100;
}

con = 0;
customcon = 0;
_susie_marker = scr_dark_marker(166, 150, spr_susie_sleep);

with (_susie_marker)
	scr_depth();

emit_event = function(arg0) {
	if (arg0 != "timestamp_changed")
		exit;

	if (_credits_audio.get_timestamp() == 88.58) {
		_credits_audio.remove_event_listener(id);
		instance_create(0, 0, obj_persistentfadein);
		room_goto(room_schooldoor);
	}
};
