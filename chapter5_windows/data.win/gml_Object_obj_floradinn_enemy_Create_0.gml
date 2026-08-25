scr_enemy_object_init();
recruitcount = 1;
talkmax = 90;
image_speed = 0.16666666666666666;
idlesprite = spr_enemy_floradin;
hurtsprite = spr_floradin_hurt;
sparedsprite = spr_enemy_floradin_spared;
custom_draw_example = 0;
flatterlastturn = false;
convincelastturn = false;
flirtlastturn = false;
bookcon = 0;
booktimer = 0;
book_x = -180;
maneanimcon = 0;
maneanimtimer = 0;
headx = 0;
heady = 0;
headlen = 0;
headdir = 0;
hidespikes = false;
spikegrowtimer = 0;
flowery_arena = false;

if (instance_exists(obj_dw_garden_enemyrush) && global.encounterno == 227)
	flowery_arena = true;

FlowersLoveCount = 0;
actnameinit = 0;
flat_xscale = 1.8;
flattened = false;
disappointed = false;
flipped = false;
weaponraise = false;
