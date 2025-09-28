Proceso PiedraPapelTijeras
    Definir eleccion, jugador, maquina Como Entero
    Definir continuar Como Logico
    Definir entrada Como Cadena
    Definir valido Como Logico
    Definir i Como Entero
    
    continuar <- Verdadero
	
    Mientras continuar Hacer
        Escribir "===== Piedra, Papel o Tijeras ====="
        Escribir "1. Jugar/Volver a jugar"
        Escribir "2. Salir"
        
        // Validación de entrada de menú
        Repetir
            Escribir "Elige una opción (1 o 2):"
            Leer entrada
            
            valido <- Verdadero
            Para i <- 1 Hasta Longitud(entrada) Hacer
                Si Subcadena(entrada,i,i) < "0" O Subcadena(entrada,i,i) > "9" Entonces
                    valido <- Falso
                FinSi
            FinPara
            
            Si valido Entonces
                eleccion <- ConvertirANumero(entrada)
                Si eleccion < 1 O opcion > 2 Entonces
                    valido <- Falso
                FinSi
            FinSi
            
            Si No valido Entonces
                Escribir "Entrada inválida, intenta de nuevo."
            FinSi
        Hasta Que valido
		
        Segun eleccion Hacer
            1:
                // Elegir opción del jugador con validación
                Repetir
                    Escribir "Elige: 0 = Piedra, 1 = Papel, 2 = Tijeras"
                    Leer entrada
                    
                    valido <- Verdadero
                    Para i <- 1 Hasta Longitud(entrada) Hacer
                        Si Subcadena(entrada,i,i) < "0" O Subcadena(entrada,i,i) > "9" Entonces
                            valido <- Falso
                        FinSi
                    FinPara
                    
                    Si valido Entonces
                        jugador <- ConvertirANumero(entrada)
                        Si jugador < 0 O jugador > 2 Entonces
                            valido <- Falso
                        FinSi
                    FinSi
                    
                    Si No valido Entonces
                        Escribir "Entrada inválida, intenta de nuevo."
                    FinSi
                Hasta Que valido
				
                // Mostrar elecciones
                Segun jugador Hacer
                    0: Escribir "Tú elegiste: Piedra"
                    1: Escribir "Tú elegiste: Papel"
                    2: Escribir "Tú elegiste: Tijeras"
                FinSegun
				
                // Elegir opción de la máquina
                maquina <- azar(3) // genera 0, 1 o 2
                Segun maquina Hacer
                    0: Escribir "La máquina eligió: Piedra"
                    1: Escribir "La máquina eligió: Papel"
                    2: Escribir "La máquina eligió: Tijeras"
                FinSegun
				
                // Determinar ganador
                Si jugador = maquina Entonces
                    Escribir "Empate!"
                Sino
                    Si (jugador = 0 Y maquina = 2) O (jugador = 1 Y maquina = 0) O (jugador = 2 Y maquina = 1) Entonces
                        Escribir "¡Ganaste!"
                    Sino
                        Escribir "La máquina gana!"
                    FinSi
                FinSi
				
            2:
                Escribir "Gracias por jugar. ¡Hasta luego!"
                continuar <- Falso
        FinSegun
    FinMientras
FinProceso