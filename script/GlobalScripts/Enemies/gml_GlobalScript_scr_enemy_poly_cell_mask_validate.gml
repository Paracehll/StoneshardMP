function scr_enemy_poly_cell_mask_validate()
{
    if (poly_cell_mask == -4)
    {
        var _count = array_length(placelist);
        poly_cell_mask = array_create(_count div 2);
        
        for (var i = 0; i < _count; i += 2)
            poly_cell_mask[i div 2] = true;
    }
}
