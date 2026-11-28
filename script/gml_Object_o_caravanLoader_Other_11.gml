var _caravanKeyLast = "N/A";

if (global.caravanUpgradeKeyLast != "N/A")
    _caravanKeyLast = global.caravanUpgradeKeyLast;
else if (global.caravanAppearanceKeyLast != "N/A")
    _caravanKeyLast = global.caravanAppearanceKeyLast;

if (_caravanKeyLast != "N/A")
{
    with (o_caravanUpgradeArea)
    {
        if (scr_array_get_index(upgradeKeysArray, _caravanKeyLast) != -1)
        {
            other.upgradeAreaX = x;
            other.upgradeAreaY = y;
            other.upgradeAreaWidth = sprite_width;
            other.upgradeAreaHeight = sprite_height;
            break;
        }
    }
}

instance_destroy(o_caravanUpgradeArea);
