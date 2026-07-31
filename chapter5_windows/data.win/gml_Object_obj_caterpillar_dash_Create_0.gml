scr_get_inputs(false);
t = 0;
wraparound = 0;
make_afterimages = !instance_exists(obj_dw_cliff_kawkawdash) && !instance_exists(obj_dw_cliff_gardentransition_new);
last_openX = x;
last_openY = y;
spawn_water_splash = false;
run = 1;
bonk_x = -999;
bonkstate = 0;
jumping = 0;
jumppos = 0;
jumpspd = 34;
bonkheight = 14;
runspeed = 14;
stopping = 0;
jumpspdinit = 23;
jumpgravity = 0.4;
impacted = 0;
impact_wait = 0;
shake = 0;
shake_angle = 0;
afterimage = -4;
image_xscale = 2;
image_yscale = 2;
drown = 0;
bounces = 0;
battlemode = 0;
spr_run = 1191;
spr_jump = 7026;
spr_fall = 6017;
spr_stop = 8258;
character = 1;
name = "???";
followdist = 20;
followy = 0;
yadjust = 0.2;
afterimagecolor = 16777215;

set_dashmode_chara = function(arg0) {
	name = arg0;

	switch (arg0) {
		case "susie":
			afterimagecolor = 6697932;
			spr_run = 1191;
			spr_jump = 7026;
			spr_fall = 6017;
			spr_stop = 8258;
			followdist = 0;
			followy = -4;
			break;

		case "ralsei":
			afterimagecolor = 3398963;
			spr_run = 3905;
			spr_jump = 7448;
			spr_fall = 6473;
			spr_stop = 4792;

			if (scr_flag_get(1311) == 1) {
				spr_run = 6967;
				spr_jump = 316;
				spr_fall = 5582;
				spr_stop = 5555;
			}

			followdist = 24;
			followy = -8;
			yadjust = 0.15;
			break;
	}

	sprite_index = spr_run;
};

set_dashmode_chara("susie");
image_speed = 1/3;
