funcion stock_actual<- ver_stock(stock)
	definir stock_actual Como Entero;
	
	stock_actual<-stock;
	

FinFuncion


funcion stock_entrada<-RegistrarEntrada(stock_actual, entrada)
	
	definir stock_entrada Como Entero;
	
	si entrada>0 Entonces
		
		Escribir "Entrada de mercancia registrada";
		stock_entrada<-stock_actual+entrada;
		
	sino
		stock_entrada<-stock_actual;
		Escribir "no se permiten entradas negativas";
	FinSi
	

FinFuncion


funcion stock_salida<-RegistrarSalida(stock_actual, salida)
	
	Definir stock_salida Como Entero;
	
	si salida >0 Entonces
		
		si salida>stock_actual Entonces
			stock_salida<-stock_actual;
			Escribir "stock insuficiente";
			
		SiNo
			Escribir "Venta realizada con éxito";
			stock_salida<-stock_actual-salida;
			
			si stock_salida <5 Entonces
				escribir "alerta: stock critico";
				Escribir "";
			FinSi
			
			si stock_actual == 0 Entonces
				escribir "no hay stock";
			FinSi
			
		FinSi

	SiNo
		stock_salida<-stock_actual;
		Escribir "no se permiten valores negativos";
		
	FinSi
	
FinFuncion

Proceso Inventario
	
	
	
	
	Definir stock, opcion, entrada, salida Como Entero;
	
	stock<-50;
	
	Repetir
		
		Escribir "ingrese la operacion a realizar";
		Escribir "1. Ver stock actual";
		Escribir "2. Registrar entrada";
		Escribir "3. Registrar salida";
		Escribir "0. Salir";
		Leer opcion;
		
		segun opcion Hacer
			1:
				Escribir "el stock actual es de ", ver_stock(stock), " unidades";
			2: 
				escribir "ingrese la cantidad a agregar";
				Leer entrada;
				stock<-RegistrarEntrada(stock, entrada);
			3:
				Escribir "ingrese la cantidad que desea retirar";
				leer salida;
				stock<-RegistrarSalida(stock, salida);
				
			0:
				Escribir "cerrando proceso";
				
			De Otro Modo:
				Escribir "opcion no valida";
				Escribir "";
				
				
		FinSegun
	Hasta Que opcion==0;
	
	
FinProceso
