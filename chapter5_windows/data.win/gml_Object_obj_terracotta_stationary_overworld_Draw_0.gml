if (is_culled)
	exit;

var sc = abs(fake_height) / 4;
draw_sprite_ext(spr_dropshadow, 0, bbox_left + (0.5 * (bbox_right - bbox_left)), bbox_bottom, min(4, image_xscale * 2 * sc), min(4, image_yscale * sc), 0, c_black, 0.5);
var yy = y;
y -= (fake_height * 4);

if (con > 0 && attack_pattern != -1)
	draw_enemyaura(false, sprite_xoffset, true);
else
	draw_self();

y = yy;
