con = -1;
customcon = 0;
_paper_shake = false;
_paper_timer = 0;
var table = scr_marker(1390, 90, spr_town_temmie_table);

with (table)
	scr_depth();

_collider = instance_create(table.x, table.y + 8, obj_solidblockLight);

with (_collider) {
	image_xscale = 2.5;
	image_yscale = 2;
}

_readable = instance_create(table.x + 8, table.y + 8, obj_readable_room1);

with (_readable) {
	extflag = "temmie";
	image_xscale = 2;
	image_yscale = 2;
}

if (scr_flag_get(1324) == 1) {
	_temmie = scr_marker(table.x, table.y, spr_town_temmie);
	_temmie.depth = table.depth - 10;
	_temmie.image_speed = 0.2;
	_paper = scr_marker(table.x + 32, table.y + 28, spr_town_temmie_paper);
	_paper.depth = _temmie.depth - 5;
	_paper.visible = false;
}

if (scr_sideb_active()) {
	table.sprite_index = spr_town_temmie_table_empty;
	_readable.extflag = "temmie_w";
}

show_convo = function(arg0) {
	switch (arg0) {
		case "temmie":
			con = 0;
			break;

		case "temmie_w":
			con = 50;

			if (scr_flag_get(1820) > 0)
				con = 70;

			break;
	}
};
