function scr_roadcart11BreweryQuest()
{
    scr_inventory_add_item(5182);
    scr_inventory_add_item(5251);
    scr_inventory_add_item(5268);
    scr_inventory_add_item(3212);
    scr_inventory_add_item(2833);
    scr_inventory_add_item(5084);
    scr_quest_set_progress("LostPlane", "LostCartFind", 1);
    scr_quest_set_progress("LostPlane", "PlaneReturn", 0);
}
