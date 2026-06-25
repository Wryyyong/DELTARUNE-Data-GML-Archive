exit;

if (bust == 0) {
	global.interact = 1;

	switch (contents) {
		case 1:
			var treasure = instance_create(x - 20, y - 20, obj_treasure_room);
			break;

		case 2:
			var npc = instance_create(x - 20, y - 20, obj_npc_room);

			with (npc)
				scr_dashreact_init(sprite_index, 0, false, 200);

			break;

		case 3:
			for (var i = 0; i < 3; i++) {
				var npc = instance_create(x - 20, y - 20, obj_plat_coin);
				npc.hspeed = 12;
				npc.vspeed = random_range(-4, -6);
			}

			break;
	}

	alarm[3] = 6;
	visible = 0;
	bust = 1;

	for (var i = 0; i < 12; i += 1) {
		var marker = instance_create(x + random_range(0, sprite_width), y + 20 + random(25), obj_marker);

		with (marker) {
			sprite_index = spr_spin_petal_alt;
			vspeed = random_range(-6, 2);
			hspeed = random_range(12, 18);
			scr_lerpvar("hspeed", hspeed, 0, 30, 1, "out");
			scr_lerpvar("vspeed", vspeed, 0, 30, 1, "out");
			scr_darksize();
			image_speed = random_range(0.2, 0.35);
			depth = other.depth;
			scr_doom(self, 60);
			scr_lerpvar("image_alpha", 1, 0, 60);
		}
	}
}
