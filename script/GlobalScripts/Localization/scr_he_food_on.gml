function scr_he_food_on()
{
    return !(variable_global_exists("he_food") && is_string(global.he_food) && global.he_food == "Off");
}
