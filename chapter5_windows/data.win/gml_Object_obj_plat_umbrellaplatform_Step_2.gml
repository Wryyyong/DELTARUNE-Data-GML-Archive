if (instance_exists(hook)) {
	hook.depth = depth - 1;
	hook.image_blend = image_blend;
	hook.image_xscale = image_xscale;
	hook.image_yscale = image_yscale;
	hook.visible = con == 0 && !hook.ralsei_ready;
	hook.blocked = con != 0;
	visible = con != 0 || hook.ralsei_ready;

	if (con == 1)
		sprite_index = spr_npc_umbrellayokai_flyaway_green;
	else if (con == 0.5)
		sprite_index = spr_npc_umbrellayokai_laugh_green;
	else if (!hook.ralsei_ready)
		sprite_index = spr_npc_umbrellayokai_center_green;
}

if (global.pause_plat)
	exit;

was_standing_on = is_standing_on;
is_standing_on = scr_plat_standing_on("kr", platform);
var xp = x;
platform.y = y - 64;

if (airborne && !is_standing_on && y_plat != 0) {
	sinetimer++;
	x = xstart + (horizontal_range * sin(sinetimer * horizontal_amp));
	y = y_plat + (sin(sinetimer * 0.1) * 4);
}

if (wobble_timer > 0 && !is_standing_on) {
	var angle = degtorad(wobble_timer * 20);
	platform.y += sin(angle) * 6;
}

platform.x = x - (sprite_get_width(sprite_index) * 2 * 0.5);

if (abs(x - xp) > 10)
	scr_afterimage().image_alpha = 0.3;
