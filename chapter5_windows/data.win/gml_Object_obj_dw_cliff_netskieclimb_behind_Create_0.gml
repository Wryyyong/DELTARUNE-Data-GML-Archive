con = 0;
timer = 0;
init = 0;
layer_set_visible("NPCs", 0);
umbrellas = [];
var locs = findsprite_all(7114);

for (var i = 0; i < array_length(locs); i++) {
	var this = scr_makenpc_fromasset(locs[i]);

	with (this) {
		markerstick = false;
		marker.image_blend = c_white;

		with (marker)
			scr_depth_alt();

		scr_sizeexact(40, 40);
		x += 24;
		y += 44;

		flyaway = function() {
			with (marker) {
				snd_play(snd_wing);
				gravity = 1.8;
				vspeed = -10;
				scr_lerpvar("gravity", gravity, -0.7, 20);
				var dir = 1;

				with (obj_mainchara) {
					if ((x + 17) > (other.x + 43))
						dir = -1;
				}

				scr_lerpvar("hspeed", 0, 8 * dir, 30, 2, "in");
				var waittime = 6;
				delay_function(function() {
					snd_play(snd_helicopter);
					sprite_index = spr_npc_umbrellayokai_flyaway;
					image_speed = 0.5;
				}, waittime);
				scr_doom(id, 180);
			}
		};
	}

	array_push(umbrellas, this);
}

chest = scr_makenpc_fromasset(findsprite(spr_treasurebox));

with (chest) {
	with (marker) {
		if (global.flag[1833] == 1)
			image_index = 1;
	}

	flyaway = function() {
		with (marker) {
			snd_play(snd_wing);
			gravity = 1.8;
			vspeed = -14;
			scr_lerpvar("gravity", gravity, -0.7, 20);
			var dir = 1;
			scr_lerpvar("hspeed", 0, 4, 30, 2, "in");
			var waittime = 6;
			snd_play_delay(snd_helicopter, waittime);
			scr_doom(id, 180);
		}

		with (obj_dw_cliff_netskieclimb_behind) {
			delay_function(function() {
				makeshine();
			}, 30);
		}
	};
}

shine = -4;

makeshine = function() {
	if (global.flag[1833] != 0)
		exit;

	shine = scr_makenpc_fromasset(findsprite(spr_treasurebox), true);

	with (shine) {
		markerstick = false;
		issolid = false;

		with (marker) {
			x += 14;
			y += 20;
			sprite_index = spr_shine_white;
			image_alpha = 0;
			scr_darksize();
			image_blend = #FF8F93;
			scr_depth();
			killme = false;
			siner = 0;

			step_func = function() {
				siner++;
				image_index += 0.2;
				var targ = 1;

				if (killme)
					targ = -0.5;

				var targalpha = lerp(image_alpha, targ, 0.125);
				image_alpha = targalpha;
				image_blend = merge_color(c_white, #FEB367, (sin(siner / 15) * 0.5) + 0.5);
			};
		}
	}
};
