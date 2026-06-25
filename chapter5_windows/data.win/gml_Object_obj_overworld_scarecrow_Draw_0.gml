var rfacing_off = 104;
var pivot = x + 52;
draw_enemyaura(true, pivot, rfacing_off);

if (con == 0) {
	var b = {
		x1: x + 24,
		y1: y + 81,
		x2: x + 80,
		y2: y + 116
	};
	var col = collision_rectangle(b.x1, b.y1, b.x2, b.y2, obj_mainchara, false, false);

	if (instance_exists(col)) {
		snd_play(snd_tensionhorn);
		snd_play_delay(snd_tensionhorn, 10, undefined, 1.1);
		image_speed = 0;
		sprite_index = spr_scarecrow_idle;
		emarker = scr_marker_frominstance(id, true);

		with (emarker) {
			image_speed = 0;
			depth = 5000;
			facing = other.facing;
			drawsiner = other.drawsiner;
			auraalph = 1;
			scr_lerpvar("auraalph", 1, 0, 10);

			draw_func = function() {
				var rfacing_off = 104;
				var pivot = x + 52;
				draw_enemyaura(true, pivot, rfacing_off);
			};
		}

		visible = false;
		con = 1;
		global.interact = 1;
	}
}
