if (object_is(skill, 4018))
{
    with (scr_guiCreateInteractive(global.guiBaseContainerVisible, skill, depth, -15000, -15000))
        parent = other.id;
}
else
{
    scr_use_consum_skill(id, skill, false);
}

with (o_inv_slot)
    alarm[1] = 5;

scr_item_set_stollen();
