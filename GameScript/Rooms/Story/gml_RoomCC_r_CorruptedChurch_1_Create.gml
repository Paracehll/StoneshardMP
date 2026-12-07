var_color[0] = 0.5647058823529412;
var_color[1] = 0.5882352941176471;
var_color[2] = 0.792156862745098;

for (var i = 3; i < 24; i += 3)
{
    var_color[i] = var_color[0];
    var_color[i + 1] = var_color[1];
    var_color[i + 2] = var_color[2];
}
