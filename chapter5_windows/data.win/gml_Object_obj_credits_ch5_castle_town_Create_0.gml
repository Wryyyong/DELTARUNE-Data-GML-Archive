_credits_audio = instance_find(obj_credits_ch5_audio, 0);
_credits_audio.add_event_listener(id);
global.interact = 1;

with (obj_mainchara) {
	visible = false;
	x = 740;
	y = 540;
}

var dozer_marker = scr_dark_marker(670, 494, spr_dogdozer);

with (dozer_marker) {
	scr_flip("x");
	scr_depth();
}

var elegance_marker = scr_dark_marker(587, 540, spr_npc_mr_elegance_construction);

with (elegance_marker) {
	depth = 79990;
	scr_script_repeat(function() {
		var anim_speed = (image_speed == 0) ? 0.2 : 0;
		image_speed = anim_speed;
	}, -1, 30);
}

var swatch_marker = scr_dark_marker(760, 630, spr_npc_swatchling_sweep_walk);

with (swatch_marker) {
	x -= 300;
	image_speed = 0.2;
	scr_script_repeat(function() {
		scr_flip("x");
		var x_offset = (x >= xstart) ? (xstart - 300) : (xstart + 300);
		scr_lerpvar("x", x, x_offset, 90);
	}, -1, 91);
	scr_depth();
}

_lancer_marker = scr_dark_marker(493, 534, spr_lancer_reach_sign);

with (_lancer_marker) {
	image_speed = 0.1;
	depth = 79990;
}

_susie_marker = scr_dark_marker(718, 614, spr_susie_diagonal_point);

with (_susie_marker)
	scr_depth();

_ralsei_marker = scr_dark_marker(850, 544, spr_ralsei_decorate_tree);

with (_ralsei_marker)
	scr_depth();

con = 0;
customcon = 0;

emit_event = function(arg0) {
	if (arg0 != "timestamp_changed")
		exit;

	if (_credits_audio.get_timestamp() == 72.14) {
		_credits_audio.remove_event_listener(id);
		instance_create(0, 0, obj_persistentfadein);
		room_goto(room_dw_ralsei_castle_front);
	}
};
