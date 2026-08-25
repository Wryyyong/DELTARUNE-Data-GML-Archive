failcount = 0;
failtimer = failtimer_max_frames;
puzzle_phase = 0;
stepsound_play = false;
state = 0;
bonus_alpha = 0;
bonus_col = 65280;
bonus_delay = 0;
bonus_delay_amount_frames = 8;
tick = 0;
timer = 0;
nottriedyet = true;
frame = 3;
stillflying = false;
showfinaltime = 0;
startuptime = 3;
mainsprite = 4992;
cutscene_mode = 0;
introcutscene = 0;
override_pan = false;

if (simple_mode)
	mainsprite = 7721;

image_speed = 0;

solve_function = function() {
	show_debug_message("Puzzle was completed but nothing has been set up to happen! Add a solve_function to the instance creation code!");
};

start_function = function() {
	show_debug_message("Puzzle has started!");
};

end_function = function() {
	show_debug_message("Puzzle has finished!");
};

scr_depth();
