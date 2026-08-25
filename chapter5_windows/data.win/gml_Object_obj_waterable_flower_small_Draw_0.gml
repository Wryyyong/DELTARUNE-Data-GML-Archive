if (is_culled)
	exit;

var ii = image_index;
image_index = (style * 3) + (image_index % 3);
draw_self();
image_index = ii;
