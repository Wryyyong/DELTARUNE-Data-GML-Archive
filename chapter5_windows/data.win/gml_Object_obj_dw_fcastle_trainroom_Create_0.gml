fusuma_bg = scr_parallax_background_distance_vtile(6152, 0, 0, 0, 0.5, 16043000, 70);
layer_set_visible("DEBUG_ASSETS", 0);
layer_set_visible("NPCs", 0);
leavingbubble = -4;
con = 0;
timer = 0;
init = 0;
contimer = 0;
orangeinit = false;
ambient_talk_con = 0;
ambient_talk_timer = 0;
orange_exists = global.flag[1455] < 90;
npc_floradinn = scr_plat_makeactor_fromasset(findspriteinfo(spr_enemy_floradin));

with (npc_floradinn) {
	true_image_blend = 10066329;
	force_animation(6752);
	image_xscale = -2;
	entity_gravity = 0;
	gravity = 0;
	y += 6;
}

var tz = instance_create(0, 0, obj_plat_text_at_bottom_zone);
tz.image_xscale = room_width;
tz.image_yscale = room_height;
advance_conversation_timer = false;
conversation_timer = 0;
conversation_progress = 0;
orange_bubble = -4;
flora_bubble = -4;

make_orange_bubble = function(arg0, arg1 = {
	x: -1,
	y: -1
}) {
	if (!orange_exists)
		exit;

	var target = -4;

	with (obj_orange_puppet) {
		if (image_alpha > 0.1) {
			target = self;
			break;
		}
	}

	if (target == -4)
		exit;

	with (orange_bubble)
		instance_destroy();

	orange_bubble = scr_messagebubble(arg0, target.x + target.textbubble_xoffset, target.y + target.textbubble_yoffset, target, -2);
	orange_bubble.depth = 50000;
	orange_bubble.parallax_depth = target.parallax * 0.25;
	orange_bubble.dropColor = merge_color(c_orange, c_black, 0.25);
	orange_bubble.textbubbleColor = merge_color(c_orange, c_white, 0.75);

	if (arg1.x != -1 && arg1.y != -1)
		setxy(arg1.x, arg1.y, orange_bubble);

	show_debug_message_concat(orange_bubble.x, " / ", orange_bubble.y);
	orange_bubble.tx = orange_bubble.x;
	orange_bubble.ty = orange_bubble.y;
	return orange_bubble;
};

make_flora_bubble = function(arg0, arg1 = {
	x: -1,
	y: -1
}) {
	if (!orange_exists)
		exit;

	var target = -4;

	with (npc_floradinn) {
		if (image_alpha > 0.1) {
			target = self;
			break;
		}
	}

	if (target == -4)
		exit;

	with (flora_bubble)
		instance_destroy();

	flora_bubble = scr_messagebubble(arg0, target.x + 160, target.y + 10, target, -2);
	flora_bubble.depth = 49000;
	flora_bubble.parallax_depth = 0;
	flora_bubble.tx = target.x + 10;
	flora_bubble.ty = target.y;
	flora_bubble.dropColor = 7849931;
	flora_bubble.textbubbleColor = 11203318;

	if (arg1.x != -1 && arg1.y != -1)
		setxy(arg1.x, arg1.y, flora_bubble);

	flora_bubble.tx = flora_bubble.x;
	flora_bubble.ty = flora_bubble.y;
};

orangeBehaviors = [function() {
	if (!orangeinit) {
		orangeinit = true;

		with (obj_orange_puppet) {
			image_alpha = 1;
			image_angle = 0;

			with (puppet) {
				x = 20;
				y = 128;
				image_xscale = 0.68;
				image_yscale = 0.68;
				angle = -15;
				targx = 20;
				targy = -40;
				targxscale = 0.68;
				targyscale = 0.68;
				targangle = -15;
			}

			preset = 3;
			puppetmovement = 2;
			animinit = 0;
		}
	}
}, function() {
	with (obj_orange_puppet) {
		with (puppet) {
			targx = 10;
			targy = 18;
			targxscale = 0.56;
			targyscale = 0.56;
			targangle = 15;
		}

		preset = 9;
		puppetmovement = 2;
		animinit = 0;
	}
}, function() {
	with (obj_orange_puppet) {
		with (puppet) {
			targx = -10;
			targy = 78;
			targxscale = 0.56;
			targyscale = 0.56;
			targangle = 60;
		}

		preset = 4;
		puppetmovement = 2;
		animinit = 0;
	}
}, function() {
	with (obj_orange_puppet) {
		with (puppet) {
			targx = 40;
			targy = 38;
			targxscale = 0.38;
			targyscale = 0.38;
			targangle = 0;
		}

		eye.y = 128;
		eye.targy = 128;
		delay_function(function() {
			with (obj_orange_puppet)
				eye.targy = 138;
		}, 1);
		preset = 12;
		puppetmovement = 2;
		animinit = 0;
	}
}, function() {
	with (obj_orange_puppet) {
		with (puppet) {
			targx = -10;
			targy = 18;
			targxscale = 0.46;
			targyscale = 0.46;
			targangle = 2;
		}

		preset = 4;
		puppetmovement = 2;
		animinit = 0;
	}
}, function() {
	with (obj_orange_puppet) {
		with (puppet) {
			targx = 60;
			targy = -52;
			targxscale = 0.67;
			targyscale = 0.67;
			targangle = -28;
		}

		preset = 7;
		puppetmovement = 2;
		animinit = 0;
	}
}, function() {
	with (obj_orange_puppet) {
		with (puppet) {
			targx = 30;
			targy = 28;
			targxscale = 0.42;
			targyscale = 0.42;
			targangle = -2;
		}

		delay_function(function() {
			move40_timer = 0;
			puppetmovement = 40;
		}, 14);
		preset = 9;
		puppetmovement = 2;
		animinit = 0;
	}
}];
