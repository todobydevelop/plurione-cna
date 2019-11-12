package sis.neg;

import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.*;
import sis.obj.ObjFechasMancera;


public class HerramientasFecha {
    public static String nombreMes[] = {"Enero", "Febrero", "Marzo", "Abril", "Mayo", "Junio", "Julio", "Agosto", "Septiembre", "Octubre", "Noviembre", "Diciembre"};

	public static Date obtenSiguienteFechaCronograma(Date fecha, String periodicidad, String diaAportacion){
		GregorianCalendar gc = new GregorianCalendar();
                GregorianCalendar gc2 = new GregorianCalendar();
                
		gc.setTime(fecha);
		//int difFechas=calculaDiferenciaDeFechas(fecha,fechaValidaAportacion);
		if(periodicidad.equals("Semanal")){
                    int diaSemana = obtenerDiaSemana(diaAportacion);
                    int diaActual = gc.get(GregorianCalendar.DAY_OF_WEEK);
                    int diferencia = Math.abs(diaActual-diaSemana);
                    
                    if(diferencia != 0){
                        return HerramientasFecha.adicionaDiasAFecha(fecha, diferencia);
                    }else{
                        return HerramientasFecha.adicionaDiasAFecha(fecha, 7);
                    }
                    
                    

			//if(difFechas%7==0) return HerramientasFecha.adicionaDiasAFecha(fecha, 7);
			//else return HerramientasFecha.adicionaDiasAFecha(fecha, 7);
		}
		else if(periodicidad.equals("Catorcenal")) {
			//if (difFechas % 14 == 0) return HerramientasFecha.adicionaDiasAFecha(fecha, 14);
			//else return HerramientasFecha.adicionaDiasAFecha(fecha, 14);
                    int diaSemana = obtenerDiaSemana(diaAportacion);
                    int diaActual = gc.get(GregorianCalendar.DAY_OF_MONTH);
                    
                    int diferencia = 0;
                    
                    if(diaActual < 14){
                        diferencia = Math.abs(14-diaActual);
                    }else if(diaActual == 14){
                        diferencia = 0;
                    }else if(diaActual>14 & diaActual<28){
                        diferencia = Math.abs(28-diaActual);
                    }else if(diaActual==28){
                        diferencia = 0;
                    }else if(diaActual>28){
                        //FALTA VALIDAR ESTE CASO
                    }
                    
                    
                    /*
                    if(peridoCronograma==0){
                    
                        if(diferencia != 0){
                            return HerramientasFecha.adicionaDiasAFecha(fecha, diferencia);
                        }else{
                            return HerramientasFecha.adicionaDiasAFecha(fecha, 14);
                        }
                        
                    }*/
                    return HerramientasFecha.adicionaDiasAFecha(fecha, 14);
		}
		else if(periodicidad.equals("Mensual")){
                    boolean verificaMes = verificaFechaFinDeMes(fecha);
                    if(verificaMes){
                        fecha = HerramientasFecha.adicionaDiasAFecha(fecha, 1);
                    }
                    return obtenUltimoDiaMes(fecha);
		}
                else if(periodicidad.equals("Bimestral")){
                    boolean verificaMes = verificaFechaFinDeMes(fecha);
                    if(verificaMes){
                        fecha = HerramientasFecha.adicionaDiasAFecha(fecha, 40);
                        gc.setTime(fecha);
                        gc2.set(gc.get(GregorianCalendar.YEAR),gc.get(GregorianCalendar.MONTH), gc.getActualMaximum(gc.DAY_OF_MONTH), 0, 0, 0);
                    }else{
                        //Determina cuantos dias faltan para fin de mes
                        gc2.set(gc.get(GregorianCalendar.YEAR),gc.get(GregorianCalendar.MONTH), gc.getActualMaximum(gc.DAY_OF_MONTH), 0, 0, 0);

                        int diferencia = HerramientasFecha.diferenciaDeDiasEfectivos(fecha.getTime(),gc2.getTimeInMillis());
                        fecha = HerramientasFecha.adicionaDiasAFecha(fecha, diferencia+10);
                        gc.setTime(fecha);
                        gc2.set(gc.get(GregorianCalendar.YEAR) , gc.get(GregorianCalendar.MONTH), gc.getActualMaximum(gc.DAY_OF_MONTH), 0, 0, 0);
                    }
                    return gc2.getTime();
		}
		else{//Es Quincenal
                        //Si se solicita en un fin de mes
                        boolean verificaMes = verificaFechaFinDeMes(fecha);
                        return obtenSigQuincena(fecha,verificaMes);
		}
    }

    public static int obtenerDiaSemana(String dia){
        int resultado = 0;
            
        if(dia.equals("Lunes")){
            resultado =  2;
        }else if(dia.equals("Martes")){
            resultado = 3;
        }else if(dia.equals("Miércoles")){
            resultado = 4;
        }else if(dia.equals("Jueves")){
            resultado = 5;
        }else if(dia.equals("Viernes")){
            resultado = 6;
        }
        return resultado;
    }
    
    public static int calculaDiferenciaDiasPrimerPago(java.util.Date fechaSolicitud, String periodicidadAportacion){
        int resultado = 0;
        int diferencia = 0;
        
        GregorianCalendar gc = new GregorianCalendar();
        gc.setTime(fechaSolicitud);
        
         if(periodicidadAportacion.equals("Mensual")){
            boolean verificaMes = verificaFechaFinDeMes(fechaSolicitud);
            
            if(verificaMes){
                resultado = 1;
            }else{
                gc.set(gc.DAY_OF_MONTH , gc.getActualMaximum(gc.DAY_OF_MONTH));
                diferencia = HerramientasFecha.calculaDiferenciaDeFechas(fechaSolicitud,gc.getTime());
                resultado = diferencia;
            }    
        }else if(periodicidadAportacion.equals("Quincenal")){
            
            
            /*
            gc.setTime(fechaInicial);

	int anio = gc.get(gc.YEAR);
	int mes = gc.get(gc.MONTH);
	int dia = gc.get(gc.DAY_OF_MONTH);

	GregorianCalendar gc2 = new GregorianCalendar();
	gc2.setTimeInMillis(0);
                
        if(finDeMes){
            fechaTemp = adicionaDiasAFecha(fechaInicial, 15);
            gc2.setTimeInMillis(fechaTemp.getTime());
        }else{
            if((dia > 0)&&(dia < 15)){ //Pertenece a la primer quincena del mes
		gc2.set(anio, mes, 15, 0, 0, 0);
            }else{ //Pertenece a la segunda quincena
		gc2.set(anio, mes, gc.getActualMaximum(gc.DAY_OF_MONTH) , 0, 0, 0);
            }
        }
            */
            
            boolean verificaMes = verificaFechaFinDeMes(fechaSolicitud);
            
            if(verificaMes){
                resultado = 1;
            }
            
            int diaDelMes = HerramientasFecha.obtenDiaDelMes(fechaSolicitud.getTime());
            //Si es el primer dia del mes
            if(diaDelMes == 1 || diaDelMes == 16){
                resultado = 15;
            }else{
                //Se calcula diferencia de dias de la 1a o 2a quincena
                if(diaDelMes < 16){
                    diferencia = Math.abs(15-diaDelMes) ;
                }else{
                    diferencia = Math.abs(30-diaDelMes) ;
                }
                resultado = diferencia;
            }
  
        }
        return resultado;
    }

