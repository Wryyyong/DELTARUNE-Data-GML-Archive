enum UnknownEnum {
	Value_0
}

if (global.start_in_dashmode != UnknownEnum.Value_0 && global.start_in_platmode == UnknownEnum.Value_0) {
	image_alpha = 1;
	fadespeed = 0;
	var _dashlines = id;
	var _dashchara = -4;

	with (obj_mainchara) {
		with (instance_create(x, y, obj_mainchara_dash)) {
			_dashchara = self;
			image_xscale = sign(global.start_in_dashmode) * 2;
			transition = true;
			_dashlines.owner = id;
		}

		instance_destroy();
	}

	with (obj_caterpillarchara) {
		var dashchara = instance_create(x + 19, y + 38, obj_caterpillar_dash);
		dashchara.caterpillar = id;
		visible = 1;
		dashchara.image_xscale = _dashchara.image_xscale;

		with (dashchara)
			set_dashmode_chara(other.name);
	}

	instance_destroy(obj_caterpillarchara);
	global.start_in_dashmode = UnknownEnum.Value_0;
}
