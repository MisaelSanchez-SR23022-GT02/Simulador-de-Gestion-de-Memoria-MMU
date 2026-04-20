SubProceso InicializarRAM(MarcoOcupado Por Referencia, MarcoPagina Por Referencia)
	i <- 0
	Mientras i <= 3 Hacer
		MarcoOcupado[i] <- 0
		MarcoPagina[i]  <- -1
		i <- i + 1
	FinMientras
FinSubProceso

SubProceso MostrarMapaBits(MarcoOcupado Por Referencia, MarcoPagina Por Referencia)
	Escribir "  [ESTADO ACTUAL DE MARCOS]"
	Escribir "  +----------+----------+----------------+"
	Escribir "  |  MARCO   |  ESTADO  |    CONTENIDO   |"
	Escribir "  +----------+----------+----------------+"
	i <- 0
	Mientras i <= 3 Hacer
		Si MarcoPagina[i] <> -1 Entonces
			Escribir "  |    M", i, "    |    1     |    Pagina ", MarcoPagina[i], "    |"
		Sino
			Escribir "  |    M", i, "    |    0     |    (Libre)     |"
		FinSi
		i <- i + 1
	FinMientras
	Escribir "  +----------+----------+----------------+"
FinSubProceso

Funcion dirFisica <- TraducirDireccion(Presente Por Referencia, MarcoDePagina Por Referencia, paginaLogica, offset)
	TAM_MARCO <- 4096
	Si Presente[paginaLogica] = 0 Entonces
		dirFisica <- -1
	Sino
		marcoFisico <- MarcoDePagina[paginaLogica]
		dirFisica   <- (marcoFisico * TAM_MARCO) + offset
	FinSi
FinFuncion

SubProceso InicializarMarcosUsuario(Marcos_U Por Referencia, cantCargadas Por Referencia)
	j <- 0
	Mientras j <= 2 Hacer
		Marcos_U[j] <- -1
		j <- j + 1
	FinMientras
	cantCargadas <- 0
FinSubProceso

Funcion encontrado <- BuscarPaginaEnMarcos(Marcos_U Por Referencia, pag)
	encontrado <- Falso
	j <- 0
	Mientras j <= 2 Y encontrado = Falso Hacer
		Si Marcos_U[j] = pag Entonces
			encontrado <- Verdadero
		FinSi
		j <- j + 1
	FinMientras
FinFuncion

Funcion victima <- ElegirVictimaOPT(Marcos_U Por Referencia, Referencias Por Referencia, tActual)
	mejorMarco <- 0
	mayorDist  <- -1
	i <- 0
	Mientras i <= 2 Hacer
		pagEnMarco     <- Marcos_U[i]
		dist           <- 99999
		k              <- tActual + 1
		encontroFuturo <- Falso
		Mientras k <= 11 Y encontroFuturo = Falso Hacer
			Si Referencias[k] = pagEnMarco Entonces
				dist           <- k - tActual
				encontroFuturo <- Verdadero
			Sino
				k <- k + 1
			FinSi
		FinMientras
		Si dist > mayorDist Entonces
			mayorDist  <- dist
			mejorMarco <- i
		FinSi
		i <- i + 1
	FinMientras
	victima <- mejorMarco
FinFuncion

Funcion fallos <- SimularFIFO(Referencias Por Referencia)
	Dimension Marcos_F[3]
	cantCargadas <- 0
	InicializarMarcosUsuario(Marcos_F, cantCargadas)
	fallos      <- 0
	punteroFIFO <- 0
	
	Escribir ""
	Escribir "  ============================================="
	Escribir "  |        EJECUTANDO ALGORITMO: FIFO         |"
	Escribir "  ============================================="
	
	t <- 0
	Mientras t <= 11 Hacer
		pag <- Referencias[t]
		Si BuscarPaginaEnMarcos(Marcos_F, pag) = Falso Entonces
			fallos <- fallos + 1
			Si cantCargadas < 3 Entonces
				Marcos_F[cantCargadas] <- pag
				cantCargadas <- cantCargadas + 1
				msg <- "FALLO -> Cargada en Marco Libre"
			Sino
				expulsada <- Marcos_F[punteroFIFO]
				Marcos_F[punteroFIFO] <- pag
				punteroFIFO <- (punteroFIFO + 1) MOD 3
				msg <- "FALLO -> Expulsa P" + ConvertirATexto(expulsada)
			FinSi
		Sino
			msg <- "HIT   -> Ya en memoria"
		FinSi
		
		Escribir "  [T:", t+1, "] Solicita: P", pag, " | ", msg
		Escribir "       RAM actual: [", Marcos_F[0], "|", Marcos_F[1], "|", Marcos_F[2], "]"
		t <- t + 1
	FinMientras
FinFuncion

