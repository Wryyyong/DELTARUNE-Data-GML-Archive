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

var cx = camerax();

with (obj_dw_cliffs_tallgrass) {
	if (x >= (cx - 180)) {
		if (sibling == -4)
			sibling = instance_place(x + xdiff, y + ydiff, object_index);

		with (sibling) {
			was_cut = other.was_cut;
			sprite_index = other.sprite_index;
		}
	}
}

with (obj_parallax_cliffs) {
	var _layers = array_length(struct_bgs);

	for (var i = 0; i < _layers; i++) {
		struct_bgs[i].xoffset += xdiff * (1 - struct_bgs[i].xpara);
		struct_bgs[i].yoffset -= ydiff;
	}
}

with (obj_parallax_background) {
	var _layers = array_length(layers);

	for (var i = 0; i < _layers; i++) {
		layers[i].xoffset += xdiff * (1 - layers[i].xpara);
		layers[i].yoffset -= ydiff;
	}
}

with (obj_custom_particle_system) {
	var num_particles = array_length(particle_data);

	for (var i = 0; i < num_particles; i++) {
		particle_data[i].x += xdiff;
		particle_data[i].y += ydiff;
	}
}

with (obj_mainchara_dash) {
	x += xdiff;
	y += ydiff;
}

with (obj_caterpillar_dash) {
	x += xdiff;
	y += ydiff;
}

with (obj_starwalker_overworld) {
	x += xdiff;
	y += ydiff;
}

with (obj_overworld_dashbullet) {
	x += xdiff;
	y += ydiff;
}

with (obj_afterimage_onecolor) {
	x += xdiff;
	y += ydiff;
}

with (obj_dmgwriter) {
	x += xdiff;
	y += ydiff;
}

with (obj_plat_windswirl) {
	x += xdiff;
	y += ydiff;
	var ptscount = array_length(points);

	for (var i = 0; i < ptscount; i++) {
		points[i][0] += xdiff;
		points[i][1] += ydiff;
	}
}

with (obj_marker) {
	if (sprite_index == spr_dash_ripple || variable_instance_exists(id, "loop")) {
		x += xdiff;
		y += ydiff;
	}
}

with (obj_marker_fancy) {
	if (sprite_index == spr_dw_cliffs_tallgrass_stalk) {
		x += xdiff;
		y += ydiff;
	}
}
