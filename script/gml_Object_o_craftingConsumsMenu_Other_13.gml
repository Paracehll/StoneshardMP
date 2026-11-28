item_array = [];

if (idName == "caravan_fodder")
    canCraft = scr_craft_forage();
else if (idName == "hilda_trinket")
    canCraft = scr_craft_trinket();
else
    canCraft = scr_crafting_recipe_components_check(activeRecipeButton, true);

event_inherited();
