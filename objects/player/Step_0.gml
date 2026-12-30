if (global.hitstop) exit;




//ativando debug
if (keyboard_check_released(vk_tab))
{
	global.debug = !global.debug;	
}

//controlando o player
controla_player();

//mudando o level do tiro
if (keyboard_check_pressed(vk_shift))
{
	level_tiro++;	
}
if (keyboard_check_pressed(vk_control))
{
	level_tiro--;	
}

if (keyboard_check_pressed(vk_enter))
{
	perde_vida();	
}



#region //alternativa escudo
//if (keyboard_check_pressed(ord("E")))
//{
//	if (meu_escudo = noone)
//	{
//	usa_escudo();	
//	}
//}

//if (meu_escudo)
//{
//	meu_escudo.x = x;
//	meu_escudo.y = y;
//}
#endregion

retorna_mola(.4)
contador_efeito_branco();