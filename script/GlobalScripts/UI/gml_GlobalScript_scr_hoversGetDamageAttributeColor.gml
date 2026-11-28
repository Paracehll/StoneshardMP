function scr_hoversGetDamageAttributeColor(arg0)
{
    if (arg0 == "Fire_Damage")
        return make_color_rgb(242, 141, 49);
    else if (arg0 == "Poison_Damage")
        return make_color_rgb(88, 175, 19);
    else if (arg0 == "Shock_Damage")
        return make_color_rgb(255, 246, 181);
    else if (arg0 == "Frost_Damage")
        return make_color_rgb(115, 192, 222);
    else if (arg0 == "Caustic_Damage")
        return make_color_rgb(94, 239, 37);
    else if (arg0 == "Arcane_Damage")
        return make_color_rgb(152, 114, 236);
    else if (arg0 == "Unholy_Damage")
        return make_color_rgb(236, 77, 73);
    else if (arg0 == "Sacred_Damage")
        return make_color_rgb(255, 246, 181);
    else if (arg0 == "Psionic_Damage")
        return make_color_rgb(80, 74, 234);
    else
        return 16777215;
}