	public static Date obtenSiguienteFechaCronogramaInfonavit(Date fecha, String periodicidad, Date fechaValidaAportacion, int fecha1, int fecha2){
		GregorianCalendar gc = new GregorianCalendar();
		gc.setTime(fecha);



                int anio = gc.get(gc.YEAR);
		int mes = gc.get(gc.MONTH);
		int dia = gc.get(gc.DAY_OF_MONTH);

                //if(mes == 11 | mes == 12) anio +=1;

                mes += 2;


		GregorianCalendar gc2 = new GregorianCalendar();
		gc2.setTimeInMillis(new Date().getTime());
                gc2.set(anio, mes, fecha2, 0, 0, 0);

                return gc2.getTime();
    }

	public static int obtenNumeroDeAportacionesRestantes(Date fechaActual, Date fechaFinDeFondo, String periodicidad){

		int difFechas = calculaDiferenciaDeFechas(fechaActual,fechaFinDeFondo);
		int cantidad = 0;
		if(periodicidad.equals("Semanal")){
			cantidad = (int) difFechas/7;
		}
		else if(periodicidad.equals("Catorcenal")) {
			cantidad = (int) difFechas/14;
		}
		else if(periodicidad.equals("Quincenal")) {
			cantidad = (int) difFechas/15;
		}
		else if(periodicidad.equals("Mensual")) {
			cantidad = (int) difFechas/30;
		}
                else if(periodicidad.equals("Bimestral")) {
			cantidad = (int) difFechas/60;
		}
		return cantidad;
	}

    /******************************************/
    /* Obtiene el ultimo dia del mes anterior */
    /******************************************/
    public static Date obtenUltimoDiaMesAnterior(java.util.Date fechaInicial) {
        GregorianCalendar gc = new GregorianCalendar(); // Genera y configura el calendario
        gc.setTime(fechaInicial);
        int mes = gc.get(GregorianCalendar.MONTH);
        int anio = gc.get(GregorianCalendar.YEAR);
        if (mes == 0) {
            mes = 11;
            anio--;
        } else {
            mes--;
        }
        gc.set(GregorianCalendar.MONTH, mes);
        //return obtenUltimoDiaMes(new Date(anio, mes, 1));
        return obtenUltimoDiaMes(gc.getTime());
    }

    /**********************************************************/
    /* Obtiene el periodo anterior al recibido como parametro */
    /**********************************************************/
    public static String obtenPeriodoAnterior(String periodoActual) {
        int i = 0;
        for (i = 0; i < nombreMes.length; i++) {
            if (periodoActual.equals(nombreMes[i])) {
                break;
            }
        }
        if (i == 0) {
            return nombreMes[11];
        } else {
            return nombreMes[i - 1];
        }
    }

    /**************************************************************/
    /* Obtiene la fecha adicionada con cierto numero de dias */
    /**************************************************************/
    public static String obtenNombreMesEspanol(int numeroMes) {
        return nombreMes[numeroMes];
    }

    /*************************************************************/
    /* Obtiene el periodo en texto relacionado con una fecha */
    /*************************************************************/
    public String obtenPeriodo(String fecha) {
        int i1 = fecha.indexOf("/");
        int i2 = fecha.indexOf("/", i1 + 1);
        int dia = Integer.parseInt(fecha.substring(0, i1));
        int mes = Integer.parseInt(fecha.substring(i1 + 1, i2)) - 1;
        int anio = Integer.parseInt(fecha.substring(i2 + 1));
        try {
            GregorianCalendar gc = new GregorianCalendar();
            gc.set(anio, mes, dia);
            return obtenPeriodo(gc.getTime());
        } catch (Exception e) {
            e.printStackTrace();
        }
        return "";
    }

    /*************************************************************/
    /* Obtiene el periodo en texto relacionado con una fecha */
    /*************************************************************/
    public static String obtenPeriodo(Date fecha) {
        GregorianCalendar gc = new GregorianCalendar(); // Genera y configura el calendario
        gc.setTime(fecha);
        return nombreMes[gc.get(GregorianCalendar.MONTH)];
    }

    public static String obtenPeriodo(long fecha) {
        GregorianCalendar gc = new GregorianCalendar(); // Genera y configura el calendario
        gc.setTime(convierteCadenaADate(convierteLongACadenaCorta(fecha)));
        return nombreMes[gc.get(GregorianCalendar.MONTH)];
    }

	/*************************************************************/
	/* Obtiene el periodo quincenal en texto relacionado con una fecha */
	/*************************************************************/
	public static String obtenPeriodoQuincenal(Date fecha) {
		GregorianCalendar gc = new GregorianCalendar(); // Genera y configura el calendario
		gc.setTime(fecha);
		int dia = gc.get(gc.DAY_OF_MONTH);
		String periodo = "";

		if((dia > 0)&&(dia < 16)) //Pertenece a la primer quincena del mes
			periodo = "Primera quincena de "+nombreMes[gc.get(GregorianCalendar.MONTH)];
		else //Pertence a la segunda quincena
			periodo = "Segunda quincena de "+nombreMes[gc.get(GregorianCalendar.MONTH)];

		return periodo;
	}

    public static int obtenMes(long fecha) {
        java.util.Date fechaActual = null;
        fechaActual = new java.util.Date(fecha);
        GregorianCalendar gc = new GregorianCalendar(); // Genera y configura el calendario
        gc.setTime(fechaActual);
        return gc.get(GregorianCalendar.MONTH);
    }

    public static int obtenAnio(long fecha) {
        java.util.Date fechaActual = null;
        fechaActual = new java.util.Date(fecha);
        GregorianCalendar gc = new GregorianCalendar(); // Genera y configura el calendario
        gc.setTime(fechaActual);
        return gc.get(GregorianCalendar.YEAR);
    }

    public static int obtenDiaDelMes(long fecha) {
        java.util.Date fechaActual = null;
        fechaActual = new java.util.Date(fecha);
        GregorianCalendar gc = new GregorianCalendar(); // Genera y configura el calendario
        gc.setTime(fechaActual);
        return gc.get(GregorianCalendar.DAY_OF_MONTH);
    }

    /************************************************/
    /* Obtiene el primer dia del mes en espanol */
    /************************************************/
    public static String obtenPrimerDiaMesEspanol(java.util.Date fechaInicial) {
        GregorianCalendar gc = new GregorianCalendar(); // Genera y configura el calendario
        gc.setTime(fechaInicial);
        int dia = 1;
        int mes = gc.get(GregorianCalendar.MONTH);
        int anio = gc.get(GregorianCalendar.YEAR);
        return "" + dia + " de " + nombreMes[mes] + " del " + anio;
    }

    /***********************************/
    /* Obtiene el primer dia del mes */
    /***********************************/
    public static Date obtenPrimerDiaMes(java.util.Date fechaInicial) {
		GregorianCalendar gc = new GregorianCalendar();
		GregorianCalendar gc2 = new GregorianCalendar();
		gc.setTime(fechaInicial);

		int anio = gc.get(GregorianCalendar.YEAR);
		int mes = gc.get(GregorianCalendar.MONTH);


			gc2.setTimeInMillis(0);
			gc2.set(anio, mes, 1, 0, 0, 0);
		return gc2.getTime();
	}

