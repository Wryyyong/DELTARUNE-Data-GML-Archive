var do_sweep = false;

if (active) {
	with (obj_bullet_trash_small) {
		if (place_meeting(x, y, other.id)) {
			image_alpha -= 0.1;
			do_sweep = true;
			other.sweep = scr_approach(other.sweep, 1, 1);

			if (image_alpha < 0.5) {
				instance_destroy();
				snd_play(snd_coin, 0.5, 1.5);

				if (!i_ex(other.writer)) {
					other.writer = scr_mercyadd(obj_trashy_trio.myself, 1);

					with (other.writer) {
						x += 20;
						y -= 50;
						ystart = y;
						noextend = true;
						killtimer = -9999;
						delaytimer = -9999;
						delay = -9998;
					}
				} else {
					with (other.writer) {
						damage++;
						damagemessage = "+" + string(damage) + "%";
						global.mercymod[obj_trashy_trio.myself] = scr_approach(global.mercymod[obj_trashy_trio.myself], 100, 1);
					}
				}

				if (global.mercymod[obj_trashy_trio.myself] >= 100) {
					with (obj_trashy_trio)
						do_postturn = true;

					with (obj_battlecontroller)
						noreturn = true;
				}

				with (instance_create_depth(x, y, depth, obj_marker)) {
					var _size = 1 + random(0.5);
					image_xscale = _size;
					image_yscale = _size;
					sprite_index = spr_cakesmoke;
					direction = 90 + random_range(-10, 10);
					speed = 1;
					scr_lerpvar("image_alpha", 1, 0, 12);
					scr_doom(id, 12);
				}

				with (instance_create_depth(x, y, depth, obj_marker_fancy)) {
					direction = 90;
					speed = 0.5;
					scr_lerpvar("image_alpha", 1, 0, 20);
					scr_doom(id, 20);

					draw_func = function() {
						draw_set_font(scr_84_get_font("main"));
						var _h = draw_get_halign();
						var _v = draw_get_valign();
						draw_set_halign(fa_center);
						draw_set_valign(fa_middle);
						draw_set_color(c_yellow);
						draw_set_alpha(image_alpha);
						draw_text(x, y, "+1");
						draw_set_alpha(1);
						draw_set_halign(_h);
						draw_set_valign(_v);
					};
				}
			}
		}
	}
}

if (!do_sweep)
	sweep = scr_approach(sweep, 0, 0.2);
