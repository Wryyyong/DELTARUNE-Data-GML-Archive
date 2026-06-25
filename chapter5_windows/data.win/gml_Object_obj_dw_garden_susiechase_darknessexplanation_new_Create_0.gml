scr_size(640, 480);
sprite_index = spr_pxwhite;
image_blend = c_black;
timer = 0;
disappearrad = 80;
angleoffset = 0;
enddist = 120;
yelcol = 0;
cam = scr_getcam();
con = 0;
wascon = 0;

constart = function() {
	scr_debug_print(con);
	transitiontimer = 0;
	transitiondist = enddist;
	wasyelcol = yelcol;
};

constart();