	/***********************************/
	/* Obtiene el primer dia de la quincena */
	/***********************************/
	public static Date obtenPrimerDiaQuincena(java.util.Date fechaInicial)
	{
		GregorianCalendar gc = new GregorianCalendar();
		gc.setTime(fechaInicial);

		int anio = gc.get(gc.YEAR);
		int mes = gc.get(gc.MONTH);
		int dia = gc.get(gc.DAY_OF_MONTH);

		GregorianCalendar gc2 = new GregorianCalendar();
		gc2.setTimeInMillis(0);

		if((dia > 0)&&(dia < 16)) //Pertenece a la primer quincena del mes
			gc2.set(anio, mes, 1, 0, 0, 0);
		else //Pertenece a la segunda quincena
			gc2.set(anio, mes, 16, 0, 0, 0);
                
                
                if(dia == 0) //Pertenece a la primer quincena del mes
			gc2.set(anio, mes, 1, 0, 0, 0);
		else //Pertenece a la segunda quincena
			gc2.set(anio, mes, 16, 0, 0, 0);
                

		return gc2.getTime();
	}

    public static Date obtenSigQuincena(java.util.Date fechaInicial,boolean finDeMes){
		
        GregorianCalendar gc = new GregorianCalendar();
        java.util.Date fechaTemp = new java.util.Date(fechaInicial.getTime());
                
	gc.setTime(fechaInicial);

	int anio = gc.get(gc.YEAR);
	int mes = gc.get(gc.MONTH);
	int dia = gc.get(gc.DAY_OF_MONTH);

	GregorianCalendar gc2 = new GregorianCalendar();
	gc2.setTimeInMillis(0);
                
        if( verificaFechaFinDeMes(fechaInicial) ){
            fechaTemp = adicionaDiasAFecha(fechaInicial, 15);
            gc2.setTimeInMillis(fechaTemp.getTime());
        }else{
            if((dia > 0)&&(dia < 15)){ //Pertenece a la primer quincena del mes
		gc2.set(anio, mes, 15, 0, 0, 0);
            }else{ //Pertenece a la segunda quincena
		gc2.set(anio, mes, gc.getActualMaximum(gc.DAY_OF_MONTH) , 0, 0, 0);
            }
        }
	return gc2.getTime();
    }
        
    public static Date obtenSigCatorcena(java.util.Date fechaInicial,boolean finDeMes){
		
        GregorianCalendar gc = new GregorianCalendar();
        java.util.Date fechaTemp = new java.util.Date(fechaInicial.getTime());
                
	gc.setTime(fechaInicial);

	int anio = gc.get(gc.YEAR);
	int mes = gc.get(gc.MONTH);
	int dia = gc.get(gc.DAY_OF_MONTH);

	GregorianCalendar gc2 = new GregorianCalendar();
	gc2.setTimeInMillis(0);
                
        if(finDeMes){
            fechaTemp = adicionaDiasAFecha(fechaInicial, 15);
            gc2.setTimeInMillis(fechaTemp.getTime());
        }else{
            if((dia > 0)&&(dia < 15)){ //Pertenece a la primer quincena del mes
		gc2.set(anio, mes, 15, 0, 0, 0);
            }else{ //Pertenece a la segunda quincena
		gc2.set(anio, mes, gc.getActualMaximum(gc.DAY_OF_MONTH) , 0, 0, 0);
            }
        }
	return gc2.getTime();
    }    
    
    public static Date obtenSigMes(java.util.Date fechaInicial,boolean finDeMes){
		
        GregorianCalendar gc = new GregorianCalendar();
        java.util.Date fechaTemp = new java.util.Date(fechaInicial.getTime());
                
	gc.setTime(fechaInicial);

	int anio = gc.get(gc.YEAR);
	int mes = gc.get(gc.MONTH);
	int dia = gc.get(gc.DAY_OF_MONTH);

	GregorianCalendar gc2 = new GregorianCalendar();
	gc2.setTimeInMillis(0);
                
        if(finDeMes){
            fechaTemp = adicionaDiasAFecha(fechaInicial, 15);
            gc2.setTimeInMillis(fechaTemp.getTime());
        }else{
            if((dia > 0)&&(dia < 15)){ //Pertenece a la primer quincena del mes
		gc2.set(anio, mes, 15, 0, 0, 0);
            }else{ //Pertenece a la segunda quincena
		gc2.set(anio, mes, gc.getActualMaximum(gc.DAY_OF_MONTH) , 0, 0, 0);
            }
        }
	return gc2.getTime();
    }
    
    public static boolean verificaFechaFinDeMes(java.util.Date fecha) {
        boolean resultado = false;
        GregorianCalendar gc = new GregorianCalendar();
        gc.setTime(fecha);
        
        if(obtenDiaDelMes(fecha.getTime()) == gc.getActualMaximum(Calendar.DAY_OF_MONTH)){
            resultado = true;
        }

        return resultado;
    }        
                
                
    /***********************************/
    /* Obtiene el dia de Inicio Anio Fiscal */
    /***********************************/
    public static Date obtenDiaInicioAnioFiscal(java.util.Date fechaInicial) {
        GregorianCalendar gc = new GregorianCalendar(); // Genera y configura el calendario
        gc.setTime(fechaInicial);
        int anio = gc.get(gc.YEAR);
        gc.set(gc.YEAR, anio);
        gc.set(gc.MONTH, 0);
        gc.set(gc.DAY_OF_MONTH, 1);
        return gc.getTime();

    }

    /***********************************/
    /* Obtiene el ultimo dia del mes */
    /***********************************/
    public static Date obtenUltimoDiaMes(java.util.Date fechaInicial) {
        GregorianCalendar gc = new GregorianCalendar(); // Genera y configura el calendario
        gc.setTime(fechaInicial);
        gc.set(gc.get(GregorianCalendar.YEAR),gc.get(GregorianCalendar.MONTH),gc.getActualMaximum(GregorianCalendar.DAY_OF_MONTH),23,59,59);
        return gc.getTime();
    }

	/***********************************/
	  /* Obtiene el ultimo dia de la quincena */
	  /***********************************/
	  public static Date obtenUltimoDiaQuincena(java.util.Date fechaInicial) {
		  GregorianCalendar gc = new GregorianCalendar(); // Genera y configura el calendario
		  gc.setTime(fechaInicial);
		  int dia = gc.get(GregorianCalendar.DAY_OF_MONTH);
		  if((dia > 0)&&(dia < 16)) //Pertenece a la primer quincena del mes
			 gc.set(gc.get(GregorianCalendar.YEAR),gc.get(GregorianCalendar.MONTH),15,23,59,59);
		  else //Pertence a la segunda quincena
			 gc.set(gc.get(GregorianCalendar.YEAR),gc.get(GregorianCalendar.MONTH),gc.getActualMaximum(GregorianCalendar.DAY_OF_MONTH),23,59,59);

		  return gc.getTime();
    }

    /***********************************/
    /* Obtiene el dia de Inicio Anio Anterior */
    /***********************************/
    public static Date obtenDiaInicioAnioAnterior(java.util.Date fechaInicial) {
        GregorianCalendar gc = new GregorianCalendar(); // Genera y configura el calendario
        gc.setTime(fechaInicial);
        int anio = gc.get(gc.YEAR);
        anio--;
        gc.set(gc.YEAR, anio);
        gc.set(gc.MONTH, 1);
        gc.set(gc.DAY_OF_MONTH, 1);
        return gc.getTime();

    }

