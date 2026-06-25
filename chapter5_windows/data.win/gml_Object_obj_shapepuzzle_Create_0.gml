depth = 999990;
puzzleSize = 60 * image_xscale;
setupComplete = false;
goalCheck = true;
goalHit = false;
image_index = 0;
image_speed = 0;
finalGlow = 0;
insideOnly = true;
puzzleSurfState = -4;
thisroomdone = false;
layer_set_visible("LIGHTPIECES", false);

if (thisroomdone) {
	goalHit = true;
	finalGlow = 0.7;
}

doSolve = function() {
};

inUse = false;
instructionLerp = 0;
