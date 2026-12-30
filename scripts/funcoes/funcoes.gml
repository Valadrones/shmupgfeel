global.debug = false;

//definindo o destino da transição
global.destino = rm_inicio;

global.transicao = false;

function sendo_destruido(_particula = particula_tiro)
{
	instance_destroy();
	instance_create_depth(x,y,"particulas", _particula)
	
}

function screen(_treme = 1)
{
	if (instance_exists(screenshake))
	{
		with(screenshake)
		{
			if (_treme > treme)
			{
				treme = _treme;	
			}
		}
	}
	
}

function inicia_efeito_mola()
{
	//iniciando as variaveis
	xscale = image_xscale;
	yscale = image_yscale;
}


//vai definir o valor que vai ter o meu "amassar"
function efeito_mola(_xscale = image_xscale, _yscale = image_yscale)
{
	xscale = _xscale;
	yscale = _yscale;
}

function retorna_mola(_qtd = .1)
{
	xscale = lerp(xscale, image_xscale, _qtd);
	yscale = lerp(yscale, image_yscale, _qtd);
}

function desenha_efeito_mola()
{
	draw_sprite_ext(sprite_index,image_index,x,y,xscale,yscale,image_angle,image_blend,image_alpha);	
}

function inicia_efeito_branco()
{
	tomei_dano = 0;	
}

function timer_efeito_branco(_tempo = 1)
{
	tomei_dano = _tempo;	
}

function contador_efeito_branco()
{
		if (tomei_dano > 0)
	{
		tomei_dano--;	
	}	
}

function desenha_efeito_branco(_funcao_desenho = 0)
{
	if (tomei_dano)
	{
		shader_set(branco);
		_funcao_desenho();
		shader_reset()
	}
	else
	{
		_funcao_desenho();
	}
}

function efeito_som(_som = sfx_laser1, _variacao = .1)
{
	var _pitch = random_range (1 - _variacao, 1 + _variacao);
	audio_play_sound(_som, 0, 0, , , _pitch);
}

//mudar de room
function muda_room_transicao()
{
	room_goto(global.destino);	
	audio_stop_all();
}

function fechajogo()
{
	game_end();	
}

function finaliza_transicao()
{
	global.transicao = false;
}