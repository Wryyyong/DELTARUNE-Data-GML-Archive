_credits_audio = instance_find(obj_credits_ch5_audio, 0);
_credits_audio.add_event_listener(id);
global.interact = 1;

with (obj_mainchara) {
	visible = false;
	y -= 260;
	x -= 2;
}

con = 0;
customcon = 0;
var welcome_sign = scr_dark_marker(384, 85, scr_84_get_sprite("spr_dw_castle_welcome_sign"));

with (welcome_sign)
	scr_depth();

_lancer_marker = scr_dark_marker(615, 182, spr_rouxls_lancer_ladder);

with (_lancer_marker) {
	image_speed = 0.1;
	scr_depth();
}

_susie_marker = scr_dark_marker(359, 168, spr_susie_reach_sign);

with (_susie_marker) {
	image_speed = 0.1;
	scr_depth();
}

var ladder_marker = scr_dark_marker(345, 249, spr_castle_town_ladder);

with (ladder_marker)
	scr_depth();

if (scr_enemyrecruitcheck("sha")) {
	var shadowguy_marker = scr_dark_marker(285, 229, spr_shadow_guy_hold_ladder);
	shadowguy_marker.depth = ladder_marker.depth - 10;
}

emit_event = function(arg0) {
	if (arg0 != "timestamp_changed")
		exit;

	if (_credits_audio.get_timestamp() == 75.98) {
		_credits_audio.remove_event_listener(id);
		instance_create(0, 0, obj_persistentfadein);
		room_goto(room_dw_ralsei_castle_2f);
	}
};
