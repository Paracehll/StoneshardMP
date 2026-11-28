if (scr_full_patern(x, y))
    image_index = 0;

if (scr_pat_prototype(x, y, 1, 0) && scr_pat_prototype(x, y, 0, -1) && !scr_pat_prototype(x, y, 1, 1))
    image_index = 13;

if (scr_pat_prototype(x, y, -1, 0) && scr_pat_prototype(x, y, 0, -1) && !scr_pat_prototype(x, y, -1, 1))
    image_index = 14;

if (scr_pat_prototype(x, y, 1, 0) && scr_pat_prototype(x, y, 0, 1) && !scr_pat_prototype(x, y, 1, -1))
    image_index = 15;

if (scr_pat_prototype(x, y, -1, 0) && scr_pat_prototype(x, y, 0, 1) && !scr_pat_prototype(x, y, -1, -1))
    image_index = 16;

if (scr_pat_prototype(x, y, 1, 0) && scr_pat_prototype(x, y, 0, -1) && !scr_pat_prototype(x, y, 1, 1) && scr_pat_prototype(x, y, -1, 0) && scr_pat_prototype(x, y, 0, 1) && !scr_pat_prototype(x, y, -1, -1))
    image_index = 18;

if (scr_pat_prototype(x, y, -1, 0) && scr_pat_prototype(x, y, 0, -1) && !scr_pat_prototype(x, y, -1, 1) && scr_pat_prototype(x, y, 1, 0) && scr_pat_prototype(x, y, 0, 1) && !scr_pat_prototype(x, y, 1, -1))
    image_index = 17;

if (scr_pat_prototype(x, y, 0, -1) && !scr_pat_prototype(x, y, 0, 1))
    image_index = 1;

if (scr_pat_prototype(x, y, 0, 1) && !scr_pat_prototype(x, y, 0, -1))
    image_index = 2;

if (scr_pat_prototype(x, y, 1, 0) && !scr_pat_prototype(x, y, -1, 0))
    image_index = 3;

if (scr_pat_prototype(x, y, -1, 0) && !scr_pat_prototype(x, y, 1, 0))
    image_index = 4;

if (scr_pat_prototype(x, y, 1, 0) && scr_pat_prototype(x, y, 0, 1) && !scr_pat_prototype(x, y, -1, 0) && !scr_pat_prototype(x, y, 0, -1))
    image_index = 5;

if (scr_pat_prototype(x, y, -1, 0) && scr_pat_prototype(x, y, 0, 1) && !scr_pat_prototype(x, y, 1, 0) && !scr_pat_prototype(x, y, 0, -1))
    image_index = 6;

if (scr_pat_prototype(x, y, 1, 0) && scr_pat_prototype(x, y, 0, -1) && !scr_pat_prototype(x, y, -1, 0) && !scr_pat_prototype(x, y, 0, 1))
    image_index = 7;

if (scr_pat_prototype(x, y, -1, 0) && scr_pat_prototype(x, y, 0, -1) && !scr_pat_prototype(x, y, 1, 0) && !scr_pat_prototype(x, y, 0, 1))
    image_index = 8;

if (scr_pat_prototype(x, y, -1, 0) && scr_pat_prototype(x, y, 0, 1) && !scr_pat_prototype(x, y, 1, 0) && !scr_pat_prototype(x, y, 0, -1) && scr_pat_prototype(x, y, 1, 1) && scr_pat_prototype(x, y, -1, -1))
    image_index = 9;

if (scr_pat_prototype(x, y, 1, 0) && scr_pat_prototype(x, y, 0, 1) && !scr_pat_prototype(x, y, -1, 0) && !scr_pat_prototype(x, y, 0, -1) && scr_pat_prototype(x, y, -1, 1) && scr_pat_prototype(x, y, 1, -1))
    image_index = 10;

if (scr_pat_prototype(x, y, -1, 0) && scr_pat_prototype(x, y, 0, -1) && !scr_pat_prototype(x, y, 1, 0) && !scr_pat_prototype(x, y, 0, 1) && scr_pat_prototype(x, y, -1, 1) && scr_pat_prototype(x, y, 1, -1))
    image_index = 11;

if (scr_pat_prototype(x, y, 1, 0) && scr_pat_prototype(x, y, 0, -1) && !scr_pat_prototype(x, y, -1, 0) && !scr_pat_prototype(x, y, 0, 1) && scr_pat_prototype(x, y, -1, -1) && scr_pat_prototype(x, y, 1, 1))
    image_index = 12;

switch (image_index)
{
    case 1:
        index = choose(23, 24, 25, 26);
        break;
    
    case 11:
        index = 22;
        break;
    
    case 12:
        index = 21;
        break;
    
    case 7:
        index = 20;
        break;
    
    case 8:
        index = 19;
        break;
}

with (o_caveGenerationController)
    alarm[1] = 1;

alarm[1] = 2;
