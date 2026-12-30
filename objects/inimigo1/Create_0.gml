
vida = 2;
inicia_efeito_mola();
inicia_efeito_branco();
//alarm[0]= game_get_speed(gamespeed_fps) * 2;
tempo_tiro = random_range(60, 180);
timer_tiro = tempo_tiro;

ia_inimigo = function()
{
efeito_som (sfx_laser2, .1);
var _tiro = instance_create_layer(x,y,"tiro",inimigo1_tiro);
		
		//editando o tiro
//velv = lerp(velv,vel,.1);
//_tiro.y += velv;
_tiro.velv = 5;
}

morrendo = function()
{
	//screen(3);
	//var _chance = random(100);
	//if (_chance > 50)
	//{
	//instance_create_layer(x,y,layer,pwrup_vida);
	//}
	{
		efeito_mola(1.5, .5);
		timer_efeito_branco(2);
		screen(3);
		ativa_hitstop(1);
		if (vida > 1)
		{
			vida--;
			instance_destroy(other);

		}
		else
		{
			instance_destroy();
			instance_destroy(other);
			var _part = instance_create_layer(x,y,layer,particula_inimigo_exp);
			_part.image_angle = random(359);
			efeito_som(sfx_explosion, .1);
		}
	}
}

metodo_atirando = function()
{
	//diminuindo timer tiro
	timer_tiro --;
	
	//se o timer do tiro for zerado, eu atiro
	if (timer_tiro <=0)
	{
		ia_inimigo();
		timer_tiro = tempo_tiro;
	}
	
	
}

criado_in_sequence = in_sequence;