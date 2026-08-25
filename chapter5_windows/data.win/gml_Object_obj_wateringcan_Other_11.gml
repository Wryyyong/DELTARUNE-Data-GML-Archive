event_inherited();

with (obj_mainchara) {
	dsprite = spr_krisd_dark;
	rsprite = spr_krisr_dark;
	lsprite = spr_krisl_dark;
	usprite = spr_krisu_dark;
}

for (var j = 0; j < (areasize * areasize); j++) {
	with (watersplashes[j])
		visible = false;
}
