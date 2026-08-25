con = -1;
timer = 0;
reset_blend = 0;
depth = 0;
bomb_marker = scr_dark_marker(x, y, spr_mike_bomb);
bomb_marker.image_speed = 0.25;

with (bomb_marker)
	depth = 96920;

reset_text = stringsetloc("RESET.", "obj_mike_bomb_slash_Create_0_gml_13_0");

start = function() {
	con = 0;
};
