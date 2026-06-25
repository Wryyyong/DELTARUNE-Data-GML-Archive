global.interact = 1;
_credits_audio = instance_find(obj_credits_ch5_audio, 0);
_credits_audio.add_event_listener(id);

with (obj_mainchara) {
	freeze = 1;
	cutscene = 1;
	visible = false;
	x = -100;
	y = -100;
}

_queen_marker = scr_dark_marker(280, 85, spr_queen_walk_down);

with (_queen_marker)
	scr_depth();

_lancer_marker = scr_dark_marker(220, 141, spr_lancer_wave);

with (_lancer_marker) {
	scr_depth();
	scr_lerpvar("image_index", 0, 8, 30);
}

_ralsei_marker = scr_dark_marker(340, 127, spr_ralsei_walk_down);

with (_ralsei_marker)
	scr_depth();

_elegance_marker = scr_dark_marker(390, 57, spr_npc_mrelegance);

with (_elegance_marker) {
	image_blend = merge_color(c_black, c_white, 0.6);
	scr_depth();
}

_rudinn_marker = scr_dark_marker(322, 40, spr_diamondm_idle);

with (_rudinn_marker) {
	image_blend = merge_color(c_black, c_white, 0.6);
	image_speed = 0.2;
	scr_depth();
}

_hathy_marker = scr_dark_marker(281, -14, spr_heartenemy_overworld);

with (_hathy_marker) {
	image_blend = merge_color(c_black, c_white, 0.6);
	image_speed = 0.2;
	scr_depth();
}

_ruru_marker = scr_dark_marker(373, -10, spr_rurus_idle);

with (_ruru_marker) {
	image_blend = merge_color(c_black, c_white, 0.6);
	scr_depth();
}

_rabbick_marker = scr_dark_marker(346, -45, spr_npc_rabbick_clean);

with (_rabbick_marker) {
	image_blend = merge_color(c_black, c_white, 0.6);
	scr_depth();
}

if (scr_enemyrecruitcheck("sha")) {
	_shadow_marker = scr_dark_marker(220, 50, spr_npc_shadowguy_cat_dance);

	with (_shadow_marker)
		scr_flip("x");

	_shadow_marker.image_speed = 0.2;

	with (_shadow_marker) {
		image_blend = merge_color(c_black, c_white, 0.6);
		scr_depth();
	}
}

if (scr_recruited_all()) {
	_nubert_marker = scr_dark_marker(386, 90, spr_npc_nubert_super);

	with (_nubert_marker) {
		image_blend = merge_color(c_black, c_white, 0.6);
		scr_depth();
	}
}

if (scr_enemyrecruitcheck("swa")) {
	_swatch_marker = scr_dark_marker(180, 10, spr_npc_swatchling_down);

	with (_swatch_marker) {
		image_blend = merge_color(c_black, c_white, 0.6);
		scr_depth();
	}
}

if (scr_enemyrecruitcheck("tas")) {
	_tasque_marker = scr_dark_marker(200, -12, spr_tasque_idle_flipped);

	with (_tasque_marker) {
		image_blend = merge_color(c_black, c_white, 0.6);
		scr_depth();
	}
}

if (scr_enemyrecruitcheck("star")) {
	_sw_marker = scr_dark_marker(165, 105, spr_npc_originalstarwalker);

	with (_sw_marker) {
		image_blend = merge_color(c_black, c_white, 0.6);
		scr_depth();
	}
}

con = 0;
customcon = 0;

emit_event = function(arg0) {
	if (arg0 != "timestamp_changed")
		exit;

	if (_credits_audio.get_timestamp() == 68.26) {
		_credits_audio.remove_event_listener(id);
		instance_create(0, 0, obj_persistentfadein);
		room_goto(room_dw_castle_town);
	}
};
