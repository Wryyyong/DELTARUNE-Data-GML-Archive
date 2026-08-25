var cx = camerax() + margin;
var cy = cameray() + margin;
var cxw = (cx + camerawidth()) - (margin * 2);
var cyh = (cy + cameraheight()) - (margin * 2);
blocks[0].x = cx - 40;
blocks[0].y = cy;
blocks[0].image_xscale = 1;
blocks[0].image_yscale = (cyh - cy) / 40;
blocks[1].x = cxw;
blocks[1].y = cy;
blocks[1].image_xscale = 1;
blocks[1].image_yscale = (cyh - cy) / 40;
blocks[2].x = cx;
blocks[2].y = cy - 40 - (verticallerp * 180);
blocks[2].image_xscale = (cxw - cx) / 40;
blocks[2].image_yscale = 1;
blocks[3].x = cx;
blocks[3].y = cyh + (verticallerp * 180);
blocks[3].image_xscale = (cxw - cx) / 40;
blocks[3].image_yscale = 1;

if (blocks[3].y > room_height)
	blocks[3].y += 1000;

with (obj_plat_player) {
	while (bbox_left <= other.blocks[0].bbox_right)
		x += 1;

	while (bbox_right >= other.blocks[1].bbox_left)
		x -= 1;
}
