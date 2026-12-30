// Inherit the parent event
event_inherited();

vida= 5;
inicia_efeito_mola();
inicia_efeito_branco();
alarm[0]= game_get_speed(gamespeed_fps) * 2;


ia_inimigo = function()
{
efeito_som (sfx_laser2, .1);
var _tiro = instance_create_layer(x,y,"tiro",inimigo2_tiro);
		
		//editando o tiro
_tiro.velv = 5;
}

morrendo = function()
{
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

criado_in_sequence = in_sequence;

