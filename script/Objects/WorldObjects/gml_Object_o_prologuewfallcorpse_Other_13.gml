if (!is_execute)
{
    with (scr_container_create(4756))
    {
        scr_inventory_add_item(3119);
        scr_inventory_add_item(4999);
        scr_inventory_add_item(4942);
        scr_inventory_add_item(4942);
        scr_inventory_add_item(4952);
        scr_inventory_add_item(5190);
        scr_inventory_add_item(4809);
        
        with (scr_inventory_add_item(5187))
            charge = 1;
        
        with (scr_inventory_add_item(5186))
            charge = 2;
        
        with (scr_inventory_add_weapon("Gambeson", UnknownEnum.Value_1))
            scr_inv_atr_set("Duration", 85);
        
        with (scr_inventory_add_weapon(choose("Mail Coif", "Cone Helmet", "Flat Kettle Helmet"), UnknownEnum.Value_1))
            scr_inv_atr_set("Duration", 80);
        
        with (scr_inventory_add_weapon("Guard Bow", UnknownEnum.Value_1))
            scr_inv_atr_set("Duration", 90);
        
        scr_inventory_add_item(5277, id, irandom_range(16, 20));
    }
    
    is_execute = true;
}
else
{
    event_user(5);
}

enum UnknownEnum
{
    Value_1 = 1
}
