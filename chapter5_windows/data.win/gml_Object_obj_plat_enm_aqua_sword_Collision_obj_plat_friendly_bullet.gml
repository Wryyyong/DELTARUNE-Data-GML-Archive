if ((other.ignore_creator && other.creator == id) || other.hurt_delay > 0)
	exit;

flash_hurt(255);
hp -= other.damage;
hit = 1;
evadedirection = sign(x - other.x);

if (hp <= 0)
	instance_destroy();

snd_play(snd_punchmed, 0.5, 1.5 - ((0.5 * hp) / __max_hp));

with (instance_create_depth(x, y, depth, obj_plat_vfx)) {
	sprite_index = spr_thrash_slash;
	image_speed = 1;
	image_angle = other.direction - 90;
}

instance_destroy(other);
