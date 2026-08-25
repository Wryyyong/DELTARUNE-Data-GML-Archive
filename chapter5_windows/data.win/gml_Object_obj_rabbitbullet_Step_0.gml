jumpsiner += sinerspeed;

if (image_alpha < 1 && active == 0)
	image_alpha += 0.1;
else
	active = 1;

bottomy = (obj_growtangle.y + (obj_growtangle.sprite_height / 2)) - 20;
jsine = sin(jumpsiner / jumpspeed) * jumpheight;
y = (bottomy + jsine) - jumpheight;
image_speed = 0;
image_index = 1;

if (jsine > 0)
	image_index = 2;

if (jsine > (jumpheight / 2))
	image_index = 0;

if (x <= (obj_growtangle.x - (obj_growtangle.sprite_width / 2) - 40) && sprite_index != spr_rabbitbullet_netskie)
	image_alpha -= 0.1;

if (sprite_index == spr_rabbitbullet_netskie) {
	if (x < (obj_growtangle.x + 100) && x > (obj_growtangle.x - 100) && y < (obj_growtangle.y + 75) && y > (obj_growtangle.y - 75))
		insidebox = true;

	if (insidebox) {
		if (x < (obj_growtangle.x - 100) || x > (obj_growtangle.x + 100) || y < (obj_growtangle.y - 75) || y > (obj_growtangle.y + 75)) {
			slowcon = 1;
			friction = 0.3;
		}
	}
}

if (slowcon && sinerspeed > 0)
	sinerspeed -= 0.1;
