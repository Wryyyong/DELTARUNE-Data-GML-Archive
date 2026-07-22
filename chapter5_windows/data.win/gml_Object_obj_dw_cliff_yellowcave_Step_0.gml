if (!init) {
	init = 1;

	if (global.plot > 400) {
		with (npc_yellow)
			visible = 0;
	} else {
		with (npc_floradinn)
			visible = 0;
	}
}

if (global.flag[20] == 1) {
	yellowframe = 1;
	npc_floradinn.x = npc_floradinn.xstart + choose(-2, 0, 2);
	npc_floradinn.y = npc_floradinn.ystart + choose(-2, 0, 2);
}

if (global.flag[20] == 2)
	yellowframe = 2;

if (global.flag[20] == 3)
	yellowframe = 3;

if (global.flag[20] == 4)
	yellowframe = 0;

if (!i_ex(obj_dialoguer)) {
	yellowframe = 0;
	last_tail_message = -1;
	global.flag[20] = 0;
}

npc_yellow.image_index = yellowframe;

if (!d_ex() && npc_umbrella.marker.image_index == 1) {
	with (npc_umbrella.marker) {
		image_index = 0;
		snd_play(snd_wing, 1, 0.5);
		c_waitcustom_end();
	}
}

var _msgno = -99;
var has_dialoguer = instance_exists(obj_dialoguer);

if (has_dialoguer) {
	if (instance_exists(obj_dialoguer) && instance_exists(obj_dialoguer.writer))
		_msgno = obj_dialoguer.writer.msgno;
}

var showtail = (!has_dialoguer || _msgno == 2) && queue_tail;

if (global.flag[20] == 5 || showtail) {
	if (i_ex(obj_dialoguer) || showtail) {
		if (showtail || (obj_dialoguer.active == 1 && i_ex(obj_dialoguer.writer))) {
			if (currentmsg != _msgno) {
				global.flag[20] = 0;
				currentmsg = _msgno;
			} else if (last_tail_message != _msgno || showtail) {
				queue_tail = -1;
				last_tail_message = _msgno;

				with (npc_tail) {
					if (!visible) {
						snd_play(snd_wing);

						with (instance_create(x, y, obj_animation)) {
							x -= (0.8 * sprite_width);
							y -= (0.8 * sprite_height);
							depth = other.depth - 1;
							image_speed = 0.5;
							sprite_index = spr_poof;
						}

						visible = true;
					}

					scr_lerpvar("image_index", 0, 8, 24);
				}
			}
		}
	} else {
		last_tail_message = -1;
		global.flag[20] = 0;
	}
}

if (umbrellacon == 1) {
	umbrellacon = 2;
	scr_delay_var("umbrellacon", 3, 1);
	cutscene_master = scr_cutscene_make();
	scr_maincharacters_actors();
	con = 3;

	with (npc_umbrella.marker) {
		if (image_index == 0) {
			image_index = 1;
			snd_play(snd_wing);
		}
	}

	if (scr_trigcheck_ext("jumpback", kr_actor)) {
		c_sel(kr);
		c_var("m_starty", kr_actor.y);
		c_var("m_stopy", kr_actor.y + 40);
	}

	if (scr_trigcheck_ext("jumpback", ra_actor)) {
		c_sel(ra);
		c_var("m_starty", ra_actor.y);
		c_var("m_stopy", ra_actor.y + 40);
	}

	if (scr_trigcheck_ext("jumpback", su_actor)) {
		c_sel(su);
		c_var("m_starty", su_actor.y);
		c_var("m_stopy", su_actor.y + 40);
	}

	c_sel(kr);
	c_facing("u");
	c_autodepth(false);
	c_sel(ra);
	c_facing("u");
	c_autodepth(false);
	c_sel(su);
	c_facing("u");
	c_autodepth(false);
	var t = 0;

	repeat (6) {
		t++;
		c_customfunc(function(arg0) {
			for (var i = 0; i < 3; i++) {
				with (arg0[i]) {
					if (variable_instance_exists(id, "m_starty")) {
						y = lerp(m_starty, m_stopy, arg0[3]);
						scr_depth();
						depth += depthbonus;
						y -= (sin(arg0[3] / pi) * 12);
					}
				}
			}
		}, [kr_actor, ra_actor, su_actor, t / 6]);
		c_wait(1);
	}

	c_waitcustom();
	c_actortokris();
	c_actortocaterpillar();
	c_customfunc(function() {
		with (obj_mainchara)
			scr_depth();

		with (obj_caterpillarchara)
			scr_depth();
	});
	c_terminatekillactors();
}

if (umbrellacon == 3 && !i_ex(obj_cutscene_master)) {
	umbrellacon = 0;
	scr_caterpillar_interpolate("all");
}
