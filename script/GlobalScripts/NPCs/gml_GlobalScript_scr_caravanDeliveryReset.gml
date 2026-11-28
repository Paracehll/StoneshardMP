function scr_caravanDeliveryReset()
{
    ds_map_set(global.caravanDataMap, "deliveryLocationKey", "N/A");
    ds_map_set(global.caravanDataMap, "deliveryTimestamp", 0);
}
