left_surf = -4;
right_surf = -4;
cx_was = -1;
x_pos = 0;
y_pos = 0;
petal_rate = 20;
petal_timer = petal_rate;
gen_timer = 0;
stage = 0;
x_spd = 3;
y_spd = 3;

initialise_surfaces = function() {
	left_surf = surface_create(320, 240);
	surface_set_target(left_surf);
	draw_clear_alpha(c_blue, 0);
	surface_reset_target();
	right_surf = surface_create(320, 240);
	surface_set_target(right_surf);
	draw_clear_alpha(c_red, 0);
	surface_reset_target();
};

add_petal = function(arg0, arg1, arg2, arg3 = false) {
	surface_set_target(arg2);
	draw_sprite_ext(arg3 ? spr_blocktree_block_pink : spr_blocktree_block, 0, arg0, arg1, 1, 1, 0, c_white, 1);
	draw_sprite_ext(arg3 ? spr_blocktree_block_pink : spr_blocktree_block, 0, arg0, arg1 - 240, 1, 1, 0, c_white, 1);
	surface_reset_target();
};
