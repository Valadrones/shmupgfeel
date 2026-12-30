velh = 0
velv = 0
vel = 1.2;
dir = 0;
vida = 10;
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
				velv = vel;
			}
			else
			{
				
				estado = "carregando";
			}
		}
		break;
		
		case "carregando":
		{
			velv = 0;
			timer_carregando++;
			
			if(timer_carregando >= tempo_carregando)
			{
				timer_carregando = 0;
				estado = choose("atirando", "atirando2");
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
				var _vel = 3;
				var _velh = lengthdir_x(_vel,_dir);
				var _velv = lengthdir_y(_vel,_dir);
				
				_tiro.image_angle = _dir +90;
				_tiro.direction = _dir;
				_tiro.velv = _velv;
				_tiro.velh = _velh;
			}

			if (contador < 3)
			{
				estado = "carregando";
			}
			else
			{
				estado = "fugindo";
				
				dir = irandom(359);
			}
			
		}
		break;
		
		case "atirando2":
		{
			var _range = 5;
			var _ang = 255 + random_range (-_range, _range);
			efeito_som(sfx_laser2, .1);
				repeat(3)
				{
					
					var _tiro = instance_create_layer(x,y,layer,inimigo3_tiro2);
					// pegando velh com base na direção
					var _vel = _tiro.vel;
					var _velh = lengthdir_x(_vel,_ang);
					var _velv = lengthdir_y(_vel,_ang);
					//passando velh e velv do tiro
					_tiro.velh = _velh;
					_tiro.velv = _velv;

					//_tiro.velv = 5;
					//_tiro.velh = 2;
					_tiro.direction = _ang; //270 //315 //255

					
					_ang += 15;
				}


			if (contador < 3)
			{
				estado = "carregando";
			}
			else
			{
				estado = "fugindo";
				
				dir = irandom(359);
			}
		}
		break;
		
		case "fugindo":
		{
			if (decidi_direcao == false)
			{

				velh = lengthdir_x(vel,dir);
				velv = lengthdir_y(vel,dir);
				decidi_direcao = true;
			}
			//x += velh;

			//y += velv;
			if (y < -100 or y > room_height + 100 or x < -100 or x > room_width + 100) 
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