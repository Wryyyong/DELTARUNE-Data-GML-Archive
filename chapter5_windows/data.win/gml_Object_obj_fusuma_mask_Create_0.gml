scr_platswap_init(self, false);
clip_surface = -4;
fusuma = [];
count = 0;
init = false;
first = true;
debug_view = false;
mask_height = sprite_height;
debug_rotate = 0;
dirty = false;
far_background = false;
additional_objects = [];

add_to_fusuma = function(arg0) {
	array_push(additional_objects, arg0);
};