    /***********************************/
    /* Obtiene el dia de Fin Anio Anterior */
    /***********************************/
    public static Date obtenDiaFinAnioAnterior(java.util.Date fechaInicial) {
        GregorianCalendar gc = new GregorianCalendar(); // Genera y configura el calendario
        gc.setTime(fechaInicial);
        int anio = gc.get(gc.YEAR);
        anio--;
        gc.set(gc.YEAR, anio);
        gc.set(gc.MONTH, 12);
        gc.set(gc.DAY_OF_MONTH, 31);
        return gc.getTime();
    }

    /***********************************/
    /* Obtiene el dia de Inicio Mes Anterior */
    /***********************************/
    public static Date obtenDiaInicioMesAnterior(java.util.Date fechaInicial) {
        GregorianCalendar gc = new GregorianCalendar(); // Genera y configura el calendario
        gc.setTime(fechaInicial);
        int mes = gc.get(gc.MONTH);
        mes--;
        gc.set(gc.MONTH, mes);
        gc.set(gc.DAY_OF_MONTH, 1);
        gc.set(gc.HOUR, gc.getActualMinimum(GregorianCalendar.HOUR));
        gc.set(gc.MILLISECOND, gc.getActualMinimum(GregorianCalendar.MILLISECOND));
        return gc.getTime();
    }

    /***********************************/
    /* Obtiene el dia de Fin Mes Anterior */
    /***********************************/
    public static Date obtenDiaFinMesAnterior(java.util.Date fechaInicial) {
         GregorianCalendar gc = new GregorianCalendar(); // G
        gc.setTime(fechaInicial);
        int mes = gc.get(gc.MONTH);
        mes--;
        gc.set(gc.MONTH, mes);
        gc.set(gc.DAY_OF_MONTH, gc.getActualMaximum(GregorianCalendar.DAY_OF_MONTH));
        gc.set(gc.HOUR, gc.getActualMaximum(GregorianCalendar.HOUR));
        gc.set(gc.MILLISECOND, gc.getActualMaximum(GregorianCalendar.MILLISECOND));
        return gc.getTime();

    }

    /***********************************************/
    /* Obtiene el ultimo dia del mes en espanol */
    /***********************************************/
    public static String obtenUltimoDiaMesEspanol(java.util.Date fechaInicial) {
        GregorianCalendar gc = new GregorianCalendar(); // Genera y configura el calendario
        gc.setTime(fechaInicial);
        int dia = gc.getActualMaximum(GregorianCalendar.DAY_OF_MONTH);
        int mes = gc.get(GregorianCalendar.MONTH);
        int anio = gc.get(GregorianCalendar.YEAR);
        return "" + dia + " de " + nombreMes[mes] + " del " + anio;
    }



    public static Date obtenPrimerDiaAnio(Date fecha) {
        GregorianCalendar gc = new GregorianCalendar(); // Genera y configura el calendario
        gc.setTime(fecha);

        gc.set(GregorianCalendar.DAY_OF_MONTH, 1);
        gc.set(GregorianCalendar.MONTH, 0);
        return gc.getTime();
    }

    public static Date obtenUltimoDiaAnio(Date fecha) {
        GregorianCalendar gc = new GregorianCalendar(); // Genera y configura el calendario
        gc.setTime(fecha);
        gc.set(GregorianCalendar.DAY_OF_MONTH, 31);
        gc.set(GregorianCalendar.MONTH, 12);
        return gc.getTime();
    }

    public static long obtenFechaRegistro(long fecha) {

        GregorianCalendar gc = new GregorianCalendar();
        GregorianCalendar gc2 = new GregorianCalendar();
        gc.setTime(new Date(fecha));

        int anio = gc.get(GregorianCalendar.YEAR);
        int mes = gc.get(GregorianCalendar.MONTH);
        int dia = gc.get(GregorianCalendar.DAY_OF_MONTH);
        
        int hora = gc.get(GregorianCalendar.HOUR_OF_DAY);
        int minuto = gc.get(GregorianCalendar.MINUTE);
        
        try {

            gc2.setTimeInMillis(0);
            gc2.set(anio, mes, dia, hora, minuto, 1);
        } catch (Exception e) {
            e.printStackTrace();
        }

        return gc2.getTime().getTime();
    }    
    
    public static long obtenInicioDia(long fecha) {

        GregorianCalendar gc = new GregorianCalendar();
        GregorianCalendar gc2 = new GregorianCalendar();
        gc.setTime(new Date(fecha));

        int anio = gc.get(GregorianCalendar.YEAR);
        int mes = gc.get(GregorianCalendar.MONTH);
        int dia = gc.get(GregorianCalendar.DAY_OF_MONTH);
        try {

            gc2.setTimeInMillis(0);
            gc2.set(anio, mes, dia, 0, 0, 0);
        } catch (Exception e) {
            e.printStackTrace();
        }

        return gc2.getTime().getTime();
    }

    public static long obtenFinDia(long fecha) {

        GregorianCalendar gc = new GregorianCalendar();
        GregorianCalendar gc2 = new GregorianCalendar();
        gc.setTime(new Date(fecha));

        int anio = gc.get(GregorianCalendar.YEAR);
        int mes = gc.get(GregorianCalendar.MONTH);
        int dia = gc.get(GregorianCalendar.DAY_OF_MONTH);
        try {

            gc2.setTimeInMillis(0);
            gc2.set(anio, mes, dia, 23, 59, 59);


        } catch (Exception e) {
            e.printStackTrace();
        }
        return gc2.getTime().getTime()+999l;

    }


    /**************************************************************/
    /* Obtiene la fecha adicionada con cierto numero de dias */
    /**************************************************************/
    public static String convierteFechaEspanolReducida(java.util.Date fechaInicial) {
        GregorianCalendar gc = new GregorianCalendar(); // Genera y configura el calendario
        gc.setTime(fechaInicial);
        int dia = gc.get(GregorianCalendar.DAY_OF_MONTH); // Finalmente le suma los dias del ultimo mes
        int mes = gc.get(GregorianCalendar.MONTH); // Finalmente le suma los dias del ultimo mes
        return "" + dia + " de " + nombreMes[mes];
    }

    /***************************************************************/
    /* Obtiene un arreglo con los enteros que constituyen la fecha */
    /***************************************************************/
    public int[] obtenSeccionesFecha(java.util.Date fechaInicial) {
        int[] arr = new int[3];
        GregorianCalendar gc = new GregorianCalendar(); // Genera y configura el calendario
        gc.setTime(fechaInicial);
        arr[0] = gc.get(GregorianCalendar.DAY_OF_MONTH);
        arr[1] = gc.get(GregorianCalendar.MONTH);
        arr[2] = gc.get(GregorianCalendar.YEAR);
        return arr;
    }

