global.hitstop = false;

//funcao pra chamar hitstop
function ativa_hitstop(_tempo = 30)
{

	//checando se existe um hitstop no jogo
	var _existe = instance_exists(obj_hitstopmanager);
	
	//se hitstop não existe, vou criar ele
	
	if (!_existe) instance_create_depth(0,0,0,obj_hitstopmanager);
	
	
	global.hitstop = true;
	obj_hitstopmanager.timer_hitstop = _tempo;
	
	//travando os backgrounds
	trava_backgrounds(obj_hitstopmanager.lista_backgrounds);
}

//função pra detectar os backgrounds da função atual
function pega_backgrounds()
{
	//pegando as layers da room
	var _layers = layer_get_all();
	
	//pegando tamanho da lista de layers
	var _qtd = array_length(_layers);
	
	var _bgs = [];
	
	for (var i = 0; i < _qtd; i++;)
	{
		//pegando a layer atual
		var _atual = _layers[i];
		
		//descobrindo se a layer é um background
		var _teste = layer_background_get_id(_atual);
		
		//validando se a layer atual é um background
		if (_teste != -1)
		{
			var _nome = layer_get_name(_atual);
			//se a layer atual for background, vou passar o id pra minha lista de bgs
			array_push(_bgs,_nome);
		}
	}
	
	////mostrando conteudo dos meus bgs
	//show_message(_bgs);
	
	
	
	//checando se existe um hitstop no jogo
	var _existe = instance_exists(obj_hitstopmanager);
	
	//se hitstop não existe, vou criar ele
	
	if (!_existe) instance_create_depth(0,0,0,obj_hitstopmanager);
	
	//devolvendo a lista de backgrounds
	return _bgs;
}

//função para travar os backgrounds

function trava_backgrounds(_lista_backgrounds)
{

	//pegando tamanho do array
	var _qtd = array_length(_lista_backgrounds)
	//passando pelo array
	for (var i = 0; i < _qtd; i++;)
	{
		//pegando a layer atual
		var _atual = _lista_backgrounds[i];
		
		//guardando velocidade da layer
		var _vspeed = layer_get_vspeed(_atual);
		var _hspeed = layer_get_hspeed(_atual);
		array_push(obj_hitstopmanager.bgs_hspeed, _hspeed);
		array_push(obj_hitstopmanager.bgs_vspeed, _vspeed);

		//travando a velocidade das layers
		layer_hspeed(_atual,0);
		layer_vspeed(_atual,0);

	}
	
}

function destrava_backgrounds(_lista_backgrounds, _bgs_hspeed, _bgs_vspeed)
{
	//pegando tamanho do array
	var _qtd = array_length(_lista_backgrounds);
	//passando pelo array
	for (var i = 0; i < _qtd; i++;)
	{
		//pegando a layer atual
		var _atual = _lista_backgrounds[i];
		var _hspeed = _bgs_hspeed[i];
		var _vspeed = _bgs_vspeed[i];
		//destravando a velocidade das layers

		layer_hspeed(_atual,_hspeed);
		layer_vspeed(_atual,_vspeed);
	}
}