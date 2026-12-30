// meu menu vai ter as opções
//jogar

//tutorial

//sair

//criando array pra opções do menu
menu =  ["Jogar","Tutorial","Sair"];
//solucao com array pra acoes do menu
//acoes_menu = [function() {room_goto(rm_jogo)},function() {room_goto(rm_tutorial)},game_end];
atual = 0;

margem = 20;

controla_menu = function()
{
	if(!global.transicao)
	{
			// sempre que eu apertar pra baixo, eu desço no menu
		if (keyboard_check_pressed(vk_down) or keyboard_check_pressed(ord("S")))
		{
			atual += 1;
			if (atual > array_length(menu)-1) atual = 0;
	
			//tocando o som do zap
			efeito_som(sfx_zap, .1);
	
			margem = 0;
		}
	}
	
	if(!global.transicao)
	{
		// sempre que eu apertar pra baixo, eu subo no menu
		if (keyboard_check_pressed(vk_up) or keyboard_check_pressed (ord("W")))
		{
			atual -= 1;
			if (atual < 0) atual = array_length(menu)-1;
	
			efeito_som(sfx_zap, .1);
	
			margem = 0;
		}
	}

	//atual = clamp (atual, 0 ,array_length(menu)-1);

	margem = lerp(margem, 40, .1);


	//checando se apertou enter
	if (keyboard_check_pressed(vk_enter) or keyboard_check_pressed(vk_space))
	{
		if (!global.transicao)
		{
			ativa_menu();
		}
	}
	//if (keyboard_check_pressed(vk_enter))
	//{
		// solucao com array pra ações do menu
		//var _acao = acoes_menu[atual];
		//if (is_callable(_acao))
		//{
		//	_acao();
		//}
	
		//solução em codigo pra ações do menu
		//if atual = 0
		//{
		//	room_goto(rm_jogo);
		//}
		//if atual = 1
		//{
		//	room_goto(rm_tutorial);
		//}
		//if atual = 2
		//{
		//	game_end();
		//}
	//}	
}

ativa_menu = function()
{
	switch(atual)
		{
		//jogar
		case 0:
			layer_sequence_create("transicao1",room_width/2,room_height/2,sq_transicao1)
			global.destino = rm_jogo;
			global.transicao = true;
			efeito_som(sfx_twoTone,0);
		break;
			
		//tutorial
		case 1:
			layer_sequence_create("transicao1",room_width/2,room_height/2,sq_transicao1)
			global.destino = rm_tutorial;
			global.transicao = true;
			efeito_som(sfx_twoTone,0);
		break;
		
		//sair
		case 2:
			layer_sequence_create("transicao1",room_width/2,room_height/2,sq_transicao1_1)
			global.transicao = true;
			efeito_som(sfx_twoTone,0);
		break;
		}
}

desenha_menu = function()
{
	var _meiotela = display_get_gui_height() / 2;
	var _alt = string_height("J");
	//alinhando o texto
	draw_set_valign(1);
	draw_set_font(FontMenu);
	//usando laço de repecitao pra desenhar todas as opções do menu
	//laço de repeticao for usa indice, uma condicao de repeticao, e uma acao
	//meu indice começa com valor 0
	// minha condição é enquanto i < 3

	for ( var i = 0; i < array_length(menu); i++)
	{
		var _cor = c_white;
		var _marg = 0;
		if (i == atual)
		{
			_cor = c_red;
			_marg = margem;
		}
	//desenhando opção de jogar
	draw_set_color(_cor);
	draw_text(20 + _marg,_meiotela + i * _alt * 1.7, menu[i]);
	draw_set_color(-1);
	}

	draw_set_valign(-1);
	draw_set_font(-1);	
}