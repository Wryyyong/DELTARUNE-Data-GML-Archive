if (abs(apparent - global.tension) < 20)
	apparent = global.tension;

if (apparent < global.tension)
	apparent += 20;

if (apparent > global.tension)
	apparent -= 20;

alphamod = scr_approach(alphamod, 0, 0.15);

if (alphamod == 0)
	instance_destroy();
