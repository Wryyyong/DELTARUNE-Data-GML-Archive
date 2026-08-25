mywriter = instance_create(x + 5, y + 3, obj_writer);
mywriter.depth = 9999999;
auto_length = 0;
side = 1;
xoffset = 0;
init = 0;
reformatted = 0;
remx = x;
remy = y;
remmsgno = -1;
initwritingx = -1;
initwritingy = -1;
type = 0;
heartbeattimer = 15;
heartbeatcon = 0;
notail = false;
ghost_follow_x = 0;
ghost_follow_y = 0;
dir = 0;
index = 0;
extrax = 0;
extray = 0;
heartxscale = 1;
heartyscale = 1;
shakecon = 0;
blcon_default_color = 16777215;
parentid = -1;
ghost_balloon_index = 0;
aquafollowballoon = false;

if (global.chapter == 5 && i_ex(obj_pink_enemy)) {
	depth -= y;

	if (i_ex(obj_date_ui) && (obj_date_ui.con == 1 || obj_date_ui.con == 2)) {
		depth = -99999999;
		mywriter.depth = depth - 1;
	}
}

heart_random_timer = 0;
heart_x_random[8] = 0;
heart_y_random[8] = 0;
targetaqua = -4;
flowery_float = false;
flowery_aqua_float = false;
