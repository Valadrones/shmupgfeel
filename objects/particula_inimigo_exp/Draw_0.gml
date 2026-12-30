draw_self();

//desenhando efeito de brilho
gpu_set_blendmode(bm_add);

draw_sprite_ext(sprite_index, image_index, x, y, image_xscale * 1.2, image_yscale * 1.2, image_angle, #FFA500, .4);
draw_sprite_ext(sprite_index, image_index, x, y, image_xscale * 1.5, image_yscale * 1.5, image_angle, c_red, .4);
gpu_set_blendmode(bm_normal);