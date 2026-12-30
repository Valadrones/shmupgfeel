//show_debug_overlay(true);
//tocando a musica do jogo
audio_stop_all();
audio_play_sound(musica_fundo,0,1,3,1);


mostrar = true;

layer_enable_fx(layer,false);

// velocidade
vel = 3;
//delay do tiro
espera_tiro = 10;
//timer do tiro
timer_tiro = 0;

//level do tiro
level_tiro = 1;

inicia_efeito_branco()
//controlar o player

//vidas
vidas = 4;

//escudo
escudos = 3;

//saber se tenho escudo
meu_escudo = noone;

tempo_invencivel = game_get_speed(gamespeed_fps);
timer_invencivel = 0;
inicia_efeito_mola();

controla_player = function()
{
	//diminuindo o timer invencível
	timer_invencivel--;
	
	

	//pegando teclas
	var _cima, _baixo, _esq, _dire, _atirar;
	//letra W
	_cima = keyboard_check(ord("W")) or keyboard_check(vk_up);
	_baixo = keyboard_check(ord("S")) or keyboard_check(vk_down);
	_esq = keyboard_check(ord("A")) or keyboard_check(vk_left);
	_dire = keyboard_check(ord("D")) or keyboard_check(vk_right);
	
	_atirar = keyboard_check(vk_space) or mouse_check_button(mb_left);
	
	//velocidade horizontal
	var _velh = (_dire - _esq) * vel;
	x += _velh;
	//impedindo de sair da room pelos lados
	x = clamp(x, sprite_width/2, room_width - sprite_width/2);
	
	//velocidade vertical
	var _velv = (_baixo - _cima) * vel;
	y += _velv;	
	// impedindo de sair da room por cima ou baixo
	y = clamp(y, sprite_height/2, room_height - (sprite_height/2) + 10);


	if (keyboard_check_pressed(ord("E")))
	{
		usa_escudo();	
	}

	com_escudo();
	
	
		//se estou invencivel altero valor de mostrar
	if (timer_invencivel >0 && !meu_escudo)
	{
		mostrar = !mostrar;
	}
	else
	{
		mostrar = true;
	}
	
	//diminuindo timer do tiro
	timer_tiro --;

	if (_atirar && timer_tiro <= 0)
	{
		efeito_mola(1.3, .8);
		audio_stop_sound(sfx_laser1);
		efeito_som(sfx_laser1);
		
		
		if (level_tiro == 1)
		{
			tiro_1();
		}
		else if (level_tiro == 2)
		{
			tiro_2();
		}
		else if (level_tiro == 3)
		{
			tiro_3();	
		}
		else if (level_tiro == 4)
		{
			tiro_4();	
		}
		
		//avisando que o timer resetou		
		timer_tiro = espera_tiro;		
	}
	

}


//metodo tiro 1

tiro_1 = function()
{
		var _x = x + random_range (-5,5);
		//criado o tiro e salvando a id do tiro
		var _tiro = instance_create_layer(_x,y,"tiro",player_tiro);
		
		//editando o tiro
		//_tiro.vspeed -= 10;
}

tiro_2 = function()
{
		var _x = x + random_range (-5,5);
		//criado o tiro e salvando a id do tiro
		var _tiro = instance_create_layer(_x+10,y,"tiro",player_tiro);
		//_tiro.vspeed -= 10;
		_tiro = instance_create_layer(_x-10,y,"tiro",player_tiro);
		//_tiro.vspeed -= 10;
}

