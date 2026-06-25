_timer = 0;
_dojo_npc = instance_create(366, 160, obj_npc_dojo);

with (_dojo_npc) {
	image_xscale = 2;
	image_yscale = 2;
	scr_depth();
}

_dojo_npc_readable = instance_create(_dojo_npc.x, _dojo_npc.y + 60, obj_readable_room1);

with (_dojo_npc_readable) {
	extflag = "dojo_master";
	image_xscale = 4;
	image_yscale = 2;
}

_bloxer_right_npc = instance_create(217, 260, obj_npc_room);

with (_bloxer_right_npc) {
	extflag = "bloxer_right";
	sprite_index = spr_blockguy_overworld;
	scr_depth();
}

_bloxer_left_npc = instance_create(_bloxer_right_npc.x - 80, _bloxer_right_npc.y, obj_npc_room);

with (_bloxer_left_npc) {
	extflag = "bloxer_left";
	sprite_index = spr_blockguy_overworld;
	scr_flip("x");
	scr_depth();
}

_torso_left = scr_dark_marker(165, 270, spr_blockguy_torso_left);

with (_torso_left)
	scr_depth();

_torso_right = scr_dark_marker(_torso_left.x + 76, 270, spr_blockguy_torso_right);

with (_torso_right)
	scr_depth();

var torso_collider = instance_create(130, 260, obj_solidblockDark);

with (torso_collider)
	image_xscale = 5.5;

_jack_npc = -4;
_jack_readable = -4;

if (scr_have_jackenstein())
	_jack_npc = instance_create(387, 26, obj_npc_castle_bakery_jackenstein);

_nubert_npc = -4;

if (scr_recruited_all_previous()) {
	_nubert_npc = instance_create(417, 323, obj_npc_room);

	with (_nubert_npc) {
		extflag = "nubert";
		sprite_index = spr_npc_nubert_super;

		if (scr_flag_get(816) > 0) {
			sprite_index = spr_npc_nubert;
			y += 26;
		}

		scr_depth();
	}
}

clash_fx = function(arg0, arg1) {
	var clash_angle = choose(60, 70, 0, 80, 90, 120);
	var _clash_vfx = scr_dark_marker(arg0, arg1, spr_fx_hitback);

	with (_clash_vfx)
		scr_lerpvar("image_index", 0, 4, 4);

	_clash_vfx.image_xscale = 2;
	_clash_vfx.image_yscale = 2;
	_clash_vfx.image_angle = clash_angle;

	with (_clash_vfx) {
		depth = 11000;
		scr_afterimage_grow();
	}

	scr_doom(_clash_vfx, 6);
	_clash_vfx = scr_dark_marker(arg0, arg1, spr_fx_hitback);

	with (_clash_vfx)
		scr_lerpvar("image_index", 0, 4, 6);

	_clash_vfx.image_xscale = 2;
	_clash_vfx.image_yscale = 2;
	_clash_vfx.image_alpha = 0.5;
	_clash_vfx.image_angle = clash_angle;
	_clash_vfx.depth = 11000;
	scr_doom(_clash_vfx, 12);
	scr_lerpvar_instance(_clash_vfx, "image_alpha", 0.5, 0, 12);
	snd_stop(snd_impact);

	if (!i_ex(obj_battleback))
		snd_play_x(snd_impact, 0.3, 0.7);
};
