var_color[0] = 0.47843137254901963;
var_color[1] = 0.25882352941176473;
var_color[2] = 0.47058823529411764;

for (var i = 3; i < 24; i += 3)
{
    var_color[i] = var_color[0];
    var_color[i + 1] = var_color[1];
    var_color[i + 2] = var_color[2];
}
