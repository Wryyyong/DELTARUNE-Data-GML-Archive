if (con < 75)
	timer = 0;

if (con == 75)
	timer++;

var i1 = {
	x: x + 96,
	y: y + 59
};
var i2 = {
	x: x + 96 + 36,
	y: y + 59
};

if (con >= 71 && con <= 77) {
	if (timer < 8) {
		draw_sprite_ext(spr_itemBag, item1, i1.x, i1.y, 2, 2, 0, c_white, 1);
		draw_sprite_ext(spr_itemBag, item2, i2.x, i2.y, 2, 2, 0, c_white, 1);
	}

	if (timer >= 8 && timer < 27) {
		draw_sprite_ext(spr_itemBag, 4, i1.x, i1.y, 2, 2, 0, c_white, 1);
		draw_sprite_ext(spr_itemBag, 4, i2.x, i2.y, 2, 2, 0, c_white, 1);
	}

	if (timer >= 27 && timer < 45) {
		draw_sprite_ext(spr_itemBag, 5, i1.x, i1.y, 2, 2, 0, c_white, 1);
		draw_sprite_ext(spr_itemBag, 5, i2.x, i2.y, 2, 2, 0, c_white, 1);
	}

	if (timer >= 45 && timer < 47) {
		draw_sprite_ext(spr_itemBag, 6, i1.x, i1.y, 2, 2, 0, c_white, 1);
		draw_sprite_ext(spr_itemBag, 6, i2.x, i2.y, 2, 2, 0, c_white, 1);
	}

	if (timer >= 47)
		draw_sprite_ext(spr_itemBag, item3, (i2.x + i1.x) / 2, i2.y, 2, 2, 0, c_white, 1);
}

if (con == 78)
	draw_sprite_ext(spr_itemBag, item3, (i2.x + i1.x) / 2, i2.y, 2, 2, 0, c_white, 1);

draw_self();
