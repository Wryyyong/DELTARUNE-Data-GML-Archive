con = 0;
timer = 0;
init = 0;
siner = 0;
walkedleft = false;
turnofflayers("CUTSCENE");
turnofflayers("DEBUG");
_racaterpillar = -4;
plot_on_completion = 399;
plot_check_on = true;

if (plot_check_on == false || global.plot < plot_on_completion) {
	if (scr_debug())
		scr_setparty(1, 0, 0);

	con = 0;
	cam_region = findspriteinfo(spr_debug_cameraregionpreview, "CUTSCENE_CAMERAS", c_white);
	cam_region2 = findspriteinfo(spr_debug_cameraregionpreview, "CUTSCENE_CAMERAS", c_red);
} else {
	con = 999;

	if (global.interact == 0) {
		with (obj_mainchara) {
			var _altpoint = findspriteinfo(spr_debug_krmarker, "CUTSCENE_ASSETS", c_lime);
			setxy(_altpoint.x, _altpoint.y);
		}

		with (obj_savepoint) {
			if (x < (room_width / 2))
				instance_destroy();
		}
	}

	wetsuit = findspriteinfo(spr_suit_wet, "CUTSCENE_ASSETS");
	outfit_marker = scr_marker_centered(640, 195, 4908, 2, 2, undefined, undefined, undefined, 99999, undefined, undefined, 0.8);
}

florone = findspriteinfo(spr_floradinn_sleeb, "CUTSCENE_ASSETS", c_white);
florduo = findspriteinfo(spr_floradinn_sleeb, "CUTSCENE_ASSETS", c_red);
flortrio = findspriteinfo(spr_floradinn_sleeb_2, "CUTSCENE_ASSETS", c_white);
florone = instance_create_depth(florone.x, florone.y, 0, obj_custom_interactable_solid, {
	sprite_index: florone.sprite_index,
	image_index: 0.5,
	image_xscale: florone.image_xscale,
	image_yscale: florone.image_yscale,
	visible: true,
	reflection_offset: -15
});
florduo = instance_create_depth(florduo.x, florduo.y, 0, obj_custom_interactable_solid, {
	sprite_index: florduo.sprite_index,
	image_index: 0,
	image_xscale: florduo.image_xscale,
	image_yscale: florduo.image_yscale,
	visible: true,
	reflection_offset: -15
});
flortrio = instance_create_depth(flortrio.x, flortrio.y, 0, obj_custom_interactable_solid, {
	sprite_index: flortrio.sprite_index,
	image_index: 0.2,
	image_xscale: flortrio.image_xscale,
	image_yscale: flortrio.image_yscale,
	visible: true,
	reflection_offset: -15
});

with (florone) {
	image_speed = 1/30;
	trigger_event = method(id, function() {
		scr_speaker("no_name");
		msgsetloc(0, "* Zzz..^1. SLEP..^1. SLP2.../%", "obj_dw_fcastle_post_party_jail_slash_Create_0_gml_101_0");
		myinteract = 3;
		global.interact = 1;
		mydialoguer = instance_create(0, 0, obj_dialoguer);
	});
}

with (florduo) {
	image_speed = 1/30;
	trigger_event = method(id, function() {
		scr_speaker("no_name");
		msgsetloc(0, "* Zzz..^1. Mr. Ralsei..^1. so..^1. pacifying.../%", "obj_dw_fcastle_post_party_jail_slash_Create_0_gml_115_0");
		myinteract = 3;
		global.interact = 1;
		mydialoguer = instance_create(0, 0, obj_dialoguer);
	});
}

with (flortrio) {
	image_speed = 1/30;
	trigger_event = method(id, function() {
		scr_speaker("no_name");
		msgsetloc(0, "* Yeah^1, we all got put to sleep^1. That's why I'm not working./%", "obj_dw_fcastle_post_party_jail_slash_Create_0_gml_129_0");
		myinteract = 3;
		global.interact = 1;
		mydialoguer = instance_create(0, 0, obj_dialoguer);
	});
}

with (obj_castlereflect_manager) {
	add_reflection(other.florone);
	add_reflection(other.florduo);
	add_reflection(other.flortrio);
}

fixourpositions = 0;
