
//debug level do tiro
if (global.debug)
{
draw_text (20,20, "Level tiro: " + string(level_tiro));
}

// pegando o valor vertical da tela
var _gui_height = display_get_gui_height();
//var _gui_width = display_get_gui_width();

//desenhando a vida e escudo do player
if (!global.transicao)
{
		desenha_icone(spr_gui_vida,vidas,_gui_height -60);
		desenha_icone(spr_gui_escudo,escudos,_gui_height -30);
}