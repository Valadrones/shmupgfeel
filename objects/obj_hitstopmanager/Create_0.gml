timer_hitstop = 0;
lista_backgrounds = pega_backgrounds();
bgs_hspeed = [];
bgs_vspeed = [];

desfaz_hitstop = function()
{
	//se não ta tendo hitstop, não faço nada
	if (!global.hitstop) return;
	// ta tendo hitstop, então vamos diminuir o timer
	timer_hitstop --;
	
	//parando animação de todo mundo
	with(all)
	{
		image_speed = 0;
	}
	
	//se o timer zerou, acabo com o hitstop
	if (timer_hitstop <= 0) 
	{
		global.hitstop = false;
		
		
		destrava_backgrounds(lista_backgrounds,bgs_hspeed,bgs_vspeed);
		
		
		with(all)
		{
			image_speed = 1;
		}
	}
}