if (!_init) {
	_kris_marker = instance_create(0, 0, obj_ch5_DW45_marker);

	with (_kris_marker)
		init_target(1198);

	with (obj_mainchara)
		visible = false;

	var susie_target = -4;
	var ralsei_target = -4;

	with (obj_caterpillarchara) {
		if (name == "susie")
			susie_target = id;
		else if (name == "ralsei")
			ralsei_target = id;

		visible = 0;
	}

	_susie_marker = instance_create(0, 0, obj_ch5_DW45_marker);
	_susie_marker.init_target(susie_target);
	_ralsei_marker = instance_create(0, 0, obj_ch5_DW45_marker);
	_ralsei_marker.init_target(ralsei_target);
	_flowery_marker = instance_create(114, 195, obj_ch5_DW45_marker);

	with (_flowery_marker) {
		init(737);
		scr_depth();
	}

	_flowery_readable = instance_create(_flowery_marker.x, _flowery_marker.y + 80, obj_readable_room1);

	with (_flowery_readable) {
		extflag = "flowery";
		image_xscale = 2;
		image_yscale = 2;
	}

	_flowery_solid = instance_create(_flowery_marker.x, _flowery_marker.y + 40, obj_solidblockDark);

	with (_flowery_solid) {
		image_yscale = 2;
		image_xscale = 1.2;
	}

	_asgore_marker = instance_create(438, 208, obj_ch5_DW45_marker);

	with (_asgore_marker) {
		init(3319);
		scr_depth();
	}

	_asgore_readable = instance_create(_asgore_marker.x, _asgore_marker.y + 80, obj_readable_room1);

	with (_asgore_readable) {
		extflag = "asgore";
		image_xscale = 4;
		image_yscale = 2;
	}

	_asgore_solid = instance_create(_asgore_marker.x, _asgore_marker.y + 40, obj_solidblockDark);

	with (_asgore_solid) {
		image_xscale = 2.2;
		image_yscale = 2;
	}

	_fountain_readable = instance_create(255, 200, obj_readable_room1);

	with (_fountain_readable) {
		extflag = "fountain";
		image_xscale = 7;
		image_yscale = 2;
	}

	scr_lerpvar_instance(_blackall, "image_alpha", 1, 0, 10);
	scr_script_delayed(function() {
		global.interact = 0;
	}, 2);
	_init = true;
}
