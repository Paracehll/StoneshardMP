event_inherited();
scr_globaltile_set("VerrenCart", true, gridX, gridY);
scr_globaltile_set("village_index", 4, gridX, gridY);
scr_globaltile_set("jail", "r_villagehalljail", gridX, gridY);

for (var i = 0; i < 1; i++)
{
    for (var j = 0; j < 1; j++)
        scr_globaltile_set("Fraction", "GrandMagistrate", gridX + i, gridY + j);
}

var _brynn = scr_globalFractionGetVillage("Brynn", "GrandMagistrate");
ds_map_add(_brynn, "x", gridX);
ds_map_add(_brynn, "y", gridY);
