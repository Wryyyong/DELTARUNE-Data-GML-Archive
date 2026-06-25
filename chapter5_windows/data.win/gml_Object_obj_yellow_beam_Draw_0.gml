d_line_width_color(origin_x, origin_y, goal_x, goal_y, width, color, color);
d_circle_color(goal_x, goal_y, circle_width * size_multiply, color, color, false);
size_counter++;
size_multiply = 1 + (sin(1.5707963267948966 + (size_counter * pi)) * 0.05);
