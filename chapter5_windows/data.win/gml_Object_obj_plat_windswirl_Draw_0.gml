draw_set_color(c_white);
draw_set_alpha(maxalpha);
draw_primitive_begin(pr_trianglestrip);
draw_vertex(xstart, ystart);
var widthmult = 0;
var vertlistlen = array_length(vertlist);

for (var i = 0; i < vertlistlen; i += 4) {
	draw_vertex(vertlist[i], vertlist[i + 1]);
	draw_vertex(vertlist[i + 2], vertlist[i + 3]);
}

draw_vertex(x + lengthdir_x(15, direction), y + lengthdir_y(15, direction));
draw_primitive_end();
draw_set_alpha(1);
