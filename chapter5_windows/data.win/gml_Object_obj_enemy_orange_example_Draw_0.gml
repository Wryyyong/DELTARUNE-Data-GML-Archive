if (green == 0) {
	if (i_ex(obj_enemy_green_example))
		green = 846;
}

draw_sprite(spr_debug_battleDemo, 0, 0, 0);

if (keyboard_check_pressed(ord("1"))) {
	mode = 0;
	siner = 0;
	con = 0;
}

if (keyboard_check_pressed(ord("2"))) {
	mode = 1;
	siner = 0;
	con = 0;
}

if (keyboard_check_pressed(ord("3"))) {
	mode = 2;
	siner = 0;
	con = 0;
	foodcollected = irandom(10);
	x = xstart;
	y = ystart;
	vspeed = 0;
	gravity = 0;
	createhands = 0;
}

if (keyboard_check_pressed(ord("4"))) {
	mode = 3;
	mode3timer = 0;
	siner = 0;
	con = 0;
}

if (i_ex(obj_enemy_green_example)) {
	if (mode != 99) {
		if (obj_enemy_green_example.mode == 2) {
			mode = 99;
			siner = 0;
			con = 0;
			x = xstart;
			y = ystart;
			vspeed = 0;
			gravity = 0;
			createhands = 0;
		}
	}
}

var glove1offsetx = -10;
var glove1offsety = 10;
var glove2offsetx = -10;
var glove2offsety = 10;
var glove1x = x + glove1offsetx + (sin(siner / 4) * 8);
var glove1y = y + (glove1offsety + (cos(siner / 4) * 4)) + (sin(siner / 1.5) * 2);
var glove2x = x + glove2offsetx + (sin((siner + 10) / 4) * 8);
var glove2y = y + (glove2offsety + (cos((siner + 10) / 4) * 4)) + (sin(siner / 1.5) * 2);
glove1x = round((x + glove1offsetx + (sin(siner / 4) * 8)) / 2) * 2;
glove1y = round((y + (glove1offsety + (cos(siner / 4) * 4)) + (sin(siner / 1.5) * 2)) / 2) * 2;
glove2x = round((x + glove2offsetx + (sin((siner + 10) / 4) * 8)) / 2) * 2;
glove2y = round((y + (glove2offsety + (cos((siner + 10) / 4) * 4)) + (sin(siner / 1.5) * 2)) / 2) * 2;
dustlift = 0;

if (mode == 0) {
	siner++;
	draw_sprite_ext(spr_enemy_orange_glove_back, 0, glove1x, glove1y, 2, 2, image_angle, image_blend, image_alpha);
	draw_sprite_ext(spr_enemy_orange_idle_base, siner / 4, x, y, 2, 2, image_angle, image_blend, image_alpha);
	draw_sprite_ext(spr_enemy_orange_glove_front, 0, glove2x, glove2y, 2, 2, image_angle, image_blend, image_alpha);
}

if (mode == 1) {
	siner++;
	draw_sprite_ext(spr_enemy_orange_glove_back, 0, glove1x, glove1y, 2, 2, image_angle, image_blend, image_alpha);
	draw_sprite_ext(sprite_index, siner / 4, x, y, 2, 2, image_angle, image_blend, image_alpha);
	draw_sprite_ext(spr_enemy_orange_glove_front, 0, glove2x, glove2y, 2, 2, image_angle, image_blend, image_alpha);

	if (con == 0) {
		var jumptime = 12;
		scr_jump_to_point(300, 66, 12, jumptime);
		scr_script_delayed(scr_var, jumptime, "con", 1);
		con = -99;
	}

	if (con == 1) {
		actionsiner = -15.707963267948966;
		actionxsiner = -69.11503837897544;
		sprite_index = spr_enemy_orange_down;
		con++;
	}

	if (con == 2) {
		actionsiner++;
		actionxsiner++;
		var ydist = ((obj_growtangle.sprite_height / 2) + 40) - (sprite_height / 2);
		y = obj_growtangle.y + (sin(actionsiner / 10) * ydist);
		x = (obj_growtangle.x + (sin(actionxsiner / 22) * 60)) - (sprite_width / 2);

		if (actionsiner > 90 && (y > ((obj_growtangle.y + ydist) - 10 - (sprite_index / spr_susie_noelle_lift_look_smile_shadow_floor)) || y < ((obj_growtangle.y - ydist) + 10))) {
			con = 3;
			scr_jump_to_point(xstart, ystart, 12, 15);
		}
	}

	if (con == 3) {
		if (x == xstart && y == ystart)
			con = 99;
	}
}