    /********************************************************************************/
    /* Calcula el numero de meses que hay entre dos fechas proporcionadas */
    /********************************************************************************/
    public static int calculaNumeroMeses(Date fechaInicial, Date fechaFinal) {
        GregorianCalendar gcIni = new GregorianCalendar();
        GregorianCalendar gcFin = new GregorianCalendar();
        gcIni.setTime(fechaInicial);
        gcFin.setTime(fechaFinal);
        int anios = gcFin.get(gcIni.YEAR) - gcIni.get(gcIni.YEAR);

        if (anios == 0) {
            return Math.abs(gcFin.get(gcIni.MONTH) - gcIni.get(gcIni.MONTH));
        } else{
            return Math.abs( (gcFin.get(gcIni.MONTH)) + ((12 * anios) -gcIni.get(gcIni.MONTH)));
        }
    }
    
    /********************************************************************************/
    /* Realiza la diferencia de dias redondeado a meses entre dos fechas especificas - Con meses de 30 dias */
    /********************************************************************************/
    
    public static int calculaDiferenciaDeDiasEnMeses(Date fechaInicial, Date fechaFinal) {
        return (int)Math.floor(HerramientasFecha.calculaDiferenciaDeFechas(fechaFinal, fechaInicial) / 30.4);
    }
    
    public static int calculaDiferenciaDeDiasEnMeses30(Date fechaInicial, Date fechaFinal) {
        return (int)Math.floor(HerramientasFecha.calculaDiferenciaDeFechas(fechaFinal, fechaInicial) / 30);
    }

	/********************************************************************************/
	/* Calcula el numero de quincenas que hay entre dos fechas proporcionadas */
	/********************************************************************************/
	public static int calculaNumeroQuincenas(Date fechaInicial, Date fechaFinal)
	{
		int numeroDeQuincenas = 0;

		GregorianCalendar gc = new GregorianCalendar(); // Genera y configura el calendario
		gc.setTime(fechaFinal);

		int dia = gc.get(gc.DAY_OF_MONTH);
		int numeroDeMeses = calculaNumeroMeses(fechaInicial,fechaFinal);
		if( numeroDeMeses == 0) //Estamos en el mismo mes, del mismo anio
			numeroDeQuincenas = 2;
		else
			numeroDeQuincenas = (numeroDeMeses+1)*2;

		if(dia<16)numeroDeQuincenas--;

		return numeroDeQuincenas;
	}


    /**************************************************************/
    /* Obtiene la fecha adicionada con cierto numero de dias */
    /**************************************************************/
    public static String convierteFechaEspanol(java.util.Date fechaInicial) {
        GregorianCalendar gc = new GregorianCalendar(); // Genera y configura el calendario
        gc.setTime(fechaInicial);
        int dia = gc.get(GregorianCalendar.DAY_OF_MONTH); // Finalmente le suma los dias del ultimo mes
        int mes = gc.get(GregorianCalendar.MONTH); // Finalmente le suma los dias del ultimo mes
        int anio = gc.get(GregorianCalendar.YEAR); // Finalmente le suma los dias del ultimo mes
        return "" + dia + " de " + nombreMes[mes] + " del " + anio;
    }
    
    public static String convierteFechaEspanolConHora(java.util.Date fechaInicial) {
        GregorianCalendar gc = new GregorianCalendar(); // Genera y configura el calendario
        gc.setTime(fechaInicial);
        int dia = gc.get(GregorianCalendar.DAY_OF_MONTH); // Finalmente le suma los dias del ultimo mes
        int mes = gc.get(GregorianCalendar.MONTH); // Finalmente le suma los dias del ultimo mes
        int anio = gc.get(GregorianCalendar.YEAR); // Finalmente le suma los dias del ultimo mes
        int hora = gc.get(GregorianCalendar.HOUR_OF_DAY );
        int minuto = gc.get(GregorianCalendar.MINUTE);
        int segundo = gc.get(GregorianCalendar.SECOND);
        return "" + dia + "/" + nombreMes[mes] + "/" + anio + " - " + hora + ":" + minuto + ":" + segundo;
    }

    /**************************************************************/
    /* Obtiene la fecha adicionada con cierto numero de dias */
    /**************************************************************/
    public static java.util.Date adicionaDiasAFecha(java.util.Date fechaInicial, int dias) {
        GregorianCalendar gc = new GregorianCalendar(); // Genera y configura el calendario
        gc.setTime(fechaInicial);
        gc.add(Calendar.DATE, dias); // Le adiciona a la fecha cierto numero de dias
		gc.set(gc.get(GregorianCalendar.YEAR),gc.get(GregorianCalendar.MONTH),gc.get(GregorianCalendar.DAY_OF_MONTH),0,0,0);
        return gc.getTime(); // Regresa la nueva fecha
    }

    public static java.util.Date adicionaAniosAFecha(java.util.Date fechaInicial, int anios) {
    GregorianCalendar gc = new GregorianCalendar(); // Genera y configura el calendario
    gc.setTime(fechaInicial);
    gc.add(Calendar.YEAR, anios); // Le adiciona a la fecha cierto numero de dias
    return gc.getTime(); // Regresa la nueva fecha
}


    /**************************************************************/
    /* Obtiene la fecha adicionada con cierto numero de dias	  */
    /**************************************************************/
    public java.util.Date adicionaDiasAFechaHabil(java.util.Date fechaInicial, int dias) {
        java.util.Date valor = adicionaDiasAFecha(fechaInicial, dias);
        GregorianCalendar gc = new GregorianCalendar(); // Genera y configura el calendario
        gc.setTime(valor);
        if (gc.get(Calendar.DAY_OF_WEEK) == Calendar.SUNDAY) {
            return adicionaDiasAFecha(gc.getTime(), -2);
        } else if (gc.get(Calendar.DAY_OF_WEEK) == Calendar.SATURDAY) {
            return adicionaDiasAFecha(gc.getTime(), -1);
        } else {
            return gc.getTime(); // Regresa la nueva fecha
        }
    }

    /*****************************************************/
    /* Prueba si la fecha Inicial es menor que la final  */
    /*****************************************************/
    public static boolean pruebaMayor(java.util.Date fechaInicial, java.util.Date fechaFinal) {
        GregorianCalendar gc1 = new GregorianCalendar(); // Genera y configura los calendarios
        GregorianCalendar gc2 = new GregorianCalendar();
        gc1.setTime(fechaInicial);
        gc2.setTime(fechaFinal);
        if (gc1.after(gc2)) {
            return true;
        } else {
            return false;
        }
    }

    public static Date obtenPrimerDiaMesSiguiente(java.util.Date fechaInicial) {
        GregorianCalendar gc = new GregorianCalendar(); // Genera y configura el calendario
        gc.setTime(fechaInicial);
        int mes = gc.get(gc.MONTH);
        int anio = gc.get(gc.YEAR);
        if (mes == 11) {
            mes = 0;
            anio++;
        } else {
            mes++;
        }
        gc.set(anio,mes,1);
        return gc.getTime();
    }

	public static Date obtenPrimerDiaQuincenaSiguiente(java.util.Date fechaActual) {
		GregorianCalendar gc = new GregorianCalendar(); // Genera y configura el calendario
		gc.setTime(fechaActual);
		int mes = gc.get(gc.MONTH);
		int anio = gc.get(gc.YEAR);
		int dia = gc.get(gc.DAY_OF_MONTH);

		if((dia > 0)&&(dia < 16)) //Es de la primer quincena
			gc.set(anio,mes,16); //El primer dia de la quincena siguiente es 16 del mismo mes
		else //Es de la segunda quincena
		{
			if (mes == 11) {
				mes = 0;
				anio++;
			} else {
				mes++;
			}
			gc.set(anio, mes, 1); //El primer dia de la quincena siguiente es 1ro del siguiente mes
		}
		return gc.getTime();
    }

