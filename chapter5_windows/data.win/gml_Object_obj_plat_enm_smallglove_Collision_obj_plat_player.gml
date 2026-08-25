if (parallax_depth > 0)
	exit;

if (standby)
	exit;

if (movepattern == 5)
	exit;

if (!other.hurt && !other.targetmode && !other.invincible && con == 0 && damage > 0) {
	this_frame_overlap = true;
	hit_timer++;

	if (hit_timer >= 4) {
		h_knockback = lengthdir_x(12, image_angle);
		v_knockback = lengthdir_y(3, image_angle) - 8;
		con = 0.5;
		timer = 0;
		hspeed *= 3;
		vspeed *= 3;
		snd_play(snd_squeaky);
		snd_play(snd_punchmed);

		with (other) {
			do_kb = true;
			hurt_type = 1;
			get_hurt(20, other.h_knockback, other.v_knockback, 1);
			do_hitstop(4);

			with (scr_plat_vfx(7357)) {
				image_xscale = choose(1, -1);
				image_yscale = choose(1, -1);
				image_angle = choose(0, 90, 180, 270);
			}
		}
	}
}