if (mode == 2) {
	draw_self();

	if (con == 0) {
		var jumptime = 15;
		scr_lerpvar("x", x, (obj_growtangle.x + 22) - (sprite_width / 2), round(jumptime * 1.2), 1, "out");
		scr_lerpvar("y", y, obj_growtangle.y + (obj_growtangle.sprite_height / 2) + 20, jumptime, 3, "out");
		con = -99;
		scr_script_delayed(scr_var, jumptime, "con", 1);
		foodalpha = 0;
		foodtimer = 0;
		flash = 0;
		foodangle = 0;
	}

	if (con == 1) {
		var mcx = x + (sprite_width / 2);
		var mcy = y + (sprite_height / 2);
		foodtimer += 4;
		foodalpha = lerp(foodalpha, 1, 0.125);
		foodangle = lerp(foodangle, 145, 0.1);
		var foodlength = 100 - foodtimer;

		if (foodcollected > 0 && foodlength > 0) {
			for (var i = 0; i < foodcollected; i++)
				draw_sprite_ext(spr_swatchling_platter_candy, 0, mcx + lengthdir_x(foodlength, ((360 / foodcollected) * i) + foodangle), mcy + lengthdir_y(foodlength, ((360 / foodcollected) * i) + foodangle), 1, 1, 0, c_white, foodalpha);
		}

		if (foodlength < 25 && flash == 0) {
			flash = 1;
			sprite_index = spr_enemy_orange_prepare;
			var oflash = scr_oflash();
			oflash.flashspeed = 0.5;
		}

		if (foodlength <= 0 && !i_ex(obj_oflash)) {
			sprite_index = spr_enemy_orange_fly_withfist;
			scr_script_delayed(scr_var, 5, "createhands", 1);
			aurasiner = 0;
			auraalpha = 0;
			gensiner = 0;
			con = 2;
			foodtimer = 0;
		}

		draw_self();
	}

	if (con == 2) {
		foodtimer++;
		auraalpha = lerp(auraalpha, 1, 0.125);
		aurasiner++;
		auracolor = merge_color(c_white, hexcolor(#33ADFF), aurasiner / 10);

		if (aurasiner == 10)
			aurasiner = 0;

		gensiner++;

		if (foodtimer == 2)
			dustlift = 1;

		var attacktime = 90;
		var _endy = -60;
		gravity = -0.5;
		var etx = -21;
		var ety = -32;
		draw_sprite_ext(spr_enemy_orange_energytrail, 0, etx + x + (sprite_width / 2), (ety + y) - 2, 1.3, 2, 0, auracolor, 0.5 * auraalpha);
		draw_sprite_ext(sprite_index, image_index, x + choose(-2, 0, 2), y + choose(-2, 0, 2), image_xscale, image_yscale, image_angle, image_blend, image_alpha);
		draw_sprite_ext(spr_enemy_orange_energytrail, 0, etx + x + (sprite_width / 2), (ety + y) - 2, 1.4, 2, 0, auracolor, 0.15 * auraalpha);

		if (y <= _endy)
			con = 3;
	}

	if (con == 3) {
		sprite_index = spr_enemy_orange_down;
		x = xstart;
		gravity = 0.65;
		con = 4;
	}

	if (con == 4) {
		if (y >= ystart) {
			y = ystart;
			dust = instance_create(x + 16, y + 28, obj_animation);
			dust.sprite_index = spr_dust2;
			scr_darksize(dust);
			dust.image_speed = 0.5;
			dust.depth = depth - 5;
			dust.hspeed = -2;
			dust = instance_create(x + 36, y + 28, obj_animation);
			dust.sprite_index = spr_dust2;
			scr_darksize(dust);
			dust.image_speed = 0.5;
			dust.depth = depth - 5;
			dust.hspeed = 2;
			gravity = 0;
			vspeed = 0;
			mode = 0;
			siner = 0;
			con = 0;
		}
	}
}

if (createhands == 1) {
	var fistcount = 2;

	if (foodcollected < 10)
		fistcount = 3;

	if (foodcollected < 5)
		fistcount = 4;

	if (foodcollected == 0)
		fistcount = 7;

	var xloc, yloc, vspd, starttime, delayfall, individualdelay;

	for (var i = 0; i < fistcount; i++) {
		starttime = 10;
		delayfall = 40;
		individualdelay = 8;
		xloc = obj_growtangle.x;
		yloc = obj_growtangle.y + (obj_growtangle.sprite_height / 2) + 20;
		vspd = -6 - random(1);
		fist = instance_create(xloc + ((i + 1) * 20), yloc, obj_marker);
		fist.sprite_index = spr_enemy_orange_glove_front;
		fist.image_xscale = 2;
		fist.image_yscale = image_xscale;
		fist.image_angle -= 90;
		fist.gravity = 0.05;

		with (fist)
			scr_var_delay("vspeed", vspd, 1 + ((i + 1) * individualdelay) + starttime);

		with (fist)
			scr_var_delay("gravity", 0.2, delayfall + ((i + 1) * individualdelay) + starttime);

		with (fist)
			scr_lerpvar("image_alpha", 0, 1, 10, 2, "in");

		vspd = -6 - random(1);
		fist = instance_create(xloc - ((i + 1) * 20), yloc, obj_marker);
		fist.sprite_index = spr_enemy_orange_glove_front;
		fist.image_xscale = 2;
		fist.image_yscale = image_xscale;
		fist.image_angle -= 90;
		fist.gravity = 0.05;

		with (fist)
			scr_var_delay("vspeed", vspd, 1 + ((i + 1) * individualdelay) + starttime);

		with (fist)
			scr_var_delay("gravity", 0.2, delayfall + ((i + 1) * individualdelay) + starttime);

		with (fist)
			scr_lerpvar("image_alpha", 0, 1, 10, 2, "in");
	}

	var fist = instance_create(xloc, yloc, obj_marker);
	fist.sprite_index = spr_enemy_orange_glove_front;
	fist.image_xscale = 2;
	fist.image_yscale = image_xscale;
	fist.image_angle -= 90;
	fist.gravity = 0.05;

	with (fist)
		scr_var_delay("vspeed", vspd, starttime);

	with (fist)
		scr_var_delay("gravity", 0.2, delayfall + individualdelay + starttime);

	with (fist)
		scr_lerpvar("image_alpha", 0, 1, 10, 2, "in");

	createhands = 0;
}

if (keyboard_check_pressed(ord("F")))
	createhands = 1;

if (keyboard_check_pressed(ord("R")))
	room_restart();

if (scr_debug()) {
	showval(camerax() + 5, cameray() + 5 + 0, "con");
	showval(camerax() + 5, cameray() + 5 + 10, "mode");
	showval(camerax() + 5, cameray() + 5 + 20, "foodalpha");
}

if (dustlift == 1) {
	dustlift = 0;

	for (var i = 0; i < 6; i++) {
		dust = instance_create(x + 16, y + 28, obj_animation);
		dust.sprite_index = spr_dust2;
		scr_darksize(dust);
		dust.image_speed = 0.5 - random(0.2);
		dust.depth = depth - 5;
		dust.hspeed = -(2 + i + random(0.5));
		dust.vspeed = (i / 3) + random(0.5);
		dust.friction = 0.1;
		dust = instance_create(x + 36, y + 28, obj_animation);
		dust.sprite_index = spr_dust2;
		scr_darksize(dust);
		dust.image_speed = 0.5 - random(0.2);
		dust.depth = depth - 5;
		dust.hspeed = 2 + i + random(0.5);
		dust.vspeed = (i / 3) + random(0.5);
		dust.friction = 0.1;
	}
}

if (mode == 3) {
	mode3timer++;

	if (mode3timer == 1) {
		handcount = irandom(2) + 6;
		var xloc = (obj_growtangle.x - (obj_growtangle.sprite_width / 2)) + 20;
		var yloc = obj_growtangle.y + (obj_growtangle.sprite_height / 2) + 20;
		var boxwidth = obj_growtangle.sprite_width;

		for (var i = 0; i < handcount; i++) {
			var fist = instance_create(xloc + (i * (boxwidth / handcount)), yloc, obj_marker);
			fist.sprite_index = spr_enemy_orange_glove_front;
			fist.image_xscale = 2;
			fist.image_yscale = image_xscale;
			fist.image_angle -= 90;
			fist.gravity = -0.05;
			fist.vspeed = -6 - random(2);
			scr_doom(fist, 45);
		}
	}

	if (mode3timer == 45) {
		handcount = irandom(2) + 6;
		var xloc = (obj_growtangle.x - (obj_growtangle.sprite_width / 2)) + 20;
		var yloc = 20;
		var boxwidth = obj_growtangle.sprite_width;

		for (var i = 0; i < handcount; i++) {
			var fist = instance_create(xloc + (i * (boxwidth / handcount)), yloc, obj_marker);
			fist.sprite_index = spr_enemy_orange_glove_front;
			fist.image_xscale = 2;
			fist.image_yscale = image_xscale;
			fist.image_angle -= 90;
			fist.gravity = 0.05;
			fist.vspeed = -(-6 - random(2));
			scr_doom(fist, 45);
		}
	}
}

if (mode == 99) {
	var locL = 480;
	var locR = 180;
	visible = true;

	if (y != 252)
		y = lerp(y, 252, 0.25);

	if (con == 0) {
		image_xscale = 2;
		x -= sprite_width;
		scr_lerpvar("x", x, locR, 15);
		con = 1;
	}

	if (con == 1) {
		if (x == locR) {
			x += sprite_width;
			scr_lerpvar("x", x, locL, 15);
			con = 2;
		}
	}

	if (con == 2)
		image_xscale = -2;

	if (con == 2 && x == locL)
		con = 0;

	if (place_meeting(x, y, obj_marker)) {
		var inst = instance_place(x, y, obj_marker);

		if (inst.sprite_index == spr_swatchling_platter_candy) {
			with (inst) {
				scr_afterimage_grow();
				instance_destroy();
			}
		}
	}

	if (green.mode != 2 && con == 0) {
		image_xscale = 1;
		scr_lerpvar("x", x, xstart, 15, 2, "in");
		scr_lerpvar("y", y, ystart, 15, 2, "out");
		mode = 0;
	}

	sprite_index = spr_enemy_orange_flytowardscandy;
	draw_self();
}
