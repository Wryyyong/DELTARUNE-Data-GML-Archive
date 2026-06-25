sprite_set_offset(spr_kris_t_pose, 0, 0);
sprite_set_offset(spr_susie_t_pose2, 0, 0);
sprite_set_offset(spr_ralsei_tpose, 0, 0);
sprite_set_offset(spr_kris_y_pose, 0, 0);
sprite_set_offset(spr_susie_m_pose, 0, 0);
sprite_set_offset(spr_ralsei_c_pose, 0, 0);
scr_enemy_object_init();
recruitcount = 0.25;
talkmax = 90;
image_speed = 0.16666666666666666;
idlesprite = spr_scarecrow_idle;
hurtsprite = spr_scarecrow_hurt;
sparedsprite = spr_scarecrow_spare;
custom_draw_example = 0;
scon = 0;
intimidate_success = false;
sethballoonorder = 0;
state10timer = 0;
create_afterimage = false;
redobattlemsg = false;
sadboy = false;

if (global.tempflag[66] == 1) {
	sadboy = true;
	idlesprite = spr_scarecrow_sad;
	hurtsprite = spr_scarecrow_hurt;
	sparedsprite = spr_scarecrow_sad;
}

if (global.encounterno == 233 && !i_ex(obj_seth_shi_controller))
	instance_create_depth(camerax() + 482 + 35, cameray() + 34, depth + 20, obj_seth_shi_controller);
