var party = [];
var kris = -4;
var susie = -4;
var ralsei = -4;
var flowery = -4;
kris = 1200;

with (obj_caterpillarchara) {
	if (name == "ralsei")
		ralsei = id;

	if (name == "susie")
		susie = id;
}

with (obj_actor) {
	if (name == "kris")
		kris = id;

	if (name == "ralsei")
		ralsei = id;

	if (name == "susie")
		susie = id;

	if (name == "flowery")
		flowery = id;
}

if (global.plot >= 210) {
	if (instance_exists(kris))
		array_push(party, kris);

	if (instance_exists(ralsei))
		array_push(party, ralsei);

	if (instance_exists(susie))
		array_push(party, susie);
}

if (instance_exists(flowery))
	array_push(party, flowery);

has_actor_in_range = false;
var _top = bbox_top - 60;
var _bottom = bbox_bottom + 60;
var _left = bbox_left - 120;
var _right = bbox_right + 120;

for (var i = 0; i < array_length(party); i++) {
	if (!has_actor_in_range) {
		if (trigger_radius != -1 && ((party[i].bbox_left + (party[i].sprite_width / 2)) > _left && (party[i].bbox_left + (party[i].sprite_width / 2)) < _right && (party[i].bbox_bottom - (party[i].sprite_height / 2)) > _top && (party[i].bbox_bottom - (party[i].sprite_height / 2)) < _bottom))
			has_actor_in_range = true;
	}
}

if (has_actor_in_range && glow_state != 1) {
	glow_state = 1;

	with (obj_glow_flower) {
		if (point_distance(x, y + 20, other.x, other.y) < 150)
			fade_state = 1;
	}

	if (has_floor_glower == false) {
		has_floor_glower = true;
		var glow = instance_create_depth(x + 20, y + 20, 1000000, obj_gardenlight);

		with (glow)
			fade_state = 1;
	} else {
		var glow = instance_nearest(x + 20, y + 20, obj_gardenlight);

		with (glow)
			fade_state = 1;
	}
} else if (!has_actor_in_range && glow_state == 1) {
	glow_state = 2;

	with (obj_glow_flower) {
		if (point_distance(x, y + 20, other.x, other.y) < 150)
			fade_state = 2;
	}

	var glow = instance_nearest(x + 20, y + 20, obj_gardenlight);

	with (glow)
		fade_state = 2;
}
