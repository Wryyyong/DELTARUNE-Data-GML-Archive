surf = surface_create(400, 300);
index = 0;
daddy = -4;
simple = false;

if (instance_exists(obj_parallax_cliffs)) {
	daddy = 681;
} else if (instance_exists(obj_parallax_cliffs_simple)) {
	daddy = 599;
	simple = true;
}

sun_colors_1 = [6815743, 6815743, 7992660, 16737369, 2187263, 16776983, 2220543, 11359231];
sun_colors_2 = [5888767, 5888767, 6881068, 16732484, 4026623, 16767516, 3005695, 12349695];
