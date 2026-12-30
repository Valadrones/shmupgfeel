// se hitstop está ativo, aí eu trabalho
desfaz_hitstop();

if (keyboard_check_pressed(ord("O"))) 
{
	global.hitstop = true;
	timer_hitstop = 60;
	
	//travando meus backgrounds
	trava_backgrounds(lista_backgrounds);
}