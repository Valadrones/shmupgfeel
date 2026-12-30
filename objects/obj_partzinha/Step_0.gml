if(variable_global_exists(global.hitstop))
{
	if(global.hitstop) exit;
}

//diminuindo a minha vida
vida_atual--;

var _val = vida_atual / vida_max;
//fazer a particula ficar transparente
image_alpha = _val;
//fazer a particula perder velocidade
velh = (_val*_val) * velh_original;
velv = _val *velv_original * _val;

var _nova_cor = merge_colour($7F6879,cor_original,_val);
image_blend = _nova_cor;

//fazendo a particula diminuir de tamanho
image_xscale = escala_original * _val;
image_yscale = image_xscale;


////destruir a particula quando ela sumir por completo
//if(image_alpha <= 0) instance_destroy();
if(vida_atual <=0) instance_destroy();


x+= velh;
y+= velv;