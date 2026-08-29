if (file_exists("disclaimercheck.sav"))
{
    if (keyboard_multicheck_pressed(0) || keyboard_multicheck_pressed(1))
    {
        instance_create(0, 0, obj_intro_generator);
        instance_destroy();
    }
}

switch (scene)
{
    case 0:
        draw_alpha += 0.1;
        
        if (draw_alpha >= 1)
            scene++;
        
        break;
    
    case 1:
        cutscene_wait(7);
        break;
    
    case 2:
        draw_alpha -= 0.05;
        
        if (draw_alpha <= 0)
            scene++;
        
        break;
    
    case 3:
        if (cutscene_wait(1))
        {
            instance_create(0, 0, obj_intro_generator);
            
            if (!file_exists("disclaimercheck.sav"))
            {
                ini_open("disclaimercheck.sav");
                ini_write_string(" ", " ", " ");
                ini_close();
            }
            
            instance_destroy();
        }
}
