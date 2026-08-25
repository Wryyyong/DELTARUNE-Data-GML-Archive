event_inherited();

if (!instance_exists(obj_plat_player)) {
	scr_flower_despwn();
	exit;
}

if (global.pause_plat) {
	scr_pause_alarms();
	exit;
}

if (is_stunned)
	exit;

if (!can_attack)
	exit;

contimer++;

if (image_yscale == 2 && !instance_exists(obj_plat_enm_seth_book)) {
	x = xstart + (sin(contimer * 0.15) * 16);
	vspeed -= 0.5;

	if (y <= (cameray() - 300))
		instance_destroy(self);

	exit;
}

if (con == 0) {
	x = xstart + (sin(contimer * 0.15) * 16);
	y = ystart + (cos(contimer * 0.4) * 6);
}

if (grounded) {
	for (var spd = 1; spd <= 2; spd++) {
		for (var i = -1; i < 2; i += 2) {
			var bullet = instance_create(x, y - 20, obj_plat_bulletred);

			with (bullet) {
				do_contact_kill = function() {
					with (scr_plat_vfx(3607)) {
						die_animend = 1;
						depth -= 1;
					}
				};

				sprite_index = spr_faqua_knife_cracked;
				image_speed = 0;
				image_xscale = 0;
				image_yscale = 0;
				scr_lerpvar("image_xscale", image_xscale, 2 * i, 10, 1, "out");
				scr_lerpvar("image_yscale", image_yscale, 2, 10, 1, "out");
				scr_lerpvar("hspeed", 6 * spd * i, ((12 * spd) - 6) * i, 15 + (10 * spd));
				lifetime = 160;
				damage = 22;
			}
		}
	}

	hp = 0;
	hit = true;
	instance_destroy();
}
