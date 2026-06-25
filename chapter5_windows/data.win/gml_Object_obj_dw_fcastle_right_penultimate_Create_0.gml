layer_set_visible("DEBUG_ASSETS", 0);
layer_set_visible("NPCs", 0);
con = 0;
timer = 0;
init = 0;
doormarker = scr_marker_fromasset(findsprite(spr_fcastle_left_twodoors_orangedoor_open));
doormarker.depth = 1200200;
doormarker.reflect_jump_y = -4;
doormarker.image_alpha = 1;
