if (global.hitstop) exit;

//fazendo meu rastro desaparecer
image_alpha -= 0.1;
//diminuindo meu tamanho conforme o tempo passa
image_xscale -= 0.05;
image_yscale -= 0.05;


if(image_alpha <= 0 or image_yscale <= 0 or image_xscale <= 0) instance_destroy();