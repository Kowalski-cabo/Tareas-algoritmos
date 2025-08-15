// Notas pa exponer:     :)
// En este codigo voy a reutilizar la variable resultado en todos los SubProceso 
// Tabmbien cambie las Funciones por SubProceso para mejorar la estructura y quite los "por valor " los cambie por "por referencia "
// se restablece el valor de resultado en 0 o 1 segun sea necesario para reutilizar la variable


/// Estructura de la suma
// recordatorio del n-1 para que al programa no se confunda ya que el empieza de 0 y no cuente un valor de mas
SubProceso  suma ( n Por Referencia )
	resultado = 0
	Para i <- 0 Hasta n-1 Con Paso 1 Hacer
		Escribir "Ingrese valor ",(i+1)
		Leer p
		resultado = resultado+p
	Fin Para
	//Limpiar y depurar
	Limpiar Pantalla
	Esperar 1 Segundos
	Escribir "El resultado de la suma es ",resultado
	Esperar 3 Segundos
	Limpiar Pantalla
Fin Subproceso

/// estructructura resta
SubProceso  resta ( n Por Referencia )
	resultado =0
	Para i <-0  Hasta n-1 Con Paso 1 Hacer
		Escribir "Ingrese valor ",(i+1)
		Leer p
		resultado = resultado-p
	Fin Para
	//Limpiar y depurar
	Limpiar Pantalla
	Esperar 1 Segundos
	Escribir "El resultado de la resta es ",resultado
	Esperar 3 Segundos
	Limpiar Pantalla
Fin subproceso

SubProceso  multiplicacion ( n Por Referencia)
	resultado =1
	
	Para i =0 Hasta n-1 Con Paso 1 Hacer
		Escribir "Ingrese valor ",(i+1)
		Leer p
		resultado = resultado*p
	Fin Para
	//Limpiar y depurar
	Limpiar Pantalla
	Esperar 1 Segundos
	Escribir "El resultado de la multiplicacion es ",resultado
	Esperar 3 Segundos
	Limpiar Pantalla
Fin subproceso

SubProceso division ( a Por Referencia,b Por Referencia)
	resultado <- a / b
	//Limpiar y depurar
	Limpiar Pantalla
	Esperar 1 Segundos
	Escribir "El resultado de la division es ",resultado
	Esperar 3 Segundos
	Limpiar Pantalla
Fin subproceso

subproceso raizz ( n Por Referencia )
	Definir resultado Como Real
	resultado <-   RAIZ(n)
	//Limpiar y depurar
	Limpiar Pantalla
	Esperar 1 Segundos
	Escribir "El resultado de la raiz es ",resultado
	Esperar 3 Segundos
	Limpiar Pantalla
Fin subproceso

subproceso potencia ( a Por Referencia,b Por Referencia )
	Definir resultado Como Real
	resultado <- a ^ b
	//Limpiar y depurar
	Limpiar Pantalla
	Esperar 1 Segundos
	Escribir "El resultado de la potencia es ",resultado
	Esperar 3 Segundos
	Limpiar Pantalla
Fin subproceso

Algoritmo calculadora   ///  programa principal
	
	// variables glovales
// aqui hay una tipo redundancia con la variables glovales ya que las puedo usar aunque no las pase a los SubProceso pero lo dejo asi para no perderme
	Definir entrada Como Entero
	Definir  resultado Como Real
	Definir p Como Entero
	Definir a,b Como Real
	

	Repetir
		Limpiar Pantalla
		// Restablecer variables glovales por si hay algun error en las iteraciones y Limpiar Pantalla
		p=0
		a=0
		b=0
		resultado =0
		
		// menu del usuario
		Escribir "Calculadora : "
		Escribir " 1. Suma "
		Escribir " 2. Resta "
		Escribir " 3. Multiplicación "
		Escribir " 4. División"
		Escribir " 5  Raiz "
		Escribir " 6  Potencia "
		Escribir " Pulse 7 para salir "
		Leer entrada
		
		Segun entrada Hacer
			1:
				Escribir " Suma "
				Escribir "Cuantos valores quiere sumar ?"
				leer p 
				Repetir
					Escribir "-Opcion Invalida- "
					Escribir  "Por favor ingrese 2 valores o mas"
					leer p
				Hasta Que p > 1
				suma(p)
			2:
				Escribir " Resta"
				Escribir "Cuantos valores quiere restar ?"
				leer p 
				Repetir
					Escribir "-Opcion Invalida- "
					Escribir  "Por favor ingrese 2 valores o mas"
					leer p
				Hasta Que p > 1
				resta(p)
			3:
				Escribir " Multiplicacion " 
				Escribir "Cuantos valores quiere multiplicar ?"
				leer p 
				Repetir
					Escribir "-Opcion Invalida- "
					Escribir  "Por favor ingrese 2 valores o mas"
					leer p
				Hasta Que p > 1
				multiplicacion(p)
			4:
				Escribir " Division \n\n"
				Escribir "Ingrese 2 valores para dividir?"
				Escribir "Valor 1"
				Leer a
				Escribir "Valor 2"
				Leer b
				division(a,b)
			5:
				Escribir " Raiz "
				Escribir "Ingrese el valor a calcular raiz ?"
				leer p 
				raizz(p)
			6:
				Escribir " Potencia "
				Escribir "Ingrese la base y exponente  ?"
				Escribir "ingrese la base "
				Leer a
				Escribir "ingrese el exponente"
				Leer b
				potencia(a,b)
			De Otro Modo:
				// opciones fuera de los parametros establecidos
				Escribir " -Opcion invalida- "
		Fin Segun
	Hasta Que (entrada = 7)
	
FinAlgoritmo