    /***********************************************/
    /* Traduce el vector de pagos a fechas habiles */
    /***********************************************/
    public static Vector traduceVectorDiasHabiles(Vector vec) {
        Vector vector = new Vector();
        java.util.Date fecha;
        java.util.Date fechaAux = new Date();
        GregorianCalendar gc;
        fecha = (Date) (vec.elementAt(0));
        gc = new GregorianCalendar();
        gc.setTime(fecha);
        if (gc.get(Calendar.DAY_OF_WEEK) == Calendar.SUNDAY) {
            vector.addElement(adicionaDiasAFecha(gc.getTime(), -2));
        } else if (gc.get(Calendar.DAY_OF_WEEK) == Calendar.SATURDAY) {
            vector.addElement(adicionaDiasAFecha(gc.getTime(), -1));
        } else {
            vector.addElement(fecha);
        }
        int i;
        for (i = 1; i < vec.size() - 2; i += 2) {
            fecha = (Date) (vec.elementAt(i + 1));
            gc = new GregorianCalendar();
            gc.setTime(fecha);
            if (gc.get(Calendar.DAY_OF_WEEK) == Calendar.SUNDAY) {
                fechaAux = adicionaDiasAFecha(gc.getTime(), -2);
            } else if (gc.get(Calendar.DAY_OF_WEEK) == Calendar.SATURDAY) {
                fechaAux = adicionaDiasAFecha(gc.getTime(), -1);
            } else {
                fechaAux = fecha;
            }
            vector.addElement("" + calculaDiferenciaDeFechas( (Date) (vector.elementAt(i - 1)), fechaAux));
            vector.addElement(fechaAux);
        }
        return vector;
    }

    public static String fechaDiaMesAnio(Date fecha) {
        GregorianCalendar gc1 = new GregorianCalendar(); // Genera y configura el calendario
        int dia;
        int mes;
        int anio;
        gc1.setTimeInMillis(fecha.getTime());

        anio = gc1.get(GregorianCalendar.YEAR);
        mes = (gc1.get(GregorianCalendar.MONTH) + 1);
        dia = gc1.get(GregorianCalendar.DAY_OF_MONTH);

        return formato2Digitos(dia) + "/" + formato2Digitos(mes) + "/" + anio;
    }

    public static String fechaMesAnio(long fecha){
        GregorianCalendar gc1 = new GregorianCalendar(); // Genera y configura el calendario
        int dia;
        int mes;
        int anio;
        gc1.setTimeInMillis(fecha);

        anio = gc1.get(GregorianCalendar.YEAR);
        mes = (gc1.get(GregorianCalendar.MONTH) + 1);
        dia = gc1.get(GregorianCalendar.DAY_OF_MONTH);

        return formato2Digitos(mes) + "/" + anio;
    }

