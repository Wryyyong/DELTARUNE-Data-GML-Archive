siner = 0;
targetx = 0;
wing_index = 0;
wingtimer = 0;
shot = 0;
watery = 0;
xmake = 2;
attacktimer = 0;
attackcon = -1;
shakefactor = 4;
side = 1;
loc_check = 0;
xlerp = 0;
flip = 1;
dead = -4;
beatcon = 0;
introcon = 0;
introtimer = 0;
iteratetimer = 0;
volleymax = 2;
attackvolley = 1;
shadowy = y + 160;
basey = ystart - 28;
difficulty_capped = 100;
alter_mode = instance_exists(obj_dw_cliff_kawkawdash);
animcon = false;

configure_bullet = function(arg0, arg1, arg2, arg3) {
	with (arg0) {
		sprite_index = spr_starbullet_test;
		image_xscale = 2;
		image_yscale = 2;
		damage = 15;
		active = 1;
		target = 3;

		if (other.mazemode) {
			init = 1;
			var targ = 1200;

			if (i_ex(obj_mainchara_dash))
				targ = 1662;

			hspeed_start = (16 + (arg1 / log10(10 + arg3))) * sign(other.image_xscale);
			vspeed_start = 9.5;
			destroyoffscreen = false;
			timermax = 150;
			vspeed = 0;
			hspeed = 0;
			var delay = 4 + ((other.basey - y) / 4);

			if (flip == 1) {
				var inc = 1;
				var base = 2;

				if (other.alter_mode) {
					inc = 1.5;
					base = 1;
				}

				vspeed_start -= (other.flip * (base + (inc * arg1)));
			} else {
				vspeed_start -= ((3.5 * flip) + (-flip * other.flip * (2.5 - (0.25 * arg1))));
			}

			target_hspeed = -0.5 * hspeed_start;
			target_vspeed = 0;
			targeting_delay = delay;
			con = 2;
			scr_doom(self, 80);
		} else {
			init = 1;
			var targ = 1200;

			if (i_ex(obj_mainchara_dash))
				targ = 1662;

			hspeed_start = (16 + (arg1 / log10(10 + arg3))) * sign(other.image_xscale);
			vspeed_start = 8;
			destroyoffscreen = false;
			timermax = 150;
			vspeed = 0;
			hspeed = 0;
			var delay = 4 + ((other.basey - y) / 4);
			damage = 40;
			vspeed_start -= (other.flip * ((((4 + sqrt(arg3)) * power(arg1, 0.7)) / power(arg3, 0.75)) - (5 + (arg3 / 12))));
			target_hspeed = -0.5 * hspeed_start;
			target_vspeed = 0;
			targeting_delay = delay;
			con = 2;
			scr_doom(self, 80);
		}

		depth = 1000;
	}
};

scr_platswap_init();
shadow = scr_dark_marker(x, shadowy, sprite_index);

with (shadow) {
	sprite_index = spr_starwalker_wings_tropical;
	image_yscale = 0.25;
	image_blend = c_black;
	depth = 600000;
}

depth = shadow.depth;
var target = 1200;

if (!i_ex(target))
	target = 1662;

if (!i_ex(target))
	target = 912;

for (i = 0; i < 6; i += 1) {
	char_xcheck[i] = target.x;
	char_ycheck[i] = target.y;
}

global.charinstance[0] = target;
global.charinstance[1] = global.cinstance[0];
global.charinstance[2] = global.cinstance[1];

draw_starwalker = function() {
	var target = 1200;
	var overworld = true;

	if (!i_ex(obj_mainchara)) {
		target = 912;
		overworld = false;
	}

	if (i_ex(target))
		targetx = target.x + (target.sprite_width / 2);

	if (introcon == 2.1) {
		draw_sprite_ext(spr_dash_splash, (introtimer * 0.5) % 3, x, y, 2, 2, 0, c_white, 1);
		draw_sprite_ext(spr_dash_splash, ((introtimer + 2) * 0.5) % 3, x - 20, y + 10, 2, 2, 0, c_white, 1);
		draw_sprite_ext(spr_dash_splash, ((introtimer + 4) * 0.5) % 3, x + 20, y + 10, 2, 2, 0, c_white, 1);
		exit;
	}

	if (attackcon == -1) {
		draw_text(x, y, string(image_yscale));
		var w = sprite_get_width(spr_starwalker_attack_tropical);
		var h = sprite_get_height(spr_starwalker_attack_tropical);
		h = min(h, ((watery + 32) - y) / 2);
		var xoff = sprite_get_xoffset(spr_starwalker_attack_tropical) * xmake;
		var yoff = sprite_get_yoffset(spr_starwalker_attack_tropical) * image_yscale;
		draw_sprite_part_ext(spr_starwalker_attack_tropical, 0, 0, 0, w, h, x - xoff, (y + (bounce * 4)) - yoff, xmake, 2, c_white, image_alpha);
	}

	if (attackcon == 0) {
		draw_sprite_ext(spr_starwalker_wings_tropical, wing_index, x, y + (bounce * 4), 2, 2, image_angle, c_white, image_alpha);

		if (beatcon > 0 && beatcon < 2)
			draw_sprite_ext(spr_treasurebox_pink, 0, x - 20, y + 12 + (bounce * 3), 2, 2, 0, c_white, 1);

		draw_sprite_ext(spr_starwalker_body_tropical, bodyfacing, x + (-4 * image_xscale), y + (sin(siner / 5) * 2), 2, 2, image_angle, c_white, image_alpha);
	}

	if (attackcon == 1 || animcon)
		draw_sprite_ext(spr_starwalker_attack_tropical, 0, x, y + (bounce * 4), xmake, 2, image_angle, c_white, image_alpha);
	else if (attackcon == 2)
		draw_sprite_ext(spr_starwalker_attack_tropical, 1, x + shkx, y + shky + (bounce * 4), xmake, 2, image_angle, c_white, image_alpha);
};
