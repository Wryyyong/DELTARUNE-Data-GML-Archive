if (!show)
	exit;

if (instance_exists(owner))
	image_alpha = 0.5;

draw_self();
draw_set_color(c_white);
draw_rectangle(bbox_left, bbox_top, bbox_right, bbox_bottom, true);
draw_set_font(fnt_mainbig);
draw_text(bbox_left, bbox_top, lifetime);
