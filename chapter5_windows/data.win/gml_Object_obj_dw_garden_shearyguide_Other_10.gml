bush_arrangement = scr_makenpc_fromasset(findsprite(spr_scissordancer_bush));
scr_depth(bush_arrangement, 0);
scr_setnpclogic(bush_arrangement, {
	animspeed: 0
}, function(arg0) {
	scr_speaker("no_name");
	msgsetloc(0, "* (It's a shrub being cut into someone's ideally shaped roadblock.)/%", "obj_dw_garden_shearyguide_slash_Other_10_gml_8_0");
});

if (global.flag[1374] == 1) {
	bush_arrangement.x = -1000;
	bush_arrangement.marker.x = -1000;
}

if (scr_flag_get_ext(grass1flag, grass1bit) == 0) {
	flora_shrub_1 = scr_marker_fromasset(findsprite(spr_enemy_floradin_bush, "NPCs", c_red));

	with (flora_shrub_1) {
		image_blend = c_white;
		image_speed = 0;
		scr_depth();
		block = instance_create(mean(bbox_left, bbox_right) - 20, bbox_bottom - 80, obj_solidblocksized);
		block.image_xscale = 1;
		block.image_yscale = 2;
	}
}

if (scr_flag_get_ext(grass1flag, grass2bit) == 0) {
	flora_shrub_2 = scr_marker_fromasset(findsprite(spr_enemy_floradin_bush, "NPCs", c_lime));

	with (flora_shrub_2) {
		image_blend = c_white;
		image_speed = 0;
		scr_depth();
		block = instance_create(mean(bbox_left, bbox_right) - 20, bbox_bottom - 80, obj_solidblocksized);
		block.image_xscale = 1;
		block.image_yscale = 2;
	}
}

shearies[0] = scr_marker_fromasset(findsprite(spr_scissordancer, "NPCs", c_red));
shearies[0].image_blend = c_white;
shearies[0].sprite_index = spr_scissordancer_spinning;
shearies[0].dancetimer = 0;
shearies[0].sinertimer = pi;
shearies[0].xx = bush_arrangement.x + (0.5 * bush_arrangement.sprite_width);
shearies[0].yy = bush_arrangement.y + (0.4 * bush_arrangement.sprite_height) + 32;
shearies[0].issolid = false;
shearies[1] = scr_marker_fromasset(findsprite(spr_scissordancer, "NPCs", c_lime));
shearies[1].image_blend = c_white;
shearies[1].sprite_index = spr_scissordancer_spinning;
shearies[1].image_xscale = -2;
shearies[1].dancetimer = 0;
shearies[1].sinertimer = 0;
shearies[1].xx = bush_arrangement.x + (0.5 * bush_arrangement.sprite_width);
shearies[1].yy = bush_arrangement.y + (0.4 * bush_arrangement.sprite_height) + 32;
shearies[1].issolid = false;
