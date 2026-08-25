con = -1;
cutscene_master = noone;
var cagesama = instance_create(70, 75, obj_npc_room);
cagesama.sprite_index = spr_npc_gouldensam;
cagesama.depth = 500000;
cagesama.extflag = "sam";
var cagesama_collider = instance_create(cagesama.x + 60, cagesama.y + 102, obj_solidblockDark);

with (cagesama_collider)
	image_xscale = 4.8;

var cagesamb = instance_create(cagesama.x + 280, cagesama.y, obj_npc_room);
cagesamb.sprite_index = spr_npc_suliversam;
cagesamb.depth = 500000;
cagesamb.extflag = "sulliver";
var cagesamb_collider = instance_create(cagesamb.x + 60, cagesamb.y + 102, obj_solidblockDark);

with (cagesamb_collider)
	image_xscale = 4.8;

var cageson = instance_create(cagesamb.x + 115, cagesamb.y + 70, obj_npc_room);
cageson.sprite_index = spr_npc_gouldenson;
cageson.depth = cagesamb.depth + 10;
cageson.extflag = "son";
var diamond_king = instance_create(50, 218, obj_npc_room);
diamond_king.sprite_index = spr_npc_diamond_king;

with (diamond_king) {
	extflag = "diamond_king";
	scr_depth();
}

show_convo = function(arg0) {
	switch (arg0) {
		case "king":
			con = 10;
			break;
	}
};
