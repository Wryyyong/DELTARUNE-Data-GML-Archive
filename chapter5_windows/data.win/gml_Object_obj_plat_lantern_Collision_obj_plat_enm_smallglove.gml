if (other.con < 2)
	exit;

if (is_marker)
	exit;

if (abs(parallax_z) > 0.1)
	exit;

if (abs(parallax_depth) > 0.1)
	exit;

if (lit == 0) {
	lit = 1;
	image_index = 1;
	var oa = other.image_angle;

	with (other) {
		hitstop = 2;
		timer = max(timer - 12, 2);
	}

	snd_play(snd_paperbreak, 1, 1 + (other.glove_combo * 0.1));
	other.glove_combo++;

	with (instance_create_depth(x, y, depth, obj_plat_vfx)) {
		sprite_index = spr_smokepuff;
		image_speed = 1;
	}

	with (instance_create_depth(x, y, other.depth - 1, obj_plat_vfx)) {
		sprite_index = spr_plat_lantern_explode;

		if (other.sprite_index == spr_plat_lantern_pink)
			sprite_index = spr_plat_lantern_explode_pink;

		image_speed = 1;
	}

	with (instance_create_depth(other.x, other.y, other.depth, obj_plat_vfx)) {
		sprite_index = spr_vfx_directional_hit;
		image_speed = 1;
		image_angle = oa;
	}
}

if (!minigame)
	destroy_self();