tiro_3 = function()
{
		var _x = x + random_range (-5,5);
		//criado o tiro e salvando a id do tiro
		var _tiro = instance_create_layer(_x,y,"tiro",player_tiro);
		_tiro = instance_create_layer(_x+10,y,"tiro",player_tiro);
		_tiro = instance_create_layer(_x-10,y,"tiro",player_tiro);
		////criado o tiro e salvando a id do tiro
		//tiro_1();
		//tiro_2();
}
tiro_4 = function()
{
	
			var _tiro = instance_create_layer(x,y,"tiro",player_tiro);

		_tiro = instance_create_layer(x+10,y,"tiro",player_tiro);
		_tiro = instance_create_layer(x-10,y,"tiro",player_tiro);
		_tiro = instance_create_layer(x+20,y,"tiro",player_tiro);
		_tiro = instance_create_layer(x-20,y,"tiro",player_tiro);
		_tiro = instance_create_layer(x+30,y,"tiro",player_tiro);
		_tiro = instance_create_layer(x-30,y,"tiro",player_tiro);
		_tiro = instance_create_layer(x+40,y,"tiro",player_tiro);
		_tiro = instance_create_layer(x-40,y,"tiro",player_tiro);
		_tiro = instance_create_layer(x+50,y,"tiro",player_tiro);
		_tiro = instance_create_layer(x-50,y,"tiro",player_tiro);
		_tiro = instance_create_layer(x+60,y,"tiro",player_tiro);
		_tiro = instance_create_layer(x-60,y,"tiro",player_tiro);
		_tiro = instance_create_layer(x+70,y,"tiro",player_tiro);
		_tiro = instance_create_layer(x-70,y,"tiro",player_tiro);
		_tiro = instance_create_layer(x+80,y,"tiro",player_tiro);
		_tiro = instance_create_layer(x-80,y,"tiro",player_tiro);
		_tiro = instance_create_layer(x+90,y,"tiro",player_tiro);
		_tiro = instance_create_layer(x-90,y,"tiro",player_tiro);
		_tiro = instance_create_layer(x+100,y,"tiro",player_tiro);
		_tiro = instance_create_layer(x-100,y,"tiro",player_tiro);
		_tiro = instance_create_layer(x+110,y,"tiro",player_tiro);
		_tiro = instance_create_layer(x-110,y,"tiro",player_tiro);
		_tiro = instance_create_layer(x+120,y,"tiro",player_tiro);
		_tiro = instance_create_layer(x-120,y,"tiro",player_tiro);
		_tiro = instance_create_layer(x+130,y,"tiro",player_tiro);
		_tiro = instance_create_layer(x-130,y,"tiro",player_tiro);
		_tiro = instance_create_layer(x+140,y,"tiro",player_tiro);
		_tiro = instance_create_layer(x-140,y,"tiro",player_tiro);
		_tiro = instance_create_layer(x+150,y,"tiro",player_tiro);
		_tiro = instance_create_layer(x-150,y,"tiro",player_tiro);
		_tiro = instance_create_layer(x+160,y,"tiro",player_tiro);
		_tiro = instance_create_layer(x-160,y,"tiro",player_tiro);
}
//ganhando lvl do tiro

ganha_level_tiro = function()
{	
	if (level_tiro < 3)
	{
		level_tiro ++;
	}
}

//desenhando os icones
desenha_icone = function(_icone = spr_gui_vida, _qtd = 1, _y = -30)
{
	//variavel controle repetição do x do icone
	var _x = 0;
	
	//usando laço de repetição repeat
	repeat(_qtd)
	{
		draw_sprite_ext(_icone,0, 30 +_x, _y,1.3,1.3,image_angle,c_white,0.7);
		_x += 30;
	}	
}


//metodo para perder vida
perde_vida = function()
{
	if (timer_invencivel > 0) return;

		screen(10);
		efeito_mola(2, .5);
		retorna_mola(.1);
		timer_efeito_branco(3);
		//var _cor = $73203F;
		
		vidas--;

		timer_invencivel = tempo_invencivel;
		//tomei tiro, eu travo o jogo
		ativa_hitstop(10);
		ativa_damage_flash(c_red);
		
		if (vidas == 0)
		{
			audio_play_sound(sfx_lose,10,0, 2);
			instance_destroy();	
			screen(50);
		}
}
usa_escudo = function()
{
	if (escudos > 0 && meu_escudo = noone)
	{
		escudos--;	

	efeito_som(sfx_shieldUp, 0);
	meu_escudo = instance_create_layer(x,y,"escudo",escudo);

	}
}

	com_escudo = function()
	{
			if (instance_exists(meu_escudo))
		{
			meu_escudo.x = x;
			meu_escudo.y = y;
	
			timer_invencivel = 1;
		}
		else
		{
			meu_escudo = noone;	
		}
	}



//criando a transição na minha posição
layer_sequence_create("transicao1", x, y, sq_transicao2);
global.destino = rm_inicio;
