
if (!in_sequence && criado_in_sequence)
{

}
else
{
var _part = instance_create_layer(x,y,layer,particula_inimigo_exp);
_part.image_angle = random(359);
efeito_som(sfx_explosion, .1);
}

morrendo();