turnofflayers("CUTSCENE");
layer_set_visible("DEBUG_ASSETS", 0);

if (scr_debug())
	scr_setparty(1, 1);

con = 0;
customcon = 0;
timer = 0;
init = 0;
battlesetup = false;
tempflag_index = 59;
layer_set_visible("NPCs", 0);
plot_check_on = true;
plot_on_completion = 360;

if (plot_check_on == false || global.plot < plot_on_completion) {
} else {
	show_debug_message_concat("cutscene not available.");
	con = 999;
}

make_choice = function(arg0 = 1) {
	var d = d_make();
	d.side = arg0;
};

blades_left = function() {
	var _target = dagger_pos2;
	var _xx = _target.x - 15;
	_xx += sprite_get_width(_target.sprite_index);
	var count = 5;
	snd_play(snd_swing, 0.7, 0.7);
	snd_play(snd_swing, 0.6, 1.8);

	for (var i = 0; i < count; i++) {
		var angle = 180;
		var dist = 60;
		var _xadjust = -sin((i / (count - 1)) * pi) * 60;
		show_debug_message_concat((i / count) - 1);
		show_debug_message_concat(_xadjust);
		var xloc = _xx + lengthdir_x(dist * 2, angle) + _xadjust;
		var yloc = _target.y + lengthdir_y(dist * 3, angle) + (i * 20);
		var endxloc = _xx + lengthdir_x(dist + 30, angle) + _xadjust;
		var endyloc = _target.y + lengthdir_y(dist + 12, angle) + (i * 20);
		var _knife = scr_marker_ext(xloc, yloc, spr_attack_knifefan, 1, 1);

		with (_knife) {
			depth = 30000;
			image_alpha = 0;
			image_angle = angle;
			scr_lerpvar("x", x, endxloc, 8, -1, "out");
			scr_lerpvar("y", y, endyloc, 8, 2, "out");
			scr_lerpvar("image_alpha", 0, 1, 4);
		}

		array_push(knives, _knife);
	}
};

blades_right = function() {
	var _target = dagger_pos2;
	var _xx = _target.x + 15;
	_xx += sprite_get_width(_target.sprite_index);
	var count = 5;
	snd_play(snd_swing, 0.7, 0.7);
	snd_play(snd_swing, 0.6, 1.8);

	for (var i = 0; i < count; i++) {
		var angle = 0;
		var dist = 60;
		var _xadjust = sin((i / (count - 1)) * pi) * 60;
		show_debug_message_concat((i / count) - 1);
		show_debug_message_concat(_xadjust);
		var xloc = _xx + lengthdir_x(dist * 2, angle) + _xadjust;
		var yloc = _target.y + lengthdir_y(dist * 3, angle) + (i * 20);
		var endxloc = _xx + lengthdir_x(dist + 30, angle) + _xadjust;
		var endyloc = _target.y + lengthdir_y(dist + 12, angle) + (i * 20);
		var _knife = scr_marker_ext(xloc, yloc, spr_attack_knifefan, 1, 1);

		with (_knife) {
			depth = 30000;
			image_alpha = 0;
			image_angle = angle;
			scr_lerpvar("x", x, endxloc, 8, -1, "out");
			scr_lerpvar("y", y, endyloc, 8, 2, "out");
			scr_lerpvar("image_alpha", 0, 1, 4);
		}

		array_push(knives, _knife);
	}
};

blades_top = function() {
	knives = [];
	var _target = dagger_pos;
	var _xx = _target.x;
	_xx += sprite_get_width(_target.sprite_index);
	var count = 7;
	snd_play(snd_swing, 0.7, 0.7);
	snd_play(snd_swing, 0.6, 1.8);

	for (var i = 0; i < count; i++) {
		var angle = ((i + 1) * (180 / count)) - 10;
		var dist = 60;
		var xloc = _xx + lengthdir_x(dist * 2, angle);
		var yloc = _target.y + lengthdir_y(dist * 3, angle);
		var endxloc = _xx + lengthdir_x(dist + 30, angle);
		var endyloc = _target.y + lengthdir_y(dist + 12, angle);
		knives[i] = scr_marker_ext(xloc, yloc, spr_attack_knifefan, 1, 1);

		with (knives[i]) {
			depth = 30000;
			image_alpha = 0;
			image_angle = point_direction(xloc, yloc, _xx, _target.y + 100) + 180;
			scr_lerpvar("x", x, endxloc, 8, -1, "out");
			scr_lerpvar("y", y, endyloc, 8, 2, "out");
			scr_lerpvar("image_alpha", 0, 1, 4);
		}
	}
};
