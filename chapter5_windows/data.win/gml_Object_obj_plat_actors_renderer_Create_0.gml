dirty = false;
rendersurf = -4;
depth = 1600;

refresh_surface = function() {
	surface_set_target(rendersurf);
	draw_clear_alpha(c_black, 0);
	var render_queue = [];

	with (obj_plat_targethelper) {
		if (instance_exists(owner) && active && !blocked && is_valid_target) {
			al = array_length(render_queue);
			var idx = -1;

			for (var i = 0; i < al; i++) {
				if (owner.depth > render_queue[i].depth) {
					idx = i;
					break;
				}
			}

			if (idx == -1)
				array_push(render_queue, owner);
			else
				array_insert(render_queue, idx, owner);
		}
	}

	var backdepth = 0;
	var cx = camerax();
	var cy = cameray();
	var al = array_length(render_queue);

	for (var i = 0; i < al; i++) {
		with (render_queue[i]) {
			backdepth = max(backdepth, depth);
			var xx = x;
			var yy = y;

			if (variable_instance_exists(id, "shakeremx")) {
				x = shakeremx + draw_offset_x;
				y = shakeremy + draw_offset_y;
			}

			image_index += image_speed;
			x -= cx;
			y -= cy;

			if (variable_instance_exists(id, "act_draw")) {
				act_draw();
			} else if (variable_instance_exists(id, "owner") && instance_exists(owner) && variable_instance_exists(owner.id, "__grayscalefade")) {
				shader_replace_simple_set_hook(10);
				shader_set_uniform_f(owner.__grayscalefade, clamp01(owner.hp / owner.__max_hp));
				draw_self();
				shader_replace_simple_reset_hook();
			} else if (variable_instance_exists(id, "__grayscalefade")) {
				shader_replace_simple_set_hook(10);
				shader_set_uniform_f(__grayscalefade, clamp01(hp / __max_hp));
				draw_self();
				shader_replace_simple_reset_hook();
			} else {
				draw_self();
			}

			image_index -= image_speed;
			x = xx;
			y = yy;
		}
	}

	gpu_set_blendmode(bm_subtract);

	with (obj_plat_floortex_FRONT) {
		with (floortex) {
			if (depth < backdepth)
				draw_sprite_stretched_ext(front_sprite[frame], 1, front_x - cx, (bbox_bottom + 1) - cy, front_width, front_height, c_black, 1);
		}
	}

	gpu_set_blendmode(bm_normal);
	surface_reset_target();
	dirty = false;
};
