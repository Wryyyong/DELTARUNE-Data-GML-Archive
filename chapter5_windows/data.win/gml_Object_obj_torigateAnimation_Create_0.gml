con = 0;
timer = 0;
init = 0;
siner = 0;
roomphase = 0;
turnofflayers("CUT");
turnofflayers("debug");

if (scr_debug()) {
	if (keyboard_check(ord("P"))) {
	}
}

var _tori = findsprite(spr_torigate);
tori = [];

for (var i = 0; i < 3; i++) {
	var tp = scr_marker_fromasset(_tori);
	tp.image_index = i + 1;
	tp.image_speed = 0;
	scr_depth(tp, i * 100);
	array_push(tori, tp);
}

tori[0].depth = 999990;
kris = scr_marker_fromasset(findsprite(spr_krisr_dark), undefined, 1);
ralsei = scr_marker_fromasset(findsprite(spr_ralseir), undefined, 1);
susie = scr_marker_fromasset(findsprite(spr_susie_walk_right_dw), undefined, 1);

with (obj_marker)
	image_speed = 0;