Funcion fallos <- SimularOPT(Referencias Por Referencia)
	Dimension Marcos_O[3]
	cantCargadas <- 0
	InicializarMarcosUsuario(Marcos_O, cantCargadas)
	fallos <- 0
	
	Escribir ""
	Escribir "  ============================================="
	Escribir "  |       EJECUTANDO ALGORITMO: OPTIMO        |"
	Escribir "  ============================================="
	
	t <- 0
	Mientras t <= 11 Hacer
		pag <- Referencias[t]
		Si BuscarPaginaEnMarcos(Marcos_O, pag) = Falso Entonces
			fallos <- fallos + 1
			Si cantCargadas < 3 Entonces
				Marcos_O[cantCargadas] <- pag
				cantCargadas <- cantCargadas + 1
				msg <- "FALLO -> Cargada en Marco Libre"
			Sino
				v <- ElegirVictimaOPT(Marcos_O, Referencias, t)
				expulsada <- Marcos_O[v]
				Marcos_O[v] <- pag
				msg <- "FALLO -> Expulsa P" + ConvertirATexto(expulsada) + " (Futuro lejano)"
			FinSi
		Sino
			msg <- "HIT   -> Ya en memoria"
		FinSi
		
		Escribir "  [T:", t+1, "] Solicita: P", pag, " | ", msg
		Escribir "       RAM actual: [", Marcos_O[0], "|", Marcos_O[1], "|", Marcos_O[2], "]"
		t <- t + 1
	FinMientras
FinFuncion

Proceso Principal
	Dimension MarcoOcupado[4]
	Dimension MarcoPagina[4]
	Dimension Presente[6]
	Dimension MarcoDePagina[6]
	Dimension Referencias[12]
	
	Referencias[0]<-1; Referencias[1]<-2; Referencias[2]<-3; Referencias[3]<-4; Referencias[4]<-1; Referencias[5]<-2
	Referencias[6]<-5; Referencias[7]<-1; Referencias[8]<-2; Referencias[9]<-3; Referencias[10]<-4; Referencias[11]<-5
	
	Escribir "=========================================================="
	Escribir "      SISTEMA DE SIMULACION DE GESTION DE MEMORIA         "
	Escribir "           Modulo de Administracion MMU                   "
	Escribir "=========================================================="
	
	// ---- FASE 1 ----
	Escribir ""
	Escribir ">> FASE 1: INICIALIZACION DE HARDWARE RAM"
	InicializarRAM(MarcoOcupado, MarcoPagina)
	MostrarMapaBits(MarcoOcupado, MarcoPagina)
	
	MarcoOcupado[0] <- 1
	MarcoPagina[0] <- 1
	MarcoOcupado[1] <- 1
	MarcoPagina[1] <- 2
	Escribir ""
	Escribir ">> Evento: Carga de Procesos Iniciales (P1, P2)..."
	MostrarMapaBits(MarcoOcupado, MarcoPagina)
	
	// ---- FASE 2 ----
	Escribir ""
	Escribir ">> FASE 2: TRADUCCION DE DIRECCIONES LOGICAS"
	Escribir "----------------------------------------------------------"
	n <- 0
	Mientras n <= 5 Hacer
		Presente[n] <- 0
		MarcoDePagina[n] <- -1
		n <- n + 1
	FinMientras
	Presente[1]<-1
	MarcoDePagina[1]<-0
	Presente[2]<-1
	MarcoDePagina[2]<-1
	
	Escribir "  PROCESO DE TRADUCCION:"
	Para k <- 1 Hasta 3 Hacer
		Si k = 1 Entonces 
			p <- 1
			off <- 100 
		Sino 
			Si k = 2 Entonces 
				p <- 2
				off <- 200 
			Sino 
				p <- 3
				off <- 50 
			FinSi 
		FinSi
		
		dir <- TraducirDireccion(Presente, MarcoDePagina, p, off)
		Si dir = -1 Entonces
			Escribir "  > [!] Pagina ", p, " Offset ", off, " -> ERROR: PAGE FAULT"
		Sino
			Escribir "  > [OK] Pagina ", p, " Offset ", off, " -> DIR. FISICA: ", dir
		FinSi
	FinPara
	Escribir "----------------------------------------------------------"
	
	// ---- FASE 3 y 4 ----
	Escribir ""
	Escribir ">> FASE 3: ANALISIS DE ALGORITMOS DE REEMPLAZO"
	Escribir "   Secuencia de Ref: [1, 2, 3, 4, 1, 2, 5, 1, 2, 3, 4, 5]"
	
	fallosFIFO <- SimularFIFO(Referencias)
	fallosOPT  <- SimularOPT(Referencias)
	
	Escribir ""
	Escribir "=========================================================="
	Escribir "                 RESUMEN DE RENDIMIENTO                   "
	Escribir "=========================================================="
	Escribir "  * Algoritmo FIFO  : ", fallosFIFO, " fallos de pagina."
	Escribir "  * Algoritmo OPT   : ", fallosOPT, " fallos de pagina."
	Escribir "  * OPTIMIZACION    : ", fallosFIFO - fallosOPT, " fallos evitados."
	Escribir "=========================================================="
	
FinProceso