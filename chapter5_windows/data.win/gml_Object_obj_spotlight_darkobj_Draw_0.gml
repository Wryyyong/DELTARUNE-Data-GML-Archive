if (!i_ex(obj_stage_darkness))
	exit;

with (target) {
	draw_self();
	draw_self_ext(undefined, undefined, undefined, undefined, undefined, undefined, undefined, 0, obj_stage_darkness.image_alpha);
}
