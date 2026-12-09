## Pruebas

**Prueba con bounce**:
	
Si cambio el bounce de CajaRampa de 0.0 a 0.7, cuando se caiga a la rampa, empieza flipandose muchas veces, hasta que llega al final de la rampa y choca con la pared.
Esto es interesante, porque teniendo bounce a 0.0, se desliza sin flipar, como una caja pesada o una caja sin impulso inicial.

**Prueba con caja dormido y activo**:
	
Al principio, cajaReposo esta dormido, sin moverse y nada. Dando impulsos ya empieza moverse a un lado, hasta que velocidad se acaba y se duerma otra vez. 
Lo curioso, es que dando impulsos muchas veces, osea spameando, se mueva mas rapido.

Al cambiar una variable en banco.gd `@export var impulso_caja: float = 9999.0`, si doy al impulsar a la caja, las fisicas se rompan completamente, 
y la caja se pasa por paredes sin caerse en velocidad absurda.

**Prueba con caja pendulo**:
	
Dando al boton "Balancear", la caja de pendulo empieza a balancearse en la cuerda y a girar alrededor de un punto de giro.
Si dar al balancear al tiempo, la caja se balancea perfectamente sin pararse. Lo que entiendo, es que el boton tambien aplica impulso a la caja para que se balancea.

Al cambiar una variable en banco.gd `@export var impulso_pendulo: float = 4444.0`, si doy al balancear, la caja se balancea muy rapido, pero si doy otro clic al boton se cambia su direccion. 
No sé porque esta pasando eso, pero creo que es por valor grande de impulso obviamente.
