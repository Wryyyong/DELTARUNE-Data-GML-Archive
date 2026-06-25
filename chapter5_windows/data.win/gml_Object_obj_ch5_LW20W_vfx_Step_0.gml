if (fadecon < 1)
	exit;

fademarksin++;
ominousfademarker1.image_yscale = abs(sin(fademarksin / 60) * 0.05) + 0.85;
ominousfademarker2.image_xscale = abs(sin(fademarksin / 90) * 0.05) + 0.85;
ominousfademarker3.image_xscale = abs(sin(fademarksin / 90) * 0.05) + 0.85;
ominousfademarker3.image_yscale = abs(cos(fademarksin / 90) * 0.05) + 0.85;
