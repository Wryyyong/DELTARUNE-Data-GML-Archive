if (sequence_name == "")
	sequence_name = string(image_blend);

image_speed = 0;
sequence_index = image_index + 1;
visible = false;

if (scr_debug())
	image_alpha = 0.25;
