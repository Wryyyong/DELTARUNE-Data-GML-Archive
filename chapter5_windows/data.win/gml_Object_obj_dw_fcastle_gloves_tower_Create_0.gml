fusuma_bg = scr_parallax_background_distance_vtile(6139, 0, 0, 0, 0.5, 16043000, 70);

with (obj_musicer)
	instance_destroy();

layer_set_visible("DEBUG_ASSETS", 0);
made_trigger = false;
con = 0;
timer = 0;
init = 0;
BUBBLE_BIT = 0;
PROUD_BIT = 6;
TOP_LANTERNS_BIT = 1;
bubble_con = scr_flag_get_ext(1320, BUBBLE_BIT, 3);
deflected_glove_con = 0;
deflected_glove_count = 0;
is_proud = scr_flag_get_ext(1320, PROUD_BIT);
top_lanterns_destroyed = scr_flag_get_ext(1320, TOP_LANTERNS_BIT, 3);
ambient_talk_con = 0;
ambient_talk_timer = 0;
fusuma_broken = false;
var tz = instance_create(0, 0, obj_plat_text_at_bottom_zone);
tz.image_xscale = room_width;
tz.image_yscale = room_height;
orange_bubble = -4;
bubble_points = [];
layer_set_visible("ORANGE_BUBBLEPOINTS", false);

for (var i = 0; i < 11; i++) {
	var this = {
		x: 0,
		y: 0
	};
	var loc = findspriteinfo(spr_pt1, "ORANGE_BUBBLEPOINTS", c_white, 1, 1, i + 1);
	this.x = loc.x;
	this.y = loc.y;
	array_push(bubble_points, this);
}

make_orange_bubble = function(arg0) {
	var target = -4;
	var _extflag = "";

	with (obj_trigger) {
		if (string_pos("orange", extflag) > 0) {
			if (place_meeting(x, y, obj_plat_player))
				_extflag = extflag;
		}
	}

	with (obj_orange_puppet) {
		if (extflag == _extflag)
			target = id;
	}

	if (target == -4)
		exit;

	with (orange_bubble)
		instance_destroy();

	var point = real(string_copy(target.extflag, 8, 9));
	var loc = {
		x: bubble_points[point - 1].x,
		y: bubble_points[point - 1].y
	};
	orange_bubble = scr_messagebubble(arg0, loc.x, loc.y, target, -2);
	orange_bubble_timer = 0;
	var dir = point_direction(loc.x, loc.y, target.x, target.y);
	var tailloc = {
		x: loc.x + lengthdir_x(60, dir),
		y: loc.y + lengthdir_y(60, dir)
	};

	with (orange_bubble) {
		killtimer = 0;
		active = false;
		depth = 50000;
		parallax_depth = target.parallax * 0.25;
		dropColor = merge_color(c_orange, c_black, 0.25);
		textbubbleColor = merge_color(c_orange, c_white, 0.75);
		tail_target = -4;
		tx = x;
		ty = y;
	}
};
