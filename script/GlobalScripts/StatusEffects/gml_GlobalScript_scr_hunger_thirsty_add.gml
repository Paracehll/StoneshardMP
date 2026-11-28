function scr_hunger_thirsty_add()
{
    scr_hunger_change(Hunger_Change);
    scr_thirsty_change(Thirst_Change);
    Hunger_Change = 0;
    Thirst_Change = 0;
}
