scr_lerp_imageblend(id, c_white, c_black, 12);
scr_lerpvar("image_alpha", 1, 0, 12);
active = false;
alarm[1] = 12;
owner.direction = direction;

with (obj_regularbullet) {
	if (sprite_index == spr_bullet_toebean) {
		if (owner == other.id) {
			scr_lerpvar("speed", 0, 4 - (image_index / 2), 24);
			destroyonhit = true;
		}
	}
}
