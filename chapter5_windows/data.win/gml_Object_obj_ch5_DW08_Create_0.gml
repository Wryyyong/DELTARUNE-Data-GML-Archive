makesavepoint = function(arg0 = false) {
	var loc = findspriteinfo(spr_savepoint);

	with (instance_create(loc.x, loc.y, obj_savepoint)) {
		if (arg0) {
			image_alpha = 0;
			scr_lerpvar("image_alpha", 0, 1, 15);
		}
	}
};

con = -1;
customcon = 0;
turnofflayers("DEBUG");

if (global.plot < 280) {
	flpos = findspriteinfo(spr_flowery_clap, "DEBUG_ASSETS");
	flpos2 = findspriteinfo(spr_flowery_walk_downleft_jacket, "DEBUG_ASSETS");
	marker_flowery2 = scr_dark_marker(flpos2.x, flpos2.y, spr_flowery_walk_downleft_jacket);
	scr_markerpositions(0, "CUT_POSITIONS3");
	scr_markerpositions(1, "CUT_POSITIONS2");
} else {
	makesavepoint(false);
	instance_destroy();
}
