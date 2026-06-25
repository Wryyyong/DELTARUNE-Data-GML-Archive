if (held)
	exit;

if (encounterable) {
	var enemy = instance_create(x, y, obj_chaseenemy);
	enemy.sprite_index = sprite_index;
	enemy.touchsprite = sprite_index;
	enemy.largetouchregion = 60;
	enemy.encounterflag = encounterflag;
	enemy.myencounter = encounterno;
	enemy.ignoresolid = true;
	var me = id;

	with (object_index) {
		if (encounterable) {
			if (id != me) {
				with (scr_afterimage()) {
					image_alpha = 100;
					scr_doom(id, 60);
				}
			}

			instance_destroy();
		}
	}
}
