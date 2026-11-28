var_color[0] = 0.24313725490196078;
var_color[1] = 0.28627450980392155;
var_color[2] = 0.2823529411764706;

for (var i = 3; i < 24; i += 3)
{
    var_color[i] = var_color[0];
    var_color[i + 1] = var_color[1];
    var_color[i + 2] = var_color[2];
}
