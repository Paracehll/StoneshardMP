x = _target.x + _x;
y = _target.y + _y;
draw_set_colour(c_focus);
draw_rectangle(x, y, x + _width, y + _height, false);
draw_set_colour(make_colour_rgb(37, 38, 49));
draw_rectangle(x + 1, y + 1, (x + _width) - 1, (y + _height) - 1, false);
draw_set_colour(make_colour_rgb(44, 45, 57));
draw_rectangle(x + 2, y + 2, (x + _width) - 2, (y + _height) - 2, false);
