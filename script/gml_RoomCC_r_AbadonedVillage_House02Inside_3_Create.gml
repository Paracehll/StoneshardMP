var_color[0] = 0.43137254901960786;
var_color[1] = 0.39215686274509803;
var_color[2] = 0.6352941176470588;

for (var i = 3; i < 24; i += 3)
{
    var_color[i] = var_color[0];
    var_color[i + 1] = var_color[1];
    var_color[i + 2] = var_color[2];
}
