var_color[0] = 0.2901960784313726;
var_color[1] = 0.2901960784313726;
var_color[2] = 0.5254901960784314;

for (var i = 3; i < 24; i += 3)
{
    var_color[i] = var_color[0];
    var_color[i + 1] = var_color[1];
    var_color[i + 2] = var_color[2];
}
