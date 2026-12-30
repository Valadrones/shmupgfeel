// Inherit the parent event
event_inherited();

vida = 10000;
contador = 0;
decidi_direcao = false;
//variavel que controla estado
estado = "chegando";
tempo_carregando = game_get_speed(gamespeed_fps) * 2;
timer_carregando = 0;
inicia_efeito_mola();
inicia_efeito_branco();
//state machine
maquina_de_estado = function()
{
	//função switch
	switch(estado)
	{
		//casos estado de chegando
		case "chegando":
		{
			if (y < 160)
			{
				vspeed = 1.2;
			}
			else
			{
				
				estado = "carregando";
			}
		}
		break;
		
		case "carregando":
		{
			vspeed = 0;
			timer_carregando++;
			
			if(timer_carregando >= tempo_carregando)
			{
				timer_carregando = 0;
				estado = choose("carregando", "carregando");
				contador++;
			}
		}
		break;
		
		case "atirando":
		{
			if (instance_exists(player))
			{
				efeito_som(sfx_laser2);
				var _dir = point_direction(x,y, player.x, player.y);
				var _tiro = instance_create_layer(x,y,layer,inimigo3_tiro1);
				_tiro.image_angle = _dir +90;
				_tiro.direction = _dir;
				_tiro.speed += 5;
			}

			estado = "carregando";
			
		}
		break;
		
		case "atirando2":
		{
			var _ang = 255;
			efeito_som(sfx_laser2, .1);
				repeat(3)
				{
					
					var _tiro = instance_create_layer(x,y,layer,inimigo3_tiro2);
					_tiro.direction = _ang; //270, 315
					_tiro.speed += 5;
					
					_ang += 15;
				}


			if (contador < 3)
			{
				estado = "carregando";
			}
			else
			{
				estado = "fugindo";
			}
		}
		break;
		
		case "fugindo":
		{
			if (decidi_direcao == false)
			{
				hspeed = 0;
				vspeed = 0;
				decidi_direcao = true;
			}
			if (y <= -200) 
			{
				instance_destroy();
			}
			//else
			//{
				
			//	estado = "carregando";
			//}
		}
		break;
	}
}

morrendo = function()

{
	efeito_mola(image_xscale * 1.1,image_yscale * .9);
	timer_efeito_branco(2);
	screen(3);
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