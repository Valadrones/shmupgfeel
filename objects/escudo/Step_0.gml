if (global.hitstop) exit;

if (image_index <= 0.1 && image_speed < 0)
{
	instance_destroy()
	player.meu_escudo = noone;
}

//se acabou o tempo do escudo, vou diminuir meu image_speed;]

timer_escudo--;
if(timer_escudo <= 0)
{
	if (!toquei_som) 
	{
		efeito_som(sfx_shieldDown, 0);
		toquei_som = true;
	}
	image_speed = -0.7;
}