    public static long convierteCadenaALong(String cadena) {
        int i1 = cadena.indexOf("/");
        int i2 = cadena.indexOf("/", i1 + 1);

        int dia = Integer.parseInt(cadena.substring(0, i1));
        int mes = Integer.parseInt(cadena.substring(i1 + 1, i2)) - 1;
        int anio = Integer.parseInt(cadena.substring(i2 + 1));

        try {
            GregorianCalendar gc = new GregorianCalendar();
            gc.set(anio, mes, dia, 23, 59, 59);

            return gc.getTime().getTime();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return 0;
    }

	public static String convierteLongACadenaMesDiaAnio(long fecha) {
		try {
			GregorianCalendar gc = new GregorianCalendar();
			//gc.setTime(new Date(fecha - 21600000));
			gc.setTime(new Date(fecha));
			int dia = gc.get(gc.DAY_OF_MONTH);
			int mes = gc.get(gc.MONTH) + 1;
			int ani = gc.get(gc.YEAR);
			return "" + formato2Digitos(mes) + "/" + formato2Digitos(dia) + "/" + ani;

		} catch (Exception e) {
			e.printStackTrace();
		}
		return "";
    }

    public static long convierteCadenaCortaALong(String cadena) {
        int i1 = cadena.indexOf("/");
        int i2 = cadena.indexOf("/", i1 + 1);

        int dia = Integer.parseInt(cadena.substring(0, i1));
        int mes = Integer.parseInt(cadena.substring(i1 + 1, i2)) - 1;
        int anio = Integer.parseInt(cadena.substring(i2 + 1));

        try {
            GregorianCalendar gc = new GregorianCalendar();
            gc.setTimeInMillis(0);
            gc.set(anio, mes, dia, 0, 0, 0);
            return gc.getTime().getTime();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return 0;
    }

    public static long convierteCadenaCortaALongReal(String cadena) {
        int i1 = cadena.indexOf("/");
        int i2 = cadena.indexOf("/", i1 + 1);

        int dia = Integer.parseInt(cadena.substring(0, i1));
        int mes = Integer.parseInt(cadena.substring(i1 + 1, i2)) - 1;
        int anio = Integer.parseInt(cadena.substring(i2 + 1));

        try {
            GregorianCalendar gc = new GregorianCalendar();
            gc.set(anio, mes, dia);
            return gc.getTime().getTime();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return 0;
    }

    public static Date convierteCadenaADate(String cadena) {
        int i1 = cadena.indexOf("/");
        int i2 = cadena.indexOf("/", i1 + 1);
        int dia = Integer.parseInt(cadena.substring(0, i1));
        int mes = Integer.parseInt(cadena.substring(i1 + 1, i2)) - 1;
        int anio = Integer.parseInt(cadena.substring(i2 + 1));
        try {

			Date actual = new Date();
			GregorianCalendar gc2 = new GregorianCalendar();
			gc2.setTimeInMillis(System.currentTimeMillis());
            gc2.set(anio, mes, dia);

            return gc2.getTime();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    public static String convierteLongACadenaMedia(long fecha) {
        try {
            GregorianCalendar gc = new GregorianCalendar();
            //gc.setTime(new Date(fecha - 21600000));
			gc.setTime(new Date(fecha));
            int dia = gc.get(gc.DAY_OF_MONTH);
            int mes = gc.get(gc.MONTH) + 1;
            int ani = gc.get(gc.YEAR);
            int hor = gc.get(gc.HOUR_OF_DAY);
            int min = gc.get(gc.MINUTE);
            int sec = gc.get(gc.SECOND);
            return "" + formato2Digitos(dia) + "/" + formato2Digitos(mes) + "/" + ani + " " + formato2Digitos(hor) + ":" + formato2Digitos(min) + ":" + formato2Digitos(sec);

        } catch (Exception e) {
            e.printStackTrace();
        }
        return "";
    }

	public static String formato2Digitos(int v){
	    if(v<10) return "0"+v;
		else return ""+v;
    }

    public static String convierteLongACadenaCorta(long fecha) {
        try {
            GregorianCalendar gc = new GregorianCalendar();
            gc.setTime(new Date(fecha));
            int dia = gc.get(gc.DAY_OF_MONTH);
            int mes = gc.get(gc.MONTH) + 1;
            int ani = gc.get(gc.YEAR);
            return "" + formato2Digitos(dia) + "/" + formato2Digitos(mes) + "/" + formato2Digitos(ani);

        } catch (Exception e) {
            e.printStackTrace();
        }
        return "";
    }

    public static String fechaCortaDeHoy() {
        try {
            GregorianCalendar gc = new GregorianCalendar();
            int dia = gc.get(gc.DAY_OF_MONTH);
            int mes = gc.get(gc.MONTH) + 1;
            int ani = gc.get(gc.YEAR);
            int hor = gc.get(gc.HOUR_OF_DAY);
            int min = gc.get(gc.MINUTE);
            int sec = gc.get(gc.SECOND);
            return "" + dia + "/" + mes + "/" + ani;

        } catch (Exception e) {
            e.printStackTrace();
        }
        return "";
    }
	public static int diferenciaDeDiasEfectivos(long primera,long segunda) {

		GregorianCalendar gc = new GregorianCalendar();
		GregorianCalendar gc2 = new GregorianCalendar();
		gc.setTime(new Date(primera));
		gc2.setTime(new Date(segunda));

		GregorianCalendar date1=new GregorianCalendar(gc.get(GregorianCalendar.YEAR),gc.get(GregorianCalendar.MONTH),gc.get(GregorianCalendar.DAY_OF_MONTH),0,0,0);
		date1.set(date1.MILLISECOND, 0);
		GregorianCalendar date2=new GregorianCalendar(gc2.get(GregorianCalendar.YEAR),gc2.get(GregorianCalendar.MONTH),gc2.get(GregorianCalendar.DAY_OF_MONTH),0,0,0);
		date2.set(date2.MILLISECOND, 0);
		double dif= Math.abs((double)(date2.getTimeInMillis()) - (double)(date1.getTimeInMillis()))/(1000.0 * 60.0 * 60.0 * 24.0);
		return (int)(Math.round(dif));

	}


	/*****************************************************************************/
	/* Obtiene el numero de dias que pasan entre dos fechas consecutivas */
	/******************************************************************************/
	public static int calculaDiferenciaDeFechas(java.util.Date fechaPrimera, java.util.Date fechaSegunda) {
		return diferenciaDeDiasEfectivos(fechaPrimera.getTime(),fechaSegunda.getTime());
	}


    public static boolean diferenciaAnios(Date primera,Date segunda) {
        boolean diferencia = false;
        try {
            GregorianCalendar gcPrimera = new GregorianCalendar();
            GregorianCalendar gcSegunda = new GregorianCalendar();
            gcPrimera.setTime(primera);
            gcSegunda.setTime(segunda);
            int datoA =  gcPrimera.get(GregorianCalendar.YEAR);
            int datoB =  gcSegunda.get(GregorianCalendar.YEAR);
            if((datoA-datoB)>=1) diferencia = true;

        } catch (Exception e) {
            e.printStackTrace();
        }
        return diferencia;
    }
    
    public static int getNumeroAnios(Date primera,Date segunda) {
        int anios = 0;
        int numeroDias = 0;
        
        try {
            numeroDias   = Math.abs(sis.neg.HerramientasFecha.calculaDiferenciaDeFechas(primera, segunda));
            anios = Math.round(numeroDias/365);
        } catch (Exception e) {
            e.printStackTrace();
        }
        return anios;
    }

    public static long sumaUnAnio(long fecha) {
         GregorianCalendar gc = new GregorianCalendar();
        try {

            gc.setTime(new Date(fecha));
            gc.set(gc.get(GregorianCalendar.YEAR)+1,gc.get(GregorianCalendar.MONTH),gc.get(GregorianCalendar.DAY_OF_MONTH));
        } catch (Exception e) {
            e.printStackTrace();
        }
        return gc.getTime().getTime();
    }

	/********************************************/
	/* Verifica si una fecha dada es fin de mes */
	/********************************************/
	public static boolean esFinDeMes(java.util.Date fechaInicial) {
		GregorianCalendar gc = new GregorianCalendar(); // Genera y configura el calendario
		gc.setTime(fechaInicial);
		if(gc.get(GregorianCalendar.DAY_OF_MONTH) == gc.getActualMaximum(GregorianCalendar.DAY_OF_MONTH))
			return true;
		return false;
	}

	/***********************************/
	/*Verifica si dos fechas son iguales
	 *ignorando las horas.min.seg */
		/***********************************/
	public static boolean compararSinHora(java.util.Date f1, java.util.Date f2) {
		GregorianCalendar gc1 = new GregorianCalendar(); // Genera y configura el calendario
		gc1.setTime(f1);
		GregorianCalendar gc2 = new GregorianCalendar(); // Genera y configura el calendario
		gc2.setTime(f2);
		if(gc1.get(GregorianCalendar.YEAR) == gc2.get(GregorianCalendar.YEAR))
			if(gc1.get(GregorianCalendar.MONTH) == gc2.get(GregorianCalendar.MONTH))
				if(gc1.get(GregorianCalendar.DAY_OF_MONTH) == gc2.get(GregorianCalendar.DAY_OF_MONTH))
					return true;
		return false;
	}

    public static String fechaAnioMesDia(Date fecha){
    GregorianCalendar gc1 = new GregorianCalendar(); // Genera y configura el calendario
        String dia;
        String mes;
        String anio;
        gc1.setTimeInMillis(fecha.getTime());

        anio = "" + gc1.get(GregorianCalendar.YEAR);
        mes = "" + (gc1.get(GregorianCalendar.MONTH) + 1);
        dia = "" + gc1.get(GregorianCalendar.DAY_OF_MONTH);

        if (mes.length() < 2) {mes = "0" + mes;
        }
        if (dia.length() < 2) {dia = "0" + dia;
        }
         return anio + "/" + mes + "/" + dia;
    }

public static long adicionaDiasHabilesAFinMes(long fechaLong, int dias) {
        String fecha1 = convierteLongACadenaCorta(fechaLong);
        //En la siguiente linea de código se obtiene 2 veces el primer dia del siguiente més para saltar hasta el mes actual + 2
        String fecha2 = fechaDiaMesAnio(obtenPrimerDiaMesSiguiente(convierteCadenaADate(fechaDiaMesAnio(obtenPrimerDiaMesSiguiente(convierteCadenaADate(fecha1))))));
        long diaMes = convierteCadenaCortaALong(fecha2);
        GregorianCalendar gc1 = new GregorianCalendar(); // Genera y configura el calendario
        gc1.setTimeInMillis(diaMes);
        int diaOFWeek = gc1.get(gc1.DAY_OF_WEEK);
        gc1.setTime(convierteCadenaADate(fecha2));

        int i=0;
        while (i<dias) { //Mientras sea menor al número de dias dado
            if (diaOFWeek == 1 || diaOFWeek == 7){ //En caso de ser Sabado o Domingo
                gc1.add(Calendar.DATE, 1); // Le adiciona a la fecha cierto numero de dias sin contarlo
                i--;
            } else {
                gc1.add(Calendar.DATE, 1); // Le adiciona a la fecha cierto numero de dias
            }
            gc1.set(gc1.get(GregorianCalendar.YEAR),gc1.get(GregorianCalendar.MONTH),gc1.get(GregorianCalendar.DAY_OF_MONTH),0,0,0);
            gc1.getTimeInMillis();
            diaOFWeek = gc1.get(gc1.DAY_OF_WEEK);
            i++;
        }

        gc1.add(Calendar.DATE, -1); //Debido a que siempre se suma un día al final dentro del while, se resta ese día de sobra
        gc1.set(gc1.get(GregorianCalendar.YEAR),gc1.get(GregorianCalendar.MONTH),gc1.get(GregorianCalendar.DAY_OF_MONTH),0,0,0);
        java.util.Date date = gc1.getTime(); // Regresa la nueva fecha
        String fecha3 = fechaDiaMesAnio(date);

        return convierteCadenaALong(fecha3);
    }

    public static boolean verificaFecha(String fechax) {
        try{
            SimpleDateFormat formatoFecha = new SimpleDateFormat("dd/MM/yyyy", Locale.getDefault());
            formatoFecha.setLenient(false);
            formatoFecha.parse(fechax);
        }catch(ParseException e){
            return false;
        }
        return true;
    }
    
    //En el vector se almacenarán dos arreglos, uno para los días de inicio de cada mes, y el otro para los días finales de cada mes
    public static Vector getInicioFinDeCadaMesDelAnio(int anio) {
        Vector dias = new Vector();
        long[] diasInicio = new long[12];
        long[] diasFin = new long[12];
        String fecha = "";
        
        for(int i=1; i<=12; i++) {
            fecha = "15/"+i+"/"+anio;
            Date date = convierteCadenaADate(fecha);
            diasInicio[i-1] = obtenPrimerDiaMes(date).getTime();
            diasFin[i-1] = obtenUltimoDiaMes(date).getTime();
        }
        
        dias.addElement(diasInicio);
        dias.addElement(diasFin);
        
        return dias;
    }
    
    public static ArrayList getQuincenas(Date fecha1, Date fecha2) {
        ArrayList quincenas = new ArrayList();
        long fechaInicio = obtenInicioDia(fecha1.getTime());
        long fechaFin = obtenInicioDia(fecha2.getTime());
        
        while(fechaInicio < fechaFin) {
            boolean finMes = verificaFechaFinDeMes(fecha1);
            fecha1 = obtenSigQuincena(fecha1, finMes);
            fechaInicio = obtenInicioDia(fecha1.getTime());
            if(fechaInicio <= fechaFin) {
                quincenas.add(fecha1);
            }
        }
        
        return quincenas;
    }
    
    public static int getQuincenasEY(Date fecha1, Date fecha2, ObjFechasMancera objFechasMancera) {
        long fechaInicio = obtenFinDia(fecha1.getTime()); 
        long fecha = 0;
        long fechaAnterior = 0;
        
        int cont=0;
        
        long[] fechasManceraActual = objFechasMancera.getFechasManceraActual();
        for(int i = cont; i<fechasManceraActual.length; i++){
            fecha = fechasManceraActual[i];
            
            if((fechaInicio<=fecha) & (fechaInicio>=fechaAnterior)){
                break;
            }
            
            fechaAnterior = fecha;
            
            cont ++;
        }
                
        //ACTUALIZAR CALENDARIO EY
        //Se especifica la fecha del primer dia del año y el fin del mes de enero
        if((fechaInicio > sis.neg.HerramientasFecha.obtenInicioDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong("01/01/2018"))) & (fechaInicio < sis.neg.HerramientasFecha.obtenInicioDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong("31/01/2018")))){
            return 21;
        }else{
            return (fechasManceraActual.length - cont);
        }
        

    }
    
    public static int getQuincenasEYAportaciones(Date fecha1, Date fecha2, ObjFechasMancera objFechasMancera) {
        long fechaInicio = obtenFinDia(fecha1.getTime()); 
        long fecha = 0;
        long fechaAnterior = 0;
        
        int cont=0;
        int ajuste=0;
        int resultado = 0;
        
        long[] fechasManceraActualAportaciones = objFechasMancera.getFechasManceraActualAportaciones();
        for(int i = cont; i<fechasManceraActualAportaciones.length; i++){
            fecha = fechasManceraActualAportaciones[i];
            
            if((fechaInicio<=fecha) & (fechaInicio>=fechaAnterior)){
                break;
            }
            
            fechaAnterior = fecha;
            
            cont ++;
        }
        
        ajuste = cont + 1 ;
        
        try{
            resultado = fechasManceraActualAportaciones.length-ajuste;
        }catch(Exception e){
            resultado = 0;
        }
                
        return resultado;

    }
    
    /**
     * Obtiene la fecha de hace n años
     */

    public static long obtenFechaHaceNAnios(long fecha, int nAnios) {

        GregorianCalendar gc = new GregorianCalendar();
        GregorianCalendar gc2 = new GregorianCalendar();
        gc.setTime(new Date(fecha));

        int anio = gc.get(GregorianCalendar.YEAR)-nAnios;
        int mes = gc.get(GregorianCalendar.MONTH);
        int dia = gc.get(GregorianCalendar.DAY_OF_MONTH);
        try {

            gc2.setTimeInMillis(0);
            gc2.set(anio, mes, dia, 0, 0, 0);
        } catch (Exception e) {
            e.printStackTrace();
        }

        return gc2.getTime().getTime();
    }

    /**
    * Obtener el ultimo día a la última hora del año anterio
    */
    public static long obtenFinAnioAnterior(long fecha) {
        GregorianCalendar gc = new GregorianCalendar();
        GregorianCalendar gc2 = new GregorianCalendar();
        gc.setTime(new Date(fecha));

        int anio = gc.get(GregorianCalendar.YEAR);
        try {
            gc2.setTimeInMillis(0);
            gc2.set(anio-1, 11, 31, 23, 59, 59);
        } catch (Exception e) {
            e.printStackTrace();
        }
        return gc2.getTime().getTime();
    }
    
    /**
     * Obtener el año actual
     */
    public static String obtenerAnioActual(String cadena) {
        int i1 = cadena.indexOf("/");
        int i2 = cadena.indexOf("/", i1 + 1);

        String anio = cadena.substring(i2 + 1);

        return anio;
    }

    /**
    * Obtener el ultimo día a la última hora del año anterio
    */
    public static int obtenerAnioActual(long fecha) {
        GregorianCalendar gc = new GregorianCalendar();
        GregorianCalendar gc2 = new GregorianCalendar();
        gc.setTime(new Date(fecha));

        int anio = gc.get(GregorianCalendar.YEAR);
        return anio;
    }

    public static void main(String args[]) {
//        String cadena = "31/12/2017";
//        long result = HerramientasFecha.convierteCadenaCortaALong(cadena);
//        System.out.println("result="+result);
//        
//        long fechaFinDia = sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong("31/12/2017"));
//        System.out.println("fechaFinDia="+fechaFinDia);
//        
//        long fechaFinDia2 = sis.neg.HerramientasFecha.obtenFinAnioAnterior(sis.neg.HerramientasFecha.convierteCadenaCortaALong("09/10/2018"));
//        System.out.println("fechaFinDia2="+fechaFinDia2);
//        
//        String anioActual = sis.neg.HerramientasFecha.obtenerAnioActual("09/10/2018");
//        System.out.println("anioActual="+anioActual);
        
        long fechaUltimoMovimiento=1573538399093l;
        System.out.println("fecha1 = "+fechaUltimoMovimiento);
        System.out.println("fecha2 = "+HerramientasFecha.obtenFinDia(fechaUltimoMovimiento));
    }
}


