if (teleport_to_extflag == "")
	exit;

var xdiff = 0;
var ydiff = 0;

with (obj_plat_loopboundary) {
	if (extflag == other.teleport_to_extflag) {
		xdiff = x - other.x;
		ydiff = y - other.y;
	}
}

if (xdiff == 0 && ydiff == 0)
	exit;

with (obj_parallax_cliffs) {
	for (var i = 0; i < array_length(struct_bgs); i++) {
		struct_bgs[i].xoffset += xdiff * (1 - struct_bgs[i].xpara);
		struct_bgs[i].yoffset -= ydiff;
	}
}

with (obj_parallax_background) {
	for (var i = 0; i < array_length(layers); i++) {
		layers[i].xoffset += xdiff * (1 - layers[i].xpara);
		layers[i].yoffset -= ydiff;
	}
}

with (obj_plat_player) {
	x += xdiff;
	y += ydiff;
}

with (obj_plat_playerheart) {
	x += xdiff;
	y += ydiff;
}

with (obj_plat_npc) {
	if (variable_instance_exists(id, "loop")) {
		x += xdiff;
		y += ydiff;
	}
}

with (obj_afterimage_onecolor) {
	x += xdiff;
	y += ydiff;
}

with (obj_plat_vfx) {
	x += xdiff;
	y += ydiff;
}

with (obj_plat_bullet) {
	x += xdiff;
	y += ydiff;
}

with (obj_plat_dash_aqua) {
	if (con > 0) {
		x += xdiff;
		y += ydiff;
	}
}

with (obj_dmgwriter) {
	x += xdiff;
	y += ydiff;
}

with (obj_marker_fancy) {
	if (variable_instance_exists(id, "loops")) {
		xstart += xdiff;
		x += xdiff;
		y += ydiff;
	}
}

with (obj_plat_windswirl) {
	x += xdiff;
	y += ydiff;
	var arrlen = array_length(points);

	for (var i = 0; i < arrlen; i++) {
		points[i][0] += xdiff;
		points[i][1] += ydiff;
	}
}

with (obj_plat_follower) {
	x += xdiff;
	y += ydiff;

	for (var i = 0; i < position_history_length; i += 1) {
		remx[i] += xdiff;
		remy[i] += ydiff;
	}
}
