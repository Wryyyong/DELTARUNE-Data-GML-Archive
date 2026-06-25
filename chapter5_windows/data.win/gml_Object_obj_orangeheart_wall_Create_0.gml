event_inherited();
scr_bullet_init();
con = 0;
deathcon = 0;
deathtimer = 0;
orangeheartControlled = true;
isball = false;
inboundsonly = false;
bounceable = false;
staybounced = false;
bouncebuffer = 0;
bounced = false;
hsp = 0;
vsp = 0;
basehsp = 0;
basevsp = 0;
additionalvsp = 0;
additionalhsp = 0;
fakehgrav = 0;
tensionvalue = 4;
can_collide = false;
do_bullets = false;
collide_timer = 0;
vertical_direction = 1;
vase = false;
bamboo = false;
cactus = false;
bamboo_counter = 0;
leaves = [];
draw_prev = false;
scr_size(16, 40);
bbox = {
	x1: bbox_left,
	x2: bbox_right,
	y1: bbox_top,
	y2: bbox_bottom
};
siner = 0;
breakable = false;
boxbot = obj_debug_orangeheartcontroller.boxbot;
boxtop = obj_debug_orangeheartcontroller.boxtop;

doparts = function() {
	var cnt = 8;

	for (var i = 0; i < cnt; i++) {
		with (scr_marker_centered_frominstance(id)) {
			sprite_index = spr_circle_256_aa;
			scr_sizeexact(random_range(4, 16), random_range(8, 16));
			hspeed = random_range(-16, 6);
			vspeed = random(8) * choose(-1, 1) * 2;
			friction = 0.5;
			orangeheartControlled = true;
			image_angle = random(360);
			scr_doom(id, 8);
			scr_lerpvar("image_alpha", 1, 0, 8);
		}
	}
};

breakup = function() {
	var cnt = 4;

	for (var i = 0; i < cnt; i++) {
		with (scr_marker_centered_frominstance(id)) {
			sprite_index = spr_circle_256_aa;
			scr_sizeexact(random_range(4, 16), random_range(8, 16));
			image_xscale *= 0.5;
			image_yscale *= 0.5;
			hspeed = random_range(-8, 3);
			vspeed = random(8) * choose(-1, 1) * 1;
			friction = 0.5;
			orangeheartControlled = true;
			image_angle = random(360);
			var lifetime = 6;
			scr_doom(id, lifetime);
			scr_lerpvar("image_alpha", 1, 0, lifetime);
		}
	}
};

do_hit_event = function() {
	var hit_length = obj_orangeheart.y - y;
	var a1 = hit_length;
	var a2 = image_yscale - a1;

	if (i_ex(obj_flowery_enemy))
		scr_tensionheal(3.75 * obj_flowery_enemy.moar_tension);

	with (instance_create(x, y, obj_marker)) {
		hspeed = 7 + random(2);
		sprite_index = spr_pxwhite;
		depth = other.depth - 1;
		image_blend = merge_color(c_aqua, c_blue, 0.5);
		scr_size(other.image_xscale, a1);
		image_angle = 0;
		orangeheartControlled = true;
		gravity_direction = 270;
		gravity = 1;
		vspeed = -6 - random(4);
		scr_lerpvar("image_xscale", image_xscale, image_xscale * (0.75 + random(0.25)), 12);
		scr_lerpvar("image_angle", 0, 30 + random(20), 12, 1, "out");
		scr_doom(id, 12);
		scr_lerpvar("image_alpha", 1, 0, 12);
	}

	with (instance_create(x, y + image_yscale, obj_marker)) {
		hspeed = 7 + random(2);
		sprite_index = spr_pxwhite;
		depth = other.depth - 1;
		image_blend = merge_color(c_aqua, c_blue, 0.5);
		scr_size(other.image_xscale, a2);
		image_angle = 180;
		orangeheartControlled = true;
		gravity_direction = 270;
		gravity = 1;
		vspeed = -6 - random(4);
		scr_lerpvar("image_xscale", image_xscale, image_xscale * (0.75 + random(0.25)), 12);
		scr_lerpvar("image_angle", 180, 150 - random(20), 12, 1, "out");
		scr_doom(id, 12);
		scr_lerpvar("image_alpha", 1, 0, 12);
	}

	if (do_bullets) {
		var cnt = 6;
		var _rand = random_range(-4, 4);
		var _which = irandom(2);

		for (var i = 5; i < cnt; i++) {
			var xloc = x + 15;
			var yloc = y + (image_yscale * 0.5);

			with (instance_create_depth(xloc, yloc + irandom_range(-20, 20), other.depth - 1, obj_orangeheart_wall)) {
				sprite_index = spr_spinning_petal;
				image_speed = 1;
				image_xscale = 1.5;
				image_yscale = 2;
				draw_prev = true;
				hsp = 26 + (i * 3);
				fakehgrav = -0.75;

				if (irandom(1))
					vsp = _rand * 20 * choose(-1, 1);
				else
					vsp = _rand * 20 * choose(-1, 1);

				scr_lerpvar("vsp", vsp * 0.25, 0, 60);
				inboundsonly = true;
			}
		}
	}

	with (obj_debug_orangeheartcontroller) {
		if (difficulty == 0 && attacktype == 0 && wall_tutorial_counter < 4) {
			wall_tutorial_counter += 2;

			if (wall_tutorial_counter == 4) {
				global.turntimer = 9999;
				timer = 14;
			} else {
				timer = 30;
			}
		}
	}
};

if (i_ex(obj_flowery_enemy)) {
	target = obj_flowery_enemy.target;
	damage = obj_flowery_enemy.damage;
}
