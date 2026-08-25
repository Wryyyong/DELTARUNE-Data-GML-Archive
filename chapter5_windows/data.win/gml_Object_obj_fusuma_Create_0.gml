image_speed = 0;
open = starts_open;
open_amount = open * 1;
open_amount_eased = open_amount;
x_off = 0;
y_off = 0;
x_max = lengthdir_x(sprite_width, open_direction);
y_max = lengthdir_y(sprite_height, open_direction);
open_time_frames = 15;
open_ease_mode = 1;
auto_timer = auto_period_frames + auto_period_offset;

func_on_closed = function() {
};

func_on_open = function() {
};

ease_curve_open = animcurve_get_channel(3, "fusuma");
ease_curve_close = animcurve_get_channel(3, "fusuma_close");
contents = -4;
scr_depth();
