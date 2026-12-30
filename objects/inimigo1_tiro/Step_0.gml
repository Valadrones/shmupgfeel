if (global.hitstop) exit;
if (y > room_height + 50) instance_destroy();

y += velv;
x += velh;

morrendo = function()
{
	instance_destroy();
	
	cria_particulas(,,x,y,velh,velv,cor);
}
