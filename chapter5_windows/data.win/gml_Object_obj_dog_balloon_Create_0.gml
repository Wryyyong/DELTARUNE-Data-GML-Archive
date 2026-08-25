yheight = 120;
fakey = yheight;
con = 0;
timer = 0;
siner = 0;
rate = 2;
waittime = -1;
dogsprite = 4704;
spd = 0;
pedloc = findspriteinfo(spr_wateringpedestal, "DEBUG_ASSETS");
myint = instance_create(x, y, obj_marker);

with (myint) {
	visible = false;
	sprite_index = spr_pxwhite;
	myinteract = 0;
	scr_sizeexact(40, 40);
}

floatrate = lerp(4, 12, fakey / yheight);
index = irandom(5);
startloc = {
	x: x,
	y: y
};
nextloc = {
	x: xstart,
	y: ystart
};
state = "watering";
facing = 0;

makesparkle = function(arg0, arg1) {
	with (scr_marker_fancy(arg0, arg1, 4624)) {
		scr_size(2, 2);
		image_speed = 0.25;
		timer = 0;
		death = 12;
		gravity = 0.25;
		depth = other.depth - 1000;

		step_func = function() {
			timer++;
			image_alpha = lerp(3, 0, timer / death);

			if (timer >= death)
				instance_destroy();
		};
	}
};

wateringcanmarker = -4;

makewateringcanmarker = function() {
	wateringcanmarker = scr_marker_frominstance(1008, true);

	with (wateringcanmarker) {
		endme = false;
		stick = true;
		toss = false;
		endloc = findspriteinfo(spr_wateringcan, "DEBUG_ASSETS");
		daddy = other;

		drop = function() {
			image_xscale = 2;
			stick = false;

			with (obj_wateringcan_pedestal)
				other.depth = depth - 1;

			gravity = 1;
			x = endloc.x;
			endme = true;
		};

		end_step_func = function() {
			if (stick) {
				with (daddy)
					other.y = ((y - 124 - 6 - fakey) + (sin(siner / 8) * floatrate) + 108) - 4;

				facing = daddy.facing;
				depth = daddy.depth - 1;

				if (daddy.facing == 0) {
					image_xscale = -2;
					x = daddy.x + 6;
				} else {
					image_xscale = 2;
					x = daddy.x + 52;
				}
			}

			if (endme) {
				if (y >= endloc.y) {
					with (obj_wateringcan_pedestal) {
						with (obj_helditem) {
							if (other.held_item_flag >= 0)
								global.flag[other.held_item_flag] = other.held_item_flag_index;

							image_xscale = 2;
							engaged = false;
							frozen = true;
							event_user(1);

							with (other)
								helditem = other;

							depth = other.depth - 50;
							snd_play(snd_noise, 0.5, 1.2);
							x = other.x + (0.5 * other.sprite_width);
							y = other.y + 8;
						}
					}

					instance_destroy();
				}
			}
		};

		draw_func = function() {
			draw_self();
		};
	}
};

penciltext = -4;

makeText = function() {
	with (penciltext)
		instance_destroy();

	penciltext = instance_create(x, y, obj_object);

	with (penciltext) {
		snd_play(snd_pencilscratch, 0.5, 1.2);
		image_alpha = 0;
		col = 8421504;
		daddy = other;
		timer = 0;
		off = {
			x: 0,
			y: 0
		};
		off2 = {
			x: 0,
			y: 0
		};

		end_step_func = function() {
			if (timer < 15)
				image_alpha = lerp(0, 1, timer / 14);

			depth = 5000;
			timer++;

			if ((timer % 2) == 0) {
				off.x = irandom_range(-1, 1);
				off.y = irandom_range(-1, 1);
				off2.x = irandom_range(-1, 1);
				off2.y = irandom_range(-1, 1);
			}

			x = daddy.x;

			with (daddy)
				other.y = y - 124 - 6 - fakey;

			if (timer > 270)
				image_alpha -= (1/30);

			if (timer >= 300)
				instance_destroy();
		};

		draw_func = function() {
			var strspr = 5943;

			if (global.lang == "ja")
				strspr = 5333;

			draw_sprite_ext(strspr, 0, x + 64 + off.x + 2, (y - 62) + off.y + 2, 1, 1, 0, c_black, 1 * image_alpha);
			draw_sprite_ext(strspr, 0, x + 64 + off.x + 0, (y - 62) + off.y + 2, 1, 1, 0, c_black, 1 * image_alpha);
			draw_sprite_ext(strspr, 0, (x + 64 + off.x) - 2, ((y - 62) + off.y) - 2, 1, 1, 0, c_black, 1 * image_alpha);
			draw_sprite_ext(strspr, 0, (x + 64 + off.x) - 0, ((y - 62) + off.y) - 2, 1, 1, 0, c_black, 1 * image_alpha);
			draw_sprite_ext(strspr, 0, (x + 64 + off.x) - 2, ((y - 62) + off.y) - 0, 1, 1, 0, c_black, 1 * image_alpha);
			draw_sprite_ext(strspr, 0, x + 64 + off.x, (y - 62) + off.y, 1, 1, 0, col, 1 * image_alpha);
			draw_sprite_ext(strspr, 0, x + 64 + off2.x, (y - 62) + off2.y, 1, 1, 0, col, 0.5 * image_alpha);
			draw_sprite_ext(spr_string_arrow, 0, ((x + 64) - 14) + off2.x + 2, (y - 62) + 94 + off2.y + 2, 1, 1, 0, c_black, 1 * image_alpha);
			draw_sprite_ext(spr_string_arrow, 0, ((x + 64) - 14) + off2.x + 0, (y - 62) + 94 + off2.y + 2, 1, 1, 0, c_black, 1 * image_alpha);
			draw_sprite_ext(spr_string_arrow, 0, ((x + 64) - 14) + off2.x + 2, (y - 62) + 94 + off2.y + 0, 1, 1, 0, c_black, 1 * image_alpha);
			draw_sprite_ext(spr_string_arrow, 0, (((x + 64) - 14) + off2.x) - 2, ((y - 62) + 94 + off2.y) - 2, 1, 1, 0, c_black, 1 * image_alpha);
			draw_sprite_ext(spr_string_arrow, 0, (((x + 64) - 14) + off2.x) - 0, ((y - 62) + 94 + off2.y) - 2, 1, 1, 0, c_black, 1 * image_alpha);
			draw_sprite_ext(spr_string_arrow, 0, (((x + 64) - 14) + off2.x) - 2, ((y - 62) + 94 + off2.y) - 0, 1, 1, 0, c_black, 1 * image_alpha);
			draw_sprite_ext(spr_string_arrow, 0, ((x + 64) - 14) + off2.x, (y - 62) + 94 + off2.y, 1, 1, 0, col, 1 * image_alpha);
			draw_sprite_ext(spr_string_arrow, 0, ((x + 64) - 14) + off.x, (y - 62) + 94 + off.y, 1, 1, 0, col, 0.5 * image_alpha);
		};
	}
};
