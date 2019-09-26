package sis.neg;

import sis.dat.*;
import java.util.*;
import sis.obj.*;
import java.sql.*;
import javax.naming.NamingException;
import java.text.*;
import java.rmi.RemoteException;
import sis.neg.*;

public class NegPrestamosConLog {
    
    public NegPrestamosConLog() {
    }

    public class VerificaPosibilidadPrestamo {

        public VerificaPosibilidadPrestamo() {
	}
		
        public String verifica(ObjParticipante objParticipante,Hashtable parametros, String plan,long fecha, boolean validaIDDescripcion, int idDescripcion) throws NumberFormatException,SQLException, RemoteException, NamingException{
			
            String prestamo = "";
            int prestamosConcedidosOEnEspera = 0, prestamosVigentes = 0;

            try{
                        
                sis.ejb.EjbPrestamosRemote epr = new sis.ejb.AccesoEJB().inicializaEjbPrestamos();
                sis.ejb.EjbParticipantesRemote eparticipantesr = new sis.ejb.AccesoEJB().inicializaEjbParticipantes();
                
                if(((String)parametros.get("40")).equals("10")){
                    objParticipante.setFechaIngreso(sis.neg.HerramientasFecha.convierteCadenaCortaALong((String)eparticipantesr.buscaInformacionDeParticipante(objParticipante.getClave(), objParticipante.getIdGrupo(), plan, 47)) );
                }

		//Verifica si la empresa admite prestamos
		if(((String) parametros.get("10")).equals("Si")){
                   
                    //Verifica la antiguedad del participante en el fondo (en meses)
                      if(((String) parametros.get("40")).equals("11")){ // si es simulador de prestamos se calcula diferente
                      
                          
                      }else{ // si no se calcula con las fechas que ya estaban en el sistema
                          
                           if(HerramientasFecha.diferenciaDeDiasEfectivos(Long.parseLong((String) parametros.get("3")), objParticipante.getFechaIngreso()) >= ((Integer.parseInt((String) parametros.get("36"))) * 30)){
                        //Verifica que la empresa ya este apta para dar prestamos
			//Inicio de la empresa hasta la fecha actual (VS) tiempo que debe de tener
			//System.out.println("TIENE: " + HerramientasFecha.diferenciaDeDiasEfectivos((new java.util.Date(Long.parseLong((String) parametros.get("3")))).getTime(),(new java.util.Date()).getTime()));
                                    if(HerramientasFecha.diferenciaDeDiasEfectivos((new java.util.Date(Long.parseLong((String) parametros.get("3")))).getTime(),(new java.util.Date()).getTime()) >= ((Integer.parseInt((String) parametros.get("37"))) * 30)){
                                        //Verifica fecha limite para prestar

                                    }else{
                                        prestamo += "Se tiene definido que transcurran " + (String) parametros.get("37") + " meses para acumular capital. A&uacute;n no transcurre el periodo de tiempo.";
                                        org.apache.log4j.Logger.getLogger(NegPrestamosConLog.class).info("Participante: " + objParticipante.getNombre() + " -idParticipante: " + objParticipante.getIdParticipante() + " -idCuenta:" + objParticipante.getIdCuenta() + " - idGrupo: " + objParticipante.getIdGrupo() + " ::: Se tiene definido que transcurran " + (String) parametros.get("37") + " meses para acumular capital. Aun no transcurre el periodo de tiempo. -> Necesaria (días) : " + ((Integer.parseInt((String) parametros.get("37"))) * 30)  + ", Fecha actual : " + sis.neg.HerramientasFecha.fechaDiaMesAnio(new java.util.Date()) + ", Fecha inicio fondo : " + sis.neg.HerramientasFecha.fechaDiaMesAnio(new java.util.Date(Long.parseLong((String) parametros.get("3")))) + ", Diferencia dias : " + HerramientasFecha.diferenciaDeDiasEfectivos(Long.parseLong((String) parametros.get("3")), new java.util.Date().getTime() ));
                                    }
                           
                           }else{
                             prestamo += "El participante no tiene la antig&uuml;edad necesaria para solicitar pr&eacute;stamos.";
                             org.apache.log4j.Logger.getLogger(NegPrestamosConLog.class).info("Participante: " + objParticipante.getNombre() + " -idParticipante: " + objParticipante.getIdParticipante() + " -idCuenta:" + objParticipante.getIdCuenta() + " - idGrupo: " + objParticipante.getIdGrupo() + " ::: El participante no tiene la antiguedad necesaria para solicitar prestamos. -> Necesaria (días) : " + ((Integer.parseInt((String) parametros.get("36"))) * 30)  + ", Fecha ingreso : " + sis.neg.HerramientasFecha.fechaDiaMesAnio(new java.util.Date(objParticipante.getFechaIngreso())) + ", Fecha inicio fondo : " + sis.neg.HerramientasFecha.fechaDiaMesAnio(new java.util.Date(Long.parseLong((String) parametros.get("3")))) + ", Diferencia dias : " + HerramientasFecha.diferenciaDeDiasEfectivos(Long.parseLong((String) parametros.get("3")), objParticipante.getFechaIngreso()));
                                }
                           
                      
                      
                      }
                  //  if(HerramientasFecha.diferenciaDeDiasEfectivos(Long.parseLong((String) parametros.get("3")), objParticipante.getFechaIngreso()) >= ((Integer.parseInt((String) parametros.get("36"))) * 30)){
                        //Verifica que la empresa ya este apta para dar prestamos
			//Inicio de la empresa hasta la fecha actual (VS) tiempo que debe de tener
			//System.out.println("TIENE: " + HerramientasFecha.diferenciaDeDiasEfectivos((new java.util.Date(Long.parseLong((String) parametros.get("3")))).getTime(),(new java.util.Date()).getTime()));
			//if(HerramientasFecha.diferenciaDeDiasEfectivos((new java.util.Date(Long.parseLong((String) parametros.get("3")))).getTime(),(new java.util.Date()).getTime()) >= ((Integer.parseInt((String) parametros.get("37"))) * 30)){
                            //Verifica fecha limite para prestar
                            if(fecha <= HerramientasFecha.obtenFinDia(Long.parseLong((String) parametros.get("38")))){
                                //Verifica numero de prestamos del participante
                                
                                //ERA prestamosConcedidosOEnEspera = epr.obtieneNumeroPrestamosCondedidosOEnEspera(objParticipante,plan);
                                if( ((String)parametros.get("245")).equals("No") ){ //No cuenta las solicitudes  de prestamos
                                    if(validaIDDescripcion){
                                        prestamosConcedidosOEnEspera = epr.obtieneNumeroPrestamosCondedidosOEnEspera(objParticipante, plan,idDescripcion);
                                    }else{
                                        prestamosConcedidosOEnEspera = epr.obtieneNumeroPrestamosCondedidosOEnEspera(objParticipante, plan);
                                    }
                                }else{            //Si cuenta las solicitudes  de prestamos                          //equals("Si") SI
                                    if(validaIDDescripcion){ //SIEMPRE ENTRA EN TRUE OSEA ESTA CONDICION                                            44) Ordinario   45)garantia
                                        prestamosConcedidosOEnEspera = epr.obtieneNumeroPrestamosCondedidosOEnEsperaAmbosCasos(objParticipante,plan,idDescripcion); 
                                    }else{
                                        prestamosConcedidosOEnEspera = epr.obtieneNumeroPrestamosCondedidosOEnEsperaAmbosCasos(objParticipante, plan); //este no se ocupa en menuPrestamosOrdinarios.jsp
                                    }
                                }
                                if(((String) parametros.get("40")).equals("11")){// validacion de cantidades MAXIMAS cuando SI es simulador
                                
                                    int max=0;
                                    if(idDescripcion==44){  //maximo prestamos tipo ordinarios
                                        max= Integer.parseInt((String) parametros.get("257"));
                                        
                                    }else if(idDescripcion==45){ //maximo prestamos garantia
                                        
                                        max= Integer.parseInt((String) parametros.get("256"));
                                    }
                                    
                                                            //numero maximo deprestamos
                                    if(prestamosConcedidosOEnEspera  < max){

                                   /*     prestamosVigentes = epr.obtieneNumeroPrestamosTipo(objParticipante, 2, plan);
                                        //Verifica numero de prestamos vigentes
                                        if(prestamosVigentes < Integer.parseInt((String) parametros.get("39"))){
                                        }else{
                                            prestamo += "Se ha alcanzado el n&uacute;mero de pr&eacute;stamos vigentes.";
                                            org.apache.log4j.Logger.getLogger(NegPrestamosConLog.class).info("Participante: " + objParticipante.getNombre() + " -idParticipante: " + objParticipante.getIdParticipante() + " -idCuenta:" + objParticipante.getIdCuenta() + " - idGrupo: " + objParticipante.getIdGrupo() + " ::: Se ha alcanzado el numero de prestamos vigentes. -> Máximo: " + Integer.parseInt((String) parametros.get("39")) + ", Se tienen: " + prestamosVigentes);
                                        }*/
                                    }else{   // prestamosConcedidosOEnEspera  >= Integer.parseInt((String) parametros.get("42")
                                        prestamo += "Ya se ha solicitado el m&aacute;ximo n&uacute;mero de pr&eacute;stamos.";
                                        org.apache.log4j.Logger.getLogger(NegPrestamosConLog.class).info("Participante: " + objParticipante.getNombre() + " -idParticipante: " + objParticipante.getIdParticipante() + " -idCuenta:" + objParticipante.getIdCuenta() + " - idGrupo: " + objParticipante.getIdGrupo() + " ::: Ya se ha solicitado el maximo numero de prestamos. -> Máximo: " + Integer.parseInt((String) parametros.get("42")) + ", Se tienen: " + prestamosConcedidosOEnEspera);
                                    }
                                    
                                
                                }else{// validacion de cantidades MAXIMAS cuando NO es simulador
                               
                                                                                                //numero maximo deprestamos
                                    if(prestamosConcedidosOEnEspera  < Integer.parseInt((String) parametros.get("42"))){

                                        prestamosVigentes = epr.obtieneNumeroPrestamosTipo(objParticipante, 2, plan);
                                        //Verifica numero de prestamos vigentes
                                        if(prestamosVigentes < Integer.parseInt((String) parametros.get("39"))){
                                        }else{
                                            prestamo += "Se ha alcanzado el n&uacute;mero de pr&eacute;stamos vigentes.";
                                            org.apache.log4j.Logger.getLogger(NegPrestamosConLog.class).info("Participante: " + objParticipante.getNombre() + " -idParticipante: " + objParticipante.getIdParticipante() + " -idCuenta:" + objParticipante.getIdCuenta() + " - idGrupo: " + objParticipante.getIdGrupo() + " ::: Se ha alcanzado el numero de prestamos vigentes. -> Máximo: " + Integer.parseInt((String) parametros.get("39")) + ", Se tienen: " + prestamosVigentes);
                                        }
                                    }else{   // prestamosConcedidosOEnEspera  >= Integer.parseInt((String) parametros.get("42")
                                        prestamo += "Ya se ha solicitado el m&aacute;ximo n&uacute;mero de pr&eacute;stamos.";
                                        org.apache.log4j.Logger.getLogger(NegPrestamosConLog.class).info("Participante: " + objParticipante.getNombre() + " -idParticipante: " + objParticipante.getIdParticipante() + " -idCuenta:" + objParticipante.getIdCuenta() + " - idGrupo: " + objParticipante.getIdGrupo() + " ::: Ya se ha solicitado el maximo numero de prestamos. -> Máximo: " + Integer.parseInt((String) parametros.get("42")) + ", Se tienen: " + prestamosConcedidosOEnEspera);
                                    }
                                
                                }
                            }else{
                                prestamo += "Ya ha pasado la fecha limite para pr&eacute;stamos.";
                                org.apache.log4j.Logger.getLogger(NegPrestamosConLog.class).info("Participante: " + objParticipante.getNombre() + " -idParticipante: " + objParticipante.getIdParticipante() + " -idCuenta:" + objParticipante.getIdCuenta() + " - idGrupo: " + objParticipante.getIdGrupo() + " ::: Ya ha pasado la fecha limite para prestamos. -> " + sis.neg.HerramientasFecha.fechaDiaMesAnio(new java.util.Date(Long.parseLong((String) parametros.get("38")))));
                            }
			/*}else{
                            prestamo += "Se tiene definido que transcurran " + (String) parametros.get("37") + " meses para acumular capital. A&uacute;n no transcurre el periodo de tiempo.";
                            org.apache.log4j.Logger.getLogger(NegPrestamosConLog.class).info("Participante: " + objParticipante.getNombre() + " -idParticipante: " + objParticipante.getIdParticipante() + " -idCuenta:" + objParticipante.getIdCuenta() + " - idGrupo: " + objParticipante.getIdGrupo() + " ::: Se tiene definido que transcurran " + (String) parametros.get("37") + " meses para acumular capital. Aun no transcurre el periodo de tiempo. -> Necesaria (días) : " + ((Integer.parseInt((String) parametros.get("37"))) * 30)  + ", Fecha actual : " + sis.neg.HerramientasFecha.fechaDiaMesAnio(new java.util.Date()) + ", Fecha inicio fondo : " + sis.neg.HerramientasFecha.fechaDiaMesAnio(new java.util.Date(Long.parseLong((String) parametros.get("3")))) + ", Diferencia dias : " + HerramientasFecha.diferenciaDeDiasEfectivos(Long.parseLong((String) parametros.get("3")), new java.util.Date().getTime() ));
			}
                    }else{
                        prestamo += "El participante no tiene la antig&uuml;edad necesaria para solicitar pr&eacute;stamos.";
                        org.apache.log4j.Logger.getLogger(NegPrestamosConLog.class).info("Participante: " + objParticipante.getNombre() + " -idParticipante: " + objParticipante.getIdParticipante() + " -idCuenta:" + objParticipante.getIdCuenta() + " - idGrupo: " + objParticipante.getIdGrupo() + " ::: El participante no tiene la antiguedad necesaria para solicitar prestamos. -> Necesaria (días) : " + ((Integer.parseInt((String) parametros.get("36"))) * 30)  + ", Fecha ingreso : " + sis.neg.HerramientasFecha.fechaDiaMesAnio(new java.util.Date(objParticipante.getFechaIngreso())) + ", Fecha inicio fondo : " + sis.neg.HerramientasFecha.fechaDiaMesAnio(new java.util.Date(Long.parseLong((String) parametros.get("3")))) + ", Diferencia dias : " + HerramientasFecha.diferenciaDeDiasEfectivos(Long.parseLong((String) parametros.get("3")), objParticipante.getFechaIngreso()));
                    }*/
		}else{
                    prestamo += "La empresa no admite pr&eacute;stamos.";
                    org.apache.log4j.Logger.getLogger(NegPrestamosConLog.class).info("Participante: " + objParticipante.getNombre() + " -idParticipante: " + objParticipante.getIdParticipante() + " -idCuenta:" + objParticipante.getIdCuenta() + " - idGrupo: " + objParticipante.getIdGrupo() + " ::: La empresa no admite prestamos.");
		}
            }catch(Exception e){
                e.printStackTrace();
            }
            return prestamo;
	}
        
    public String verificaPerfAnalista(ObjParticipante objParticipante,Hashtable parametros, String plan,long fecha,sis.ejb.EjbPrestamosRemote epr) throws NumberFormatException,SQLException, RemoteException, NamingException{
			
            String prestamo = "";

            try{
		//Verifica si la empresa admite prestamos
		if(((String) parametros.get("10")).equals("Si")){
                    //Verifica la antiguedad del participante en el fondo (en meses)
                    if(HerramientasFecha.diferenciaDeDiasEfectivos(Long.parseLong((String) parametros.get("3")), objParticipante.getFechaIngreso()) >= ((Integer.parseInt((String) parametros.get("36"))) * 30)){
                        //Verifica que la empresa ya este apta para dar prestamos
			//Inicio de la empresa hasta la fecha actual (VS) tiempo que debe de tener
			//System.out.println("TIENE: " + HerramientasFecha.diferenciaDeDiasEfectivos((new java.util.Date(Long.parseLong((String) parametros.get("3")))).getTime(),(new java.util.Date()).getTime()));
			if(HerramientasFecha.diferenciaDeDiasEfectivos((new java.util.Date(Long.parseLong((String) parametros.get("3")))).getTime(),(new java.util.Date()).getTime()) >= ((Integer.parseInt((String) parametros.get("37"))) * 30)){
                            //Verifica fecha limite para prestar
                            if(fecha <= HerramientasFecha.obtenFinDia(Long.parseLong((String) parametros.get("38")))){
                                //Verifica numero de prestamos del participante
                                if(epr.obtieneNumeroPrestamosCondedidosOEnEspera(objParticipante,plan)  < Integer.parseInt((String) parametros.get("42"))){
                                    //Verifica numero de prestamos vigentes
                                    if(epr.obtieneNumeroPrestamosTipo(objParticipante, 2, plan) < Integer.parseInt((String) parametros.get("39"))){
                                    }else{
                                        prestamo += "Se ha alcanzado el n&uacute;mero de pr&eacute;stamos vigentes.";
                                    }
				}else{
                                    prestamo += "Ya se ha solicitado el m&aacute;ximo n&uacute;mero de pr&eacute;stamos.";
				}
                            }else{
                                prestamo += "Ya ha pasado la fecha limite para pr&eacute;stamos.";
                            }
			}else{
                            prestamo += "Se tiene parametrizado que se requiere que transcurran " + (String) parametros.get("37") + " meses para acumular capital. A&uacute;n no transcurre el periodo de tiempotal  por lo que la fecha actua no cumple con tal par&aacute;metro.";
			}
                    }else{
                        prestamo += "El participante no tiene la antig&uuml;edad necesaria para solicitar pr&eacute;stamos.";
                    }
		}else{
                    prestamo += "La empresa no admite pr&eacute;stamos.";
		}
            }catch(Exception e){
                e.printStackTrace();
            }
            return prestamo;
	}        

    public double maximoAPrestar(int idGrupo, double saldoDisponible, ObjParticipante objParticipante, java.util.Date fechaActual) throws SQLException, NamingException, RemoteException {

        double maximoPermitido = 0;
        Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(idGrupo);

	//Maximo a prestar
	if(((String) parametros.get("41")).equals("Si")){
            if(((String)parametros.get("40")).equals("0") || ((String)parametros.get("40")).equals("1") || ((String)parametros.get("40")).equals("2")){
            if(!((String) parametros.get("43")).equals("0")) { //Se aplica entonces Porcentaje del monto ahorrado
                double porcentaje = Double.parseDouble((String) parametros.get("43"));
                maximoPermitido = (saldoDisponible * porcentaje) / 100;
                
                    org.apache.log4j.Logger.getLogger(NegPrestamosConLog.class).info("Participante: " + objParticipante.getNombre() + " -idParticipante: " + objParticipante.getIdParticipante() + " -idCuenta:" + objParticipante.getIdCuenta() + " - idGrupo: " + objParticipante.getIdGrupo() + " ::: Maximo a prestar (saldoDisponible * porcentaje)  -> Porcentaje :" + porcentaje + ", Saldo disponible: " + saldoDisponible + ", Max a prestar: " + maximoPermitido);
                
            }else if (!((String) parametros.get("44")).equals("0")) { //Meses de sueldo
            } else if (!((String) parametros.get("45")).equals("0")) { //Porcentaje del monto que se ahorrara en el anio
            }
            }else if(((String)parametros.get("40")).equals("3")){
                maximoPermitido = saldoDisponible;
                //System.out.println("2.");
            }else if(((String)parametros.get("40")).equals("4")){
                maximoPermitido = saldoDisponible;
               //System.out.println("3.");
            }else if(((String)parametros.get("40")).equals("5")){
                ObjGrupo objGrupo = new sis.ejb.AccesoEJB().inicializaEjbGrupos().buscaGrupo(idGrupo);
                if(HerramientasStrings.contains(objGrupo.getNombre().toLowerCase(),"lee")){
                    double montoADeducir = (objParticipante.getSalarioBruto() * 0.3) / (objParticipante.getSalarioBruto() - objParticipante.getSalarioNeto());
                    ObjSaldosMovimientosFA osmfa = new ObjSaldosMovimientosFA();
                    osmfa = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenSaldosParticipanteFA(objParticipante.getIdParticipante(),idGrupo);
                    double maximoPrestamoSinValidar = osmfa.getSaldo() + objParticipante.getSalarioNeto();
                    int cantidadAportacionesRestantes = HerramientasFecha.obtenNumeroDeAportacionesRestantes(fechaActual,new java.util.Date(Long.parseLong((String)parametros.get("2"))),(String)parametros.get("5"));
                    double prestamoEstimado = montoADeducir * cantidadAportacionesRestantes;
                    maximoPermitido = Math.min(prestamoEstimado,maximoPrestamoSinValidar);
                }else maximoPermitido = saldoDisponible;
                //System.out.println("4.");
            }else if ( ((String)parametros.get("40")).equals("7")  || ((String)parametros.get("40")).equals("11")) { //monto maximo por participante
                DatInformacionParticipante dip = (DatInformacionParticipante)new sis.ejb.AccesoEJB().inicializaEjbParticipantes().traeInformacionParticipante(objParticipante.getIdParticipante());
		if(dip!=null){
                    maximoPermitido = ((DatInformacionParticipante)new sis.ejb.AccesoEJB().inicializaEjbParticipantes().traeInformacionParticipante(objParticipante.getIdParticipante())).getMaximoAPrestar();
                }else{
                    maximoPermitido = 0.0;
                }
                //System.out.println("5.");
            }else if (((String)parametros.get("40")).equals("6")) { //monto maximo
                double montoMaximo = Double.parseDouble((String) parametros.get("98"));
                maximoPermitido = montoMaximo;
                //System.out.println("6.");
            }else if (((String)parametros.get("40")).equals("11")) { //monto maximo
                maximoPermitido = saldoDisponible;
            }else if (((String)parametros.get("40")).equals("12")) { //monto maximo
                maximoPermitido = saldoDisponible;
            }
	}else{
            maximoPermitido = saldoDisponible;
            //System.out.println("7.");
        }
        /*
         Se verifica que la mecanica a validar tome en cuenta el monto maximo para el total de sus prestamos
         Si es asi, de 1000 max, solo podra pedir 2 prestamos que entre los dos no superen esa cantidad de 1000
        */

        double montoYaAsignado = 0;
        if(((String) parametros.get("136")).equals("No")){
            sis.ejb.EjbMovimientosRemote emr = new sis.ejb.AccesoEJB().inicializaEjbMovimientos();
            //Ver que cantidad de dinero ya le ha sido prestado
            // ORIGINAL montoYaAsignado = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenerSumaSaldoDeParticipanteMovsEspecificos(objParticipante.getIdParticipante(),""+sis.neg.NegConstantes.movimientosFA.PRESTAMO);
            montoYaAsignado = emr.obtenerSumaSaldoDeParticipanteMovsEspecificos(objParticipante.getIdParticipante(),""+sis.neg.NegConstantes.movimientosFA.PRESTAMO+","+sis.neg.NegConstantes.movimientosFA.INTERES_PRESTAMO );
            //System.out.println("montoYaAsignado: " + montoYaAsignado);
            maximoPermitido -= montoYaAsignado;
            montoYaAsignado = emr.obtenerSumaSaldoDeParticipanteMovsEspecificos(objParticipante.getIdParticipante(),""+sis.neg.NegConstantes.movimientosFA.PREPAGO_CAPITAL+","+sis.neg.NegConstantes.movimientosFA.PREPAGO_INTERESES);
            maximoPermitido += montoYaAsignado;
        }
        //System.out.println("maximoPermitido: " + maximoPermitido);
	return maximoPermitido;
    }
    
    public double maximoAPrestarPerfAnalista(int idGrupo, double saldoDisponible, ObjParticipante objParticipante, java.util.Date fechaActual,Hashtable parametros,sis.ejb.EjbGruposRemote ejbGrupos,sis.ejb.EjbParticipantesRemote ejbParticipantes,sis.ejb.EjbMovimientosRemote ejbMovimientos,ObjSaldosMovimientosFA objSaldosMovimientosFA) throws SQLException, NamingException, RemoteException {

        double maximoPermitido = 0;

	//Maximo a prestar
	if(((String) parametros.get("41")).equals("Si")){
            if(((String)parametros.get("40")).equals("0") || ((String)parametros.get("40")).equals("1") || ((String)parametros.get("40")).equals("2")){
            if(!((String) parametros.get("43")).equals("0")) { //Se aplica entonces Porcentaje del monto ahorrado
                double porcentaje = Double.parseDouble((String) parametros.get("43"));
                maximoPermitido = (saldoDisponible * porcentaje) / 100;
                //System.out.println("1.");
            }else if (!((String) parametros.get("44")).equals("0")) { //Meses de sueldo
            } else if (!((String) parametros.get("45")).equals("0")) { //Porcentaje del monto que se ahorrara en el anio
            }
            }else if(((String)parametros.get("40")).equals("3")){
                maximoPermitido = saldoDisponible;
                //System.out.println("2.");
            }else if(((String)parametros.get("40")).equals("4")){
                maximoPermitido = saldoDisponible;
               //System.out.println("3.");
            }else if(((String)parametros.get("40")).equals("5")){
                ObjGrupo objGrupo = ejbGrupos.buscaGrupo(idGrupo);
                if(HerramientasStrings.contains(objGrupo.getNombre().toLowerCase(),"lee")){
                    double montoADeducir = (objParticipante.getSalarioBruto() * 0.3) / (objParticipante.getSalarioBruto() - objParticipante.getSalarioNeto());
                    
                    //ObjSaldosMovimientosFA osmfa = new ObjSaldosMovimientosFA();
                    //osmfa = ejbMovimientos.obtenSaldosParticipanteFA(objParticipante.getIdParticipante(),idGrupo);
                    
                    double maximoPrestamoSinValidar = objSaldosMovimientosFA.getSaldo() + objParticipante.getSalarioNeto();
                    int cantidadAportacionesRestantes = HerramientasFecha.obtenNumeroDeAportacionesRestantes(fechaActual,new java.util.Date(Long.parseLong((String)parametros.get("2"))),(String)parametros.get("5"));
                    double prestamoEstimado = montoADeducir * cantidadAportacionesRestantes;
                    maximoPermitido = Math.min(prestamoEstimado,maximoPrestamoSinValidar);
                }else maximoPermitido = saldoDisponible;
                //System.out.println("4.");
            }else if (((String)parametros.get("40")).equals("7")) { //monto maximo por participante
                DatInformacionParticipante dip = (DatInformacionParticipante)ejbParticipantes.traeInformacionParticipante(objParticipante.getIdParticipante());
		if(dip!=null){
                    maximoPermitido =  dip.getMaximoAPrestar();
                }else{
                    maximoPermitido = 0.0;
                }
                //System.out.println("5.");
            }else if (((String)parametros.get("40")).equals("6")) { //monto maximo
                double montoMaximo = Double.parseDouble((String) parametros.get("98"));
                maximoPermitido = montoMaximo;
                //System.out.println("6.");
            }
	}else{
            maximoPermitido = saldoDisponible;
            //System.out.println("7.");
        }
        /*
         Se verifica que la mecanica a validar tome en cuenta el monto maximo para el total de sus prestamos
         Si es asi, de 1000 max, solo podra pedir 2 prestamos que entre los dos no superen esa cantidad de 1000
        */

        double montoYaAsignado = 0;
        if(((String) parametros.get("136")).equals("No")){
            //Ver que cantidad de dinero ya le ha sido prestado
            // ORIGINAL montoYaAsignado = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenerSumaSaldoDeParticipanteMovsEspecificos(objParticipante.getIdParticipante(),""+sis.neg.NegConstantes.movimientosFA.PRESTAMO);
            montoYaAsignado = (objSaldosMovimientosFA.prestamo + objSaldosMovimientosFA.intPrestamo);
            //System.out.println("montoYaAsignado: " + montoYaAsignado);
            maximoPermitido -= montoYaAsignado;
            montoYaAsignado = objSaldosMovimientosFA.prepagoCapital + objSaldosMovimientosFA.prepagoIntereses;
            maximoPermitido += montoYaAsignado;
        }
        //System.out.println("maximoPermitido: " + maximoPermitido);
	return maximoPermitido;
    }    
    
    
    
    
    }

	public static double numeroPeriodos(String periodicidad) {
		if(periodicidad.equals("Semanal")) return 52;
		else if(periodicidad.equals("Catorcenal")) return 26;
		else if(periodicidad.equals("Quincenal")) return 24;
		else if(periodicidad.equals("Mensual")) return 12;
                else if(periodicidad.equals("Bimestral")) return 6;
		else return 1;
	}

	public Vector listaParticipantesPrestamoValido(int idGrupo, String path, String plan) throws
		SQLException, NumberFormatException, RemoteException, NamingException {
		boolean existePrestamo = false;
		Vector elementoPrestamo = HerramientasArchivo.obtenElementosArchivoPrestamo(path);
		DatPrestamo datPrestamo = new DatPrestamo();
		Vector participantesValidos = new Vector();
		try {

			for (int i = 0; i < elementoPrestamo.size(); i++) {
				datPrestamo = (DatPrestamo) elementoPrestamo.elementAt(i);
				existePrestamo = new sis.ejb.AccesoEJB().inicializaEjbPrestamos().verificaPrestamosParticipante(Integer.parseInt(datPrestamo.getIdParticipante()), HerramientasFecha.convierteCadenaCortaALong(datPrestamo.getFecha()), 2,plan);
				if (!existePrestamo) {
					participantesValidos.addElement(datPrestamo.getIdParticipante());
				}
			}
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return participantesValidos;
	}

        public boolean actualizarInfoPrestamos(int idGrupo, String [] idCuenta, String [] monto, String [] fecha,String [] opcionesDePago) throws
		NumberFormatException, RemoteException, NamingException {
		boolean resultado = false;
		Vector elementos = new Vector();
		try {
                    Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(idGrupo);
                    
                    StringTokenizer listaDeOpciones = new StringTokenizer((String)parametros.get("132"), ",");
                    String [] opciones = new String [listaDeOpciones.countTokens()];
                        int h=0;
                        while(listaDeOpciones.hasMoreElements()){
                            opciones[h]=(String)listaDeOpciones.nextToken();
                            h++;
                        }

			for (int i = 0; i < idCuenta.length; i++) {
                            ObjInformacionPrestamo oip = new ObjInformacionPrestamo();
                            oip.setIdCuenta(Integer.parseInt(idCuenta[i]));
                            oip.setMonto(Double.parseDouble(monto[i]));
                            oip.setFecha(Long.parseLong(fecha[i]));
                            oip.setFormaDeposito(opciones[Integer.parseInt(opcionesDePago[i])]);
                            elementos.addElement(oip);
			}
                        new sis.ejb.AccesoEJB().inicializaEjbPrestamos().actualizarInfoPrestamos(elementos);
                        resultado = true;
		} catch (Exception e) {
			e.printStackTrace();
		}
		return resultado;
	}

            //comparacion
	public String validaPrestamo(ObjParticipante objParticipante, String plan, long fecha, boolean validaIDDescripcion, int idDescripcion ) throws SQLException, NamingException, RemoteException {

                //System.out.println("OK");
		String prestamo = "";
		Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objParticipante.getIdGrupo());

		VerificaPosibilidadPrestamo verificaPosibilidades = new VerificaPosibilidadPrestamo();
                //System.out.println("objParticipante: " + objParticipante.getClave() + " fecha: " +  fecha);
		prestamo = verificaPosibilidades.verifica(objParticipante,parametros, plan, fecha, validaIDDescripcion,idDescripcion); 
                // En esta parte los ultimos dos parametros no se usan al no ser prestamos ordinarios
		return prestamo;
	}

	public Hashtable validaParticipantes(Vector participantes,int idGrupo, String plan, long fecha) throws SQLException, NamingException, RemoteException, NumberFormatException {

		Hashtable prestamo = new Hashtable();
		Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(idGrupo);

		VerificaPosibilidadPrestamo verificaPosibilidades = new VerificaPosibilidadPrestamo();
		Vector validos = new Vector();
		Vector noValidos = new Vector();
		double maximoPermitido = 0;
		double saldoDisponible = 0;
                
                sis.ejb.EjbMovimientosRemote ejbMovimientos = new sis.ejb.AccesoEJB().inicializaEjbMovimientos();

		for (int i=0; i< participantes.size(); i++){
			String mensaje = "";
			maximoPermitido = 0;
			saldoDisponible = 0;

			ObjParticipanteDescripcion objParticipanteDescripcion = new ObjParticipanteDescripcion();
			ObjParticipante objParticipante = new ObjParticipante();
			objParticipante = (ObjParticipante)participantes.elementAt(i) ;
			objParticipanteDescripcion.setObjParticipante(objParticipante);

			mensaje = verificaPosibilidades.verifica(objParticipante,parametros, plan, fecha,false,0);
                        // En esta parte los ultimos dos parametros no se usan al no ser prestamos ordinarios

                        if(((String)parametros.get("40")).equals("10")){
                            saldoDisponible = (ejbMovimientos.obtenSaldosParticipanteFA(objParticipante.getIdParticipante(),idGrupo)).getSaldoConLiquidacion();
                            maximoPermitido = verificaPosibilidades.maximoAPrestar(idGrupo,saldoDisponible,objParticipante,new java.util.Date(fecha));
                            objParticipanteDescripcion.setMonto(maximoPermitido);
                            validos.addElement(objParticipanteDescripcion);
                        }else{
                            if(mensaje.equals("")){
				saldoDisponible = (ejbMovimientos.obtenSaldosParticipanteFA(objParticipante.getIdParticipante(),idGrupo)).getSaldoConLiquidacion();
				maximoPermitido = verificaPosibilidades.maximoAPrestar(idGrupo,saldoDisponible,objParticipante,new java.util.Date(fecha));
				objParticipanteDescripcion.setMonto(maximoPermitido);
				validos.addElement(objParticipanteDescripcion);
                            }else{
				objParticipanteDescripcion.setDescripcion(mensaje);
				noValidos.addElement(objParticipanteDescripcion);
                            }
                        }

		}
	prestamo.put("validos",validos);
	prestamo.put("noValidos",noValidos);

	return prestamo;
}
        /*
        Si el participante ya validó su préstamo, ya no es necesario volver a validar la información
        Esto para mejorar el rendimiento en el proceso del Cliente EY Mancera
        */
	public Hashtable completaParticipantes(Vector participantes,int idGrupo, String plan, long fecha) throws SQLException, NamingException, RemoteException, NumberFormatException {

                Hashtable prestamo = new Hashtable();
		Vector validos = new Vector();
		Vector noValidos = new Vector();
                
                sis.ejb.EjbMovimientosRemote ejbMovimientos = new sis.ejb.AccesoEJB().inicializaEjbMovimientos();

		for (int i=0; i< participantes.size(); i++){

                    ObjParticipanteDescripcion objParticipanteDescripcion = new ObjParticipanteDescripcion();
                    ObjParticipante objParticipante = new ObjParticipante();
                    objParticipante = (ObjParticipante)participantes.elementAt(i) ;
                    objParticipanteDescripcion.setObjParticipante(objParticipante);

                    validos.addElement(objParticipanteDescripcion);
                }
                prestamo.put("validos",validos);
                prestamo.put("noValidos",noValidos);

            return prestamo;
        }


	public boolean prestamoPorCSV(int idGrupo, String path, String plan,
								  long fechaActual) throws SQLException,
		NamingException, RemoteException {
		DatPrestamo datPrestamo = new DatPrestamo();
		Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(
			idGrupo);
		String comision = (String) parametros.get("9");
		Vector elementoPrestamo = HerramientasArchivo.obtenElementosArchivoPrestamo(path);


		try {
			for (int i = 0; i < elementoPrestamo.size(); i++) {
				datPrestamo = (DatPrestamo) elementoPrestamo.elementAt(i);
				ObjPrestamo objPrestamo = new ObjPrestamo();
				objPrestamo.setIdCuenta(new sis.ejb.AccesoEJB().inicializaEjbCuentas().buscaIdCuentaPorClave(datPrestamo.getIdParticipante(),idGrupo, plan));
				objPrestamo.setFecha(fechaActual);
				objPrestamo.setDireccionCorreo("");
				objPrestamo.setTelefono("");
				objPrestamo.setMonto(datPrestamo.getMonto());
				objPrestamo.setTasa(Double.parseDouble(datPrestamo.getTasa()));
				objPrestamo.setComision(Double.parseDouble(comision));
				objPrestamo.setNumeroDePagos(datPrestamo.getNumeroPagos());
				objPrestamo.setFormaDeposito(datPrestamo.getFormaPago());
				objPrestamo.setEstatus(2);
				objPrestamo.setTipo(2);

				new sis.ejb.AccesoEJB().inicializaEjbPrestamos().insertarPrestamos(objPrestamo);
			}
		} catch (SQLException e) {
			e.printStackTrace();
			return false;
		}
		return true;
	}
        
    public boolean obtenDatosCSVEY(String path, int idGrupo, String plan) throws SQLException, NamingException, RemoteException{
        boolean resultado = false;
        
        Vector elementosArchivo = HerramientasArchivo.obtenElementosArchivoPrestamoEY(path,idGrupo,plan);
        sis.ejb.EjbPrestamosRemote epr = new sis.ejb.AccesoEJB().inicializaEjbPrestamos();
        
        try{
			
            for(int i=0; i<elementosArchivo.size(); i++){
                ObjInformacionPrestamo objInformacionPrestamo = (ObjInformacionPrestamo)elementosArchivo.get(i);
                ObjPrestamoComplemento objPrestamoComplemento = (ObjPrestamoComplemento)objInformacionPrestamo.getObjPrestamoComplemento();

                try{
                    
                    epr.actualizaInformacionFecha(objPrestamoComplemento.getId(),objPrestamoComplemento.getNumPagosNomina());
                    epr.insertarSolicitudPrestamosComplemento(objPrestamoComplemento);
                    
                }catch(Exception e){
                    
                }
                
            }
	}catch (Exception e) {
            e.printStackTrace();
            return false;
	}
        
        resultado = true;
        
        return resultado;
    }

    public boolean obtenDatosCSVEYModificar(String path, int idGrupo, String plan) throws SQLException, NamingException, RemoteException{
        boolean resultado = false;
        
        Vector elementosArchivo = HerramientasArchivo.obtenElementosArchivoPrestamoEYModificar(path,idGrupo,plan);
        sis.ejb.EjbPrestamosRemote epr = new sis.ejb.AccesoEJB().inicializaEjbPrestamos();
        
        try{
			
            for(int i=0; i<elementosArchivo.size(); i++){
                ObjInformacionPrestamo objInformacionPrestamo = (ObjInformacionPrestamo)elementosArchivo.get(i);
                ObjPrestamoComplemento objPrestamoComplemento = (ObjPrestamoComplemento)objInformacionPrestamo.getObjPrestamoComplemento();

                try{
                    
                    epr.actualizaInformacionNumPagosPrestamos(objPrestamoComplemento.getId(),objPrestamoComplemento.getNumPagosNomina());
                    epr.actualizaInformacionNumPagosPrestamosSegmentados(objPrestamoComplemento.getId(),objPrestamoComplemento.getNumPagosNomina());
                    
                }catch(Exception e){
                    
                }
                
            }
	}catch (Exception e) {
            e.printStackTrace();
            return false;
	}
        
        resultado = true;
        
        return resultado;
    }
    
    public Hashtable obtenDatosCSV(int idGrupo, String path, String plan, long fecha) throws SQLException, NamingException, NumberFormatException, RemoteException {

        NumberFormat nf = NumberFormat.getNumberInstance(Locale.ENGLISH);
        DecimalFormat df = (DecimalFormat) nf;
        df.applyPattern("$###,###,###,##0.00");

        VerificaPosibilidadPrestamo verificaPosibilidades = new VerificaPosibilidadPrestamo();
        Hashtable resultado = new Hashtable();
        double saldoDisponible = 0, maximoPermitido = 0;
        DatPrestamo datPrestamo = new DatPrestamo();
        Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(idGrupo);
        String identificadorEmpleado = (String)parametros.get("82");
	
        String comision = (String) parametros.get("9");

        Vector elementoPrestamo = HerramientasArchivo.obtenElementosArchivoPrestamo(path);
        Vector validos = new Vector();
        Vector noValidos = new Vector();

        boolean buscarParticipantePorClave = identificadorEmpleado.equalsIgnoreCase("claveParticipante");
                
        sis.ejb.EjbParticipantesRemote ejbParticipantes = new sis.ejb.AccesoEJB().inicializaEjbParticipantes();
        sis.ejb.EjbMovimientosRemote ejbMovimientos     = new sis.ejb.AccesoEJB().inicializaEjbMovimientos();
        sis.ejb.EjbGruposRemote ejbGrupos               = new sis.ejb.AccesoEJB().inicializaEjbGrupos();
        sis.ejb.EjbPrestamosRemote ejbPrestamos         = new sis.ejb.AccesoEJB().inicializaEjbPrestamos();
        
        Hashtable hashParticipantes = (Hashtable)ejbParticipantes.buscaObjParticipantes(idGrupo, plan, buscarParticipantePorClave);
                
	try {
            for(int i=0; i<elementoPrestamo.size(); i++){
                String mensaje = "";
                datPrestamo = (DatPrestamo) elementoPrestamo.elementAt(i);
		ObjPrestamo objPrestamo = new ObjPrestamo();
		
                ObjParticipante objParticipante = (ObjParticipante)hashParticipantes.get(""+datPrestamo.getIdParticipante());
		ObjParticipantePrestamo objParticipantePrestamo = new ObjParticipantePrestamo();
                objParticipantePrestamo.setObjParticipante(objParticipante);
		
                objPrestamo.setIdCuenta(objParticipante.getIdCuenta());
		objPrestamo.setFecha(HerramientasFecha.convierteCadenaCortaALongReal(datPrestamo.getFecha()));
		objPrestamo.setDireccionCorreo("");
		objPrestamo.setTelefono("");
		objPrestamo.setMonto(datPrestamo.getMonto());
		objPrestamo.setTasa(Double.parseDouble(datPrestamo.getTasa()));
		objPrestamo.setComision(Double.parseDouble(comision));
		objPrestamo.setNumeroDePagos(datPrestamo.getNumeroPagos());
		objPrestamo.setFormaDeposito(datPrestamo.getFormaPago());
		objPrestamo.setEstatus(2);
		objPrestamo.setTipo(2);

		objParticipantePrestamo.setObjPrestamo(objPrestamo);

                mensaje = verificaPosibilidades.verificaPerfAnalista(objParticipante, parametros, plan, fecha, ejbPrestamos);
                
		if(mensaje.equals("")){
                    ObjSaldosMovimientosFA objSaldosMovimientosFA = (ObjSaldosMovimientosFA)ejbMovimientos.obtenSaldosParticipanteFA(objParticipante.getIdParticipante(),idGrupo);
                    saldoDisponible = objSaldosMovimientosFA.getSaldoConLiquidacion();
                    maximoPermitido = verificaPosibilidades.maximoAPrestarPerfAnalista(idGrupo,saldoDisponible,objParticipante,new java.util.Date(fecha),parametros,ejbGrupos,ejbParticipantes,ejbMovimientos,objSaldosMovimientosFA);
                    objParticipantePrestamo.setMonto(maximoPermitido);
                    if(objPrestamo.getMonto()>maximoPermitido & ((String)parametros.get("60")).equals("Si")){
                        objParticipantePrestamo.setDescripcion("Se esta solicitando un monto mayor: " + df.format(objPrestamo.getMonto()) + " y el m&aacute;ximo es " + df.format(maximoPermitido) + ".");
			noValidos.addElement(objParticipantePrestamo);
                    }else{
                        validos.addElement(objParticipantePrestamo);
                    }
		}else{
                    objParticipantePrestamo.setDescripcion(mensaje);
                    noValidos.addElement(objParticipantePrestamo);
		}
            }
            resultado.put("validos",validos);
            resultado.put("noValidos",noValidos);

	}catch (SQLException e){
            e.printStackTrace();
	}
	return resultado;
    }
    
    public Vector generarReporteDePrepagos(int idGrupo, String plan, long fechaSeleccionada, String patronDeClasificacion) throws SQLException, NamingException, RemoteException{

        Vector resultado = new Vector();
        Vector prestamosOtorgados = new sis.ejb.AccesoEJB().inicializaEjbPrestamos().listaPrestamosSolicitadosParticipantesConInfo(idGrupo,sis.neg.NegConstantes.SolicitudPrestamos.APROBADA,plan,patronDeClasificacion);

        NegPrestamosConLog negPrestamosConLog = new NegPrestamosConLog();
        Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(idGrupo);
        long fechaValidaAportacion=new sis.ejb.AccesoEJB().inicializaEjbMovimientos().fechaDeUltimoMovimientoPorEmpresaPorPlan(idGrupo,plan);


        for(int i=0; i<prestamosOtorgados.size(); i++){
            ObjPrestamoInfParticipante objPrestamo = new ObjPrestamoInfParticipante();
            objPrestamo = (ObjPrestamoInfParticipante) prestamosOtorgados.elementAt(i);

            if(fechaSeleccionada > objPrestamo.getFecha()){

            try{
                Double.parseDouble(objPrestamo.getNumeroDePagos());
            }catch(Exception e){
                objPrestamo.setNumeroDePagos("1");
            }

            HerramientasVarias hv = new HerramientasVarias();
            int numPeriodicidad = hv.obtenerNumeroParaPeriodo(hv.obtenerIndicePeriodo((String)parametros.get("5")));
            //System.out.println("numPeriodicidad: " + numPeriodicidad);
            objPrestamo.setTipoNomina(hv.obtenerIndicePeriodo((String)parametros.get("5")));
            //System.out.println("objPrestamo.getTipoNomina: " + objPrestamo.getTipoNomina());
            /* IMPORTANTE CODIGO SI FUNCIONAL
            int numPeriodicidad = hv.obtenerNumeroParaPeriodo(objPrestamo.getTipoNomina());
            if(objPrestamo.getTipoNomina() <0 ){
                int num = hv.obtenerNumeroParaPeriodo(hv.obtenerIndicePeriodo((String)parametros.get("5")));
                //se obtiene la periodicidad de la aportacion de la empresa
                objPrestamo.setTipoNomina(hv.obtenerIndicePeriodo((String)parametros.get("5")));
                numPeriodicidad = num;
            }
            */

            double laTasa = 0.0;
            try{
                //laTasa = (objPrestamo.getTasa())/100;
                laTasa = new sis.neg.HerramientasVarias().convierteTasa((objPrestamo.getTasa()/ 100.00),((String)parametros.get("69")));
                }catch(Exception e){

                }

            Hashtable cronograma  = new Hashtable();
            
            if(((String) parametros.get("34")).equals("3")){//Si es monto por anticipado
                if(((String)(parametros.get("27"))).equals("Si")){//Si los intereses se descuentan del monto solicitado
                    cronograma = negPrestamosConLog.obtenerCronogramaAnticipado(new java.util.Date(objPrestamo.getFecha()),Integer.parseInt(objPrestamo.getNumeroDePagos()),(String)parametros.get("5"), fechaValidaAportacion, parametros,objPrestamo.getTasa() , (objPrestamo.getMonto() - objPrestamo.getTasa()) , objPrestamo.getComision(), idGrupo, plan);
                }else{
                    cronograma = negPrestamosConLog.obtenerCronogramaAnticipado(new java.util.Date(objPrestamo.getFecha()),Integer.parseInt(objPrestamo.getNumeroDePagos()),(String)parametros.get("5"), fechaValidaAportacion, parametros,objPrestamo.getTasa() , objPrestamo.getMonto(), objPrestamo.getComision(), idGrupo, plan);
                }
            }else{
                cronograma = negPrestamosConLog.obtenerCronograma(new java.util.Date(objPrestamo.getFecha()),Integer.parseInt(objPrestamo.getNumeroDePagos()),(String)parametros.get("5"), fechaValidaAportacion, parametros,laTasa, objPrestamo.getMonto(), objPrestamo.getComision(), idGrupo, plan);
            }

            /**********************************************************************************************
            /*SOLICITADO AL CRONOGRAMA

            System.out.println("fechaC: " + new java.util.Date(objPrestamo.getFecha()));
            System.out.println("numPagosC: " + Integer.parseInt(objPrestamo.getNumeroDePagos()));
            System.out.println("periodicidadC: " + (String)parametros.get("5"));
            System.out.println("fechaValidaAportacionC: " + fechaValidaAportacion);
            System.out.println("objPrestamo.getTasa(): " + objPrestamo.getTasa());
            System.out.println("objPrestamo.getMonto(): " + objPrestamo.getMonto());
            *//////////////////////////////////////////////////////////////////////////////////////////////

            //obteniendo el numero de periodos para el prestamo de participante individual
            //System.out.println("f1: " + new java.util.Date(objPrestamo.getFecha()));
            //System.out.println("f2: " + new java.util.Date(fechaSeleccionada));
            int numeroDePeriodo = sis.neg.HerramientasFecha.calculaDiferenciaDeFechas(new java.util.Date(objPrestamo.getFecha()), new java.util.Date(fechaSeleccionada));
            //System.out.println("numeroDePeriodo: " + numeroDePeriodo);
            //10

            int indicePeriodo   = numeroDePeriodo / numPeriodicidad;
            //System.out.println("indicePeriodo: " + indicePeriodo);

            //Falta obtener el periodo actual para que se vea que diferencia existe entre la fecha de prestamo
            // y el perido que toca para obtener el pago que realizar{a.

            if(indicePeriodo > Integer.parseInt(objPrestamo.getNumeroDePagos())){
                indicePeriodo = -1;
            }
            if(indicePeriodo>0){
                //indicePeriodo--;
            }
            //System.out.println("indicePeriodoREAL: " + indicePeriodo);
            //Obteniendo el cronograma

            //Se obtiene  dia inicial del prestamo al dia final del prestamo (cubrir todo el periodo en el que debera de apareces)                                         7
            //long fechafinalPrestamo = (sis.neg.HerramientasFecha.adicionaDiasAFecha(new java.util.Date(sis.neg.HerramientasFecha.obtenFinDia(objPrestamo.getFecha())), numPeriodicidad)).getTime();
            ////////////////////long fechaSeleccionadaMasPeriodicidadAplicable = (sis.neg.HerramientasFecha.adicionaDiasAFecha(new java.util.Date(sis.neg.HerramientasFecha.obtenFinDia(fechaSeleccionada)), numPeriodicidad)).getTime();
            if(indicePeriodo>=0){

//                System.out.println("fechaPrestamo: " + new java.util.Date(fechafinalPrestamo));
//                System.out.println("fechaSeleccionadaMasPeriodicidadAplicable: " + new java.util.Date(fechaSeleccionadaMasPeriodicidadAplicable));
//                System.out.println("fechaSeleccionada: " + new java.util.Date(fechaSeleccionada));

                Vector cronogramaActual = (Vector)cronograma.get("crono");
                    try{
                    String[] renglonCrono = (String[])(cronogramaActual.elementAt(indicePeriodo));
                    ////////////////////////////////////////////////////////////////////

                    //System.out.println("1a: " + (sis.neg.HerramientasFecha.obtenFinDia(Long.parseLong(renglonCrono[0])) >= sis.neg.HerramientasFecha.obtenFinDia(fechaSeleccionada)));
                    //System.out.println("2a: " + (sis.neg.HerramientasFecha.obtenFinDia(Long.parseLong(renglonCrono[0])) <= sis.neg.HerramientasFecha.obtenFinDia(fechaSeleccionadaMasPeriodicidadAplicable)));
                    //System.out.println("3a: " + renglonCrono[0]);
                    //System.out.println("3a1: " + sis.neg.HerramientasFecha.obtenFinDia(fechaSeleccionadaMasPeriodicidadAplicable));
                    //System.out.println("3a2: " + sis.neg.HerramientasFecha.obtenFinDia(fechaSeleccionada));

                   // if( (sis.neg.HerramientasFecha.obtenFinDia(Long.parseLong(renglonCrono[0])) >= sis.neg.HerramientasFecha.obtenFinDia(fechaSeleccionada)) &
                  //      (sis.neg.HerramientasFecha.obtenFinDia(Long.parseLong(renglonCrono[0])) <= sis.neg.HerramientasFecha.obtenFinDia(fechaSeleccionadaMasPeriodicidadAplicable))
                  //    ){

                        ObjReporteCronogramaPrepagos orcp = new ObjReporteCronogramaPrepagos();
                        orcp.setCapital(Double.parseDouble(renglonCrono[4]));
                        orcp.setInteres(Double.parseDouble(renglonCrono[5]));
                        orcp.setNombreParticipante(objPrestamo.getNombreParticipante());
                        orcp.setClaveParticipante(objPrestamo.getClaveParticipante());

                        //Agregados al objeto 250510
                        orcp.setFechaSolicitud(objPrestamo.getFecha());//En getFecha se almacena la fechaSolicitud
                        orcp.setMontoSolicitado(objPrestamo.getMonto());
                        orcp.setFechaAplicacion(objPrestamo.getFechaSolicitud()==0 ? objPrestamo.getFecha() : objPrestamo.getFechaSolicitud());//En getFechaSolicitud se almacena la fechaAplicacion
                        orcp.setPagoActual((indicePeriodo+1)+" de "+objPrestamo.getNumeroDePagos());
                        if(((String) parametros.get("34")).equals("3")){//Si es monto por anticipado
                            orcp.setMontoSolicitado(objPrestamo.getMonto() - objPrestamo.getTasa() );
                            orcp.setInteresTotal(objPrestamo.getTasa());
                        }
                        resultado.addElement(orcp);

                    }catch(Exception e){
                        
                    }

                   // }
            }
        }
        }

        return resultado;
    }

        public Hashtable obtenerCronograma(java.util.Date fechaSolicitud, int numeroDePagos, String periodicidad, long fechaValidaAportacion,Hashtable parametros , double tasa, double monto, double comision, int idGrupo, String plan) throws SQLException, NamingException, RemoteException{

            //System.out.println("fechaA: " + fechaSolicitud);
            //System.out.println("numPagosA: " + numeroDePagos);
            //System.out.println("periodicidadA: " + periodicidad);
            //System.out.println("fechaValidaAportacionA: " + fechaValidaAportacion);
            //System.out.println("objPrestamo.getTasaA(): " + tasa);
            //System.out.println("objPrestamo.getMontoA(): " + monto);

        Hashtable resultado = new Hashtable();
        double diasPorAnio = Double.parseDouble((String)parametros.get("181"));
        Vector crono=new Vector();

        int i=1;
        int diasPrestamo= 0;
        double intereses = 0, anualidad = 0 , pagoDeInteresesT = 0;
        HerramientasVarias herramientasVarias = new HerramientasVarias();
        //periodicidad = (String)parametros.get("69");
        double tasaGrabada = 0;
        if(((String)(parametros.get("177"))).equals("Si")){
            tasaGrabada = herramientasVarias.convierteTasa(( ((Double.parseDouble((String) parametros.get("8")))*6) / 100),"Anual");
        }else{
            tasaGrabada = herramientasVarias.convierteTasa((Double.parseDouble((String) parametros.get("8")) / 100),periodicidad);
        }

        int fecha1 = 0;
        int fecha2 = 0;
        long maximaPrestamos = Long.parseLong((String)parametros.get("2"));

            while(fechaSolicitud.getTime()<=maximaPrestamos&&i<numeroDePagos+1){
	String[] renglonCrono=new String[7];
	java.util.Date f = new java.util.Date();
                
        if(((String)parametros.get("177")).equals("Si")){
            f = HerramientasFecha.obtenSiguienteFechaCronogramaInfonavit(fechaSolicitud,periodicidad,new java.util.Date(fechaValidaAportacion),fecha1,fecha2);
        }else{
            f = HerramientasFecha.obtenSiguienteFechaCronograma(fechaSolicitud,periodicidad,(String)parametros.get("47"));
        }
        //TODOTODO VERIFICAR
        
	if(HerramientasFecha.pruebaMayor(f,new java.util.Date(maximaPrestamos))) break;
	renglonCrono[0]=""+f.getTime();
	renglonCrono[1]=""+(int)sis.neg.HerramientasVarias.obtenerDiasPeriodo(periodicidad, diasPorAnio) ;
	renglonCrono[2]=""+i;
	crono.add(renglonCrono);
	fechaSolicitud=f;
	i++;
    diasPrestamo += Integer.parseInt(renglonCrono[1]);
}
String[] t1 = (String[])(crono.elementAt(0));
t1 = (String[])(crono.elementAt(crono.size()-1));


double montoCheque=0,adeudo=0,pagos=0,tasaEfectiva=0,tasaPeriodo=0,tasaAnualizada=0,pagoTotal=0,anterior=0,pagoDeIntereses=0,pagoACapital=0,saldoInsoluto=0, tasaPrestamo=0;
double interesAnualizado=0;

if("Interés Diferente por Préstamo".equals((String) parametros.get("49"))){
	intereses=tasa;
}
else if("Valor de Cetes promedio de la semana del Préstamo mas N puntos".equals((String) parametros.get("49"))){
/*No esta terminado*/
long fechaIndices= new sis.ejb.AccesoEJB().inicializaEjbIndices().obtenMaximaFechaIndices();
	tasaPrestamo=new sis.ejb.AccesoEJB().inicializaEjbIndices().obtenIndice(fechaIndices,0)/100+tasa;
}
else if("Valor de Cetes a 28 dias del mes anterior mas N puntos".equals((String) parametros.get("49"))){
/*No esta terminado*/
	long fechaIndices= new sis.ejb.AccesoEJB().inicializaEjbIndices().obtenMaximaFechaIndices();
	tasaPrestamo=new sis.ejb.AccesoEJB().inicializaEjbIndices().obtenIndice(fechaIndices,0)/100+tasa;
}
else if("Tasa TIIE Anualizada mas N puntos".equals((String) parametros.get("49"))){
	long fechaIndices= new sis.ejb.AccesoEJB().inicializaEjbIndices().obtenMaximaFechaIndices();
	tasaPrestamo=new sis.ejb.AccesoEJB().inicializaEjbIndices().obtenIndice(fechaIndices,1)/100+tasa;
}
else if("Tabla de acuerdo al monto".equals((String) parametros.get("49"))){
	tasaPrestamo=0;
}
else if("Tabla de acuerdo al monto, al plazo, al salario mensual".equals((String) parametros.get("49"))){
	tasaPrestamo=0;
}
else if("Tasa Diferente por Prestamo".equals((String) parametros.get("49"))){
	intereses= monto * (tasa);
}
else if("Préstamo Automático".equals((String) parametros.get("49"))){
	tasaPrestamo=0;
}

if("Tasa fija por anticipado".equals(sis.neg.NegConstantes.mecanicaIntereses[Integer.parseInt((String) parametros.get("34"))]) ||"Tasa fija por préstamo por anticipado".equals(sis.neg.NegConstantes.mecanicaIntereses[Integer.parseInt((String) parametros.get("34"))])){
	if("Si".equals((String) parametros.get("26"))&&"Si".equals((String) parametros.get("27"))) montoCheque=monto-comision-intereses;
	else if("Si".equals((String) parametros.get("26"))&&"No".equals((String) parametros.get("27"))) montoCheque=monto-comision;
	else if("No".equals((String) parametros.get("26"))&&"Si".equals((String) parametros.get("27"))) montoCheque=monto-intereses;
	else montoCheque=monto;

    double nuevaVariable = tasa/NegPrestamosConLog.numeroPeriodos(periodicidad);
    double nuevaAnualidad = (monto + comision) * ((1.0 - Math.pow ((1.0 + nuevaVariable),-numeroDePagos))/nuevaVariable);
    anualidad = nuevaAnualidad;
	pagos = anualidad;/*CORRECTO DIFERIDA*/

	adeudo=montoCheque+intereses+comision;
	tasaEfectiva=intereses/monto;
	tasaPeriodo=tasaEfectiva;
	tasaAnualizada=tasaEfectiva;
}

else if("Tasa variable por anticipado".equals(sis.neg.NegConstantes.mecanicaIntereses[Integer.parseInt((String) parametros.get("34"))])){
	interesAnualizado =  new sis.ejb.AccesoEJB().inicializaEjbIntereses().traerUltimoMontoIntereses(idGrupo,plan);

	tasaAnualizada = interesAnualizado + tasaGrabada;
	tasaPeriodo = tasaAnualizada;
	tasaEfectiva = tasaAnualizada;
	anualidad = (1-Math.pow(1+tasaPeriodo,-numeroDePagos))/tasaPeriodo;
	montoCheque=monto;

	if(Double.isNaN(anualidad)){
		intereses = 0;
	}else if(anualidad >0 ){
		intereses = (montoCheque + comision)*(1-anualidad/numeroDePagos)*(numeroDePagos/anualidad);
	}else{
		intereses = 0;
	}
	adeudo = montoCheque + intereses + comision;
	pagos = adeudo / numeroDePagos;
}

else if("Monto por préstamo por anticipado".equals(sis.neg.NegConstantes.mecanicaIntereses[Integer.parseInt((String) parametros.get("34"))])){
	montoCheque=monto-intereses;
	adeudo = montoCheque + intereses + comision;
	pagos = adeudo / numeroDePagos;
	tasaEfectiva = intereses / monto;
	tasaPeriodo = Math.pow(1+tasaEfectiva,1/numeroDePagos)-1;
	tasaAnualizada = Math.pow(1+tasaPeriodo,NegPrestamosConLog.numeroPeriodos(periodicidad))-1;
}

else if("Tasa fija sobre saldos insolutos".equals(sis.neg.NegConstantes.mecanicaIntereses[Integer.parseInt((String) parametros.get("34"))])
        || "Tasa fija por préstamo sobre saldos insolutos".equals(sis.neg.NegConstantes.mecanicaIntereses[Integer.parseInt((String) parametros.get("34"))]) ){
	if("Tasa fija sobre saldos insolutos".equals(sis.neg.NegConstantes.mecanicaIntereses[Integer.parseInt((String) parametros.get("34"))])){
	
                tasaAnualizada = tasaGrabada;

        }else if("Tasa fija por préstamo sobre saldos insolutos".equals(sis.neg.NegConstantes.mecanicaIntereses[Integer.parseInt((String) parametros.get("34"))])){
                tasaAnualizada = tasa;
	}

    double nuevaVariable = 0;
    double nuevaAnualidad = 0;
    
    if(((String)parametros.get("177")).equals("Si")){
        //nuevaVariable = 0.03;NUEVO
        //parametros
        nuevaVariable = Double.parseDouble((String)parametros.get("8"))/100.0;
        //System.out.println("nuevaVariable: " + nuevaVariable);
        nuevaAnualidad = (monto + comision) *  (((Math.pow((1.0+nuevaVariable),numeroDePagos))*nuevaVariable)/((Math.pow((1.0+nuevaVariable),numeroDePagos))-1.0));
    }else{
        nuevaVariable = (Math.pow((1.0+tasa),(sis.neg.HerramientasVarias.obtenerDiasPeriodo(periodicidad,diasPorAnio)/diasPorAnio)))-1.0;
        nuevaAnualidad = (monto + comision) *  (((Math.pow((1.0+nuevaVariable),numeroDePagos))*nuevaVariable)/((Math.pow((1.0+nuevaVariable),numeroDePagos))-1.0));
    }

    //System.out.println("nuevaVariable: " + nuevaVariable);
    //System.out.println("nuevaAnualidad: " + nuevaAnualidad);

    anualidad = nuevaAnualidad;
    tasa = nuevaVariable;
	montoCheque = monto;

    if(Double.isNaN(anualidad)){
		intereses = 0;
	}else if(anualidad >0 ){
		intereses = (montoCheque + comision)*(1-anualidad/numeroDePagos)*(numeroDePagos/anualidad);
        //System.out.println("intereses: " + intereses);
	}else{
		intereses = 0;
	}

	adeudo = monto;
	pagos = anualidad;
}

else if("Tasa variable sobre saldos insolutos".equals(sis.neg.NegConstantes.mecanicaIntereses[Integer.parseInt((String) parametros.get("34"))])){
	interesAnualizado =  new sis.ejb.AccesoEJB().inicializaEjbIntereses().traerUltimoMontoIntereses(idGrupo,plan);

	tasaAnualizada = interesAnualizado + (tasa);
	tasaPeriodo = Math.pow(1+tasaAnualizada,1/NegPrestamosConLog.numeroPeriodos(periodicidad))-1;
	anualidad = (1-Math.pow(1+tasaPeriodo,-numeroDePagos))/tasaPeriodo;

	montoCheque = monto;

	if(Double.isNaN(anualidad)){
		intereses = 0;
	}else if(anualidad >0 ){
		intereses = (montoCheque + comision)*(1-anualidad/numeroDePagos)*(numeroDePagos/anualidad);
	}else{
		intereses = 0;
	}
	adeudo = montoCheque + comision;

	if(Double.isNaN(anualidad)){
		pagos = adeudo/numeroDePagos;
	}else{
		pagos = adeudo/anualidad;
	}
}

else if("Tasa fija por anticipado sobre saldos insolutos".equals(sis.neg.NegConstantes.mecanicaIntereses[Integer.parseInt((String) parametros.get("34"))])){

	tasaAnualizada = tasaGrabada;
	tasaPeriodo = Math.pow(1+tasaAnualizada,1/NegPrestamosConLog.numeroPeriodos(periodicidad))-1;
	tasaEfectiva = Math.pow(1+tasaAnualizada,((double)diasPrestamo)/diasPorAnio)-1;
	anualidad = (1-Math.pow(1+tasaPeriodo,-numeroDePagos))/tasaPeriodo;

	montoCheque = monto;

	adeudo = montoCheque + comision;

	if(Double.isNaN(anualidad)){
		pagos = adeudo/numeroDePagos;
	}else{
		pagos = adeudo/anualidad;
	}

}
anterior=adeudo+comision;
pagoACapital= pagos;

for(i=0;i<crono.size();i++){
	if("Tasa fija sobre saldos insolutos".equals(sis.neg.NegConstantes.mecanicaIntereses[Integer.parseInt((String) parametros.get("34"))]) || "Tasa fija por préstamo sobre saldos insolutos".equals(sis.neg.NegConstantes.mecanicaIntereses[Integer.parseInt((String) parametros.get("34"))])){
		String[] renglonCrono = (String[])(crono.elementAt(i));
		pagoDeIntereses=(tasa) *anterior;
		pagoTotal=pagos;
		pagoACapital=pagoTotal-pagoDeIntereses;

        System.out.println("pagoTotal " + pagoTotal);

		saldoInsoluto=anterior-pagoACapital;
		anterior=saldoInsoluto;

		renglonCrono[3]=""+pagoTotal;
		renglonCrono[4]=""+pagoACapital;
		renglonCrono[5]=""+pagoDeIntereses;
		renglonCrono[6]=""+((saldoInsoluto < 0.0000000 & saldoInsoluto > -0.1)?0.0:saldoInsoluto);
	} else if("Tasa fija por anticipado".equals(sis.neg.NegConstantes.mecanicaIntereses[Integer.parseInt((String) parametros.get("34"))]) || "Monto por préstamo por anticipado".equals(sis.neg.NegConstantes.mecanicaIntereses[Integer.parseInt((String) parametros.get("34"))]) || "Tasa fija por préstamo por anticipado".equals(sis.neg.NegConstantes.mecanicaIntereses[Integer.parseInt((String) parametros.get("34"))]) || "Tasa variable por anticipado".equals(sis.neg.NegConstantes.mecanicaIntereses[Integer.parseInt((String) parametros.get("34"))])){

		String[] renglonCrono = (String[])(crono.elementAt(i));
		pagoTotal=pagos;
		pagoDeIntereses=0;
		pagoACapital=pagoTotal-pagoDeIntereses;
		saldoInsoluto=anterior-pagoTotal;
		anterior=saldoInsoluto;
		renglonCrono[3]=""+(montoCheque+comision+intereses);
		renglonCrono[4]=""+(montoCheque+comision+intereses);
		renglonCrono[5]=""+intereses;
		renglonCrono[6]=""+(((montoCheque+comision+intereses) < 0.0000000 & (montoCheque+comision+intereses) > -0.1)?0.0:(montoCheque+comision+intereses));
	} else if( "Tasa variable sobre saldos insolutos".equals(sis.neg.NegConstantes.mecanicaIntereses[Integer.parseInt((String) parametros.get("34"))])){
		String[] renglonCrono = (String[])(crono.elementAt(i));

		pagoDeIntereses=tasaPeriodo*anterior;
		pagoTotal=pagos;
		pagoACapital=pagoTotal-pagoDeIntereses;
		saldoInsoluto=anterior-pagoACapital;
		anterior=saldoInsoluto;
		renglonCrono[3]=""+pagoTotal;
		renglonCrono[4]=""+pagoACapital;
		renglonCrono[5]=""+pagoDeIntereses;
		renglonCrono[6]=""+((saldoInsoluto < 0.0000000 & saldoInsoluto > -0.1)?0.0:saldoInsoluto);
	} else if("Tasa fija por anticipado sobre saldos insolutos".equals(sis.neg.NegConstantes.mecanicaIntereses[Integer.parseInt((String) parametros.get("34"))])){
		String[] renglonCrono = (String[])(crono.elementAt(i));

		pagoDeIntereses=tasaPeriodo*anterior;
		pagoTotal=pagos;
		pagoACapital=pagoTotal-pagoDeIntereses;
		saldoInsoluto=anterior-pagoACapital;
		anterior=saldoInsoluto;
		pagoDeInteresesT +=pagoDeIntereses;
		renglonCrono[3]=""+pagoTotal;
		renglonCrono[4]=""+pagoACapital;
		renglonCrono[5]=""+pagoDeIntereses;
		renglonCrono[6]=""+((saldoInsoluto < 0.0000000 & saldoInsoluto > -0.1)?0.0:saldoInsoluto);
	}
}

if("Tasa fija por anticipado sobre saldos insolutos".equals(sis.neg.NegConstantes.mecanicaIntereses[Integer.parseInt((String) parametros.get("34"))])){
	intereses = pagoDeInteresesT;
}
        resultado.put("crono", crono);
        resultado.put("tasaAnualizada", ""+tasaAnualizada);
        resultado.put("montoCheque", ""+montoCheque);
        resultado.put("adeudo", ""+adeudo);
        resultado.put("diasPrestamo", ""+diasPrestamo);
        return resultado;

    }


    public Hashtable obtenerCronogramaAnticipado(java.util.Date fechaSolicitud, int numeroDePagos, String periodicidad, long fechaValidaAportacion,Hashtable parametros , double tasa, double monto, double comision, int idGrupo, String plan) throws SQLException, NamingException, RemoteException{

            //System.out.println("fechaA: " + fechaSolicitud);
            //System.out.println("numPagosA: " + numeroDePagos);
            //System.out.println("periodicidadA: " + periodicidad);
            //System.out.println("fechaValidaAportacionA: " + fechaValidaAportacion);
            //System.out.println("objPrestamo.getTasaA(): " + tasa);
            //System.out.println("objPrestamo.getMontoA(): " + monto);


        Hashtable resultado = new Hashtable();
        Vector crono=new Vector();

        double diasPorAnio = Double.parseDouble((String)parametros.get("181"));

        int i=1;
        int diasPrestamo= 0;
        double intereses = 0, anualidad = 0 , pagoDeInteresesT = 0;
        HerramientasVarias herramientasVarias = new HerramientasVarias();
        double tasaGrabada = herramientasVarias.convierteTasa((Double.parseDouble((String) parametros.get("8")) / 100),periodicidad);

        
        long maximaPrestamos = Long.parseLong((String)parametros.get("2"));

            while(fechaSolicitud.getTime()<=maximaPrestamos&&i<numeroDePagos+1){
	String[] renglonCrono=new String[7];
	java.util.Date f= HerramientasFecha.obtenSiguienteFechaCronograma(fechaSolicitud,periodicidad,(String)parametros.get("47"));
	//TODOTODO
        if(HerramientasFecha.pruebaMayor(f,new java.util.Date(maximaPrestamos))) break;
	renglonCrono[0]=""+f.getTime();
	renglonCrono[1]=""+(int)sis.neg.HerramientasVarias.obtenerDiasPeriodo(periodicidad, diasPorAnio) ;
	renglonCrono[2]=""+i;
	crono.add(renglonCrono);
	fechaSolicitud=f;
	i++;
    diasPrestamo += Integer.parseInt(renglonCrono[1]);
}
String[] t1 = (String[])(crono.elementAt(0));
t1 = (String[])(crono.elementAt(crono.size()-1));


double montoCheque=0,adeudo=0,pagos=0,tasaEfectiva=0,tasaPeriodo=0,tasaAnualizada=0,pagoTotal=0,anterior=0,pagoDeIntereses=0,pagoACapital=0,saldoInsoluto=0, tasaPrestamo=0;
double interesAnualizado=0;


anterior=monto;
pagoACapital= pagos;

for(i=0;i<crono.size();i++){
		String[] renglonCrono = (String[])(crono.elementAt(i));
		pagoDeIntereses=(tasa);
		pagoTotal=monto/numeroDePagos + tasa/numeroDePagos;
		pagoACapital=pagoTotal-pagoDeIntereses;


		saldoInsoluto=anterior - monto/numeroDePagos;
		anterior=saldoInsoluto;

		renglonCrono[3]=""+pagoTotal;
		renglonCrono[4]=""+monto/numeroDePagos;
		renglonCrono[5]=""+tasa/numeroDePagos;
		renglonCrono[6]=""+((saldoInsoluto < 0.0000000 & saldoInsoluto > -0.1)?0.0:saldoInsoluto);

}

        resultado.put("crono", crono);
        resultado.put("tasaAnualizada", ""+tasaAnualizada);
        resultado.put("montoCheque", ""+montoCheque);
        resultado.put("adeudo", ""+adeudo);
        resultado.put("diasPrestamo", ""+diasPrestamo);
        return resultado;

    }

    public int numeroDeDiasParaIntereses(long fecha, ObjFechasMancera objFechasMancera){
        int dias = 0;
        
        fecha = sis.neg.HerramientasFecha.obtenFinDia(fecha);
        
        int diasACalcular [] = objFechasMancera.getDiasACalcularActual();        
        long fechas[] = objFechasMancera.getFechasManceraActual();
        
        for(int i=0; i<fechas.length; i++){
                        
            try{
                
                if(fecha == fechas[i]){
                    dias = diasACalcular[i];
                    break;
                }else if((fecha > fechas[i]) & (fecha<fechas[i+1])){
                    dias = diasACalcular[i];
                    break;
                }
            }catch(Exception e){
                dias = diasACalcular[i];
            }
        }
        
        return dias;
    }
    
    public long siguienteQuicenaMancera(long fecha, ObjFechasMancera objFechasMancera){
        long siguienteFecha = 0;
        
        fecha = sis.neg.HerramientasFecha.obtenFinDia(fecha);
        
        long fechas[] = objFechasMancera.getFechasManceraActual();
        
        for(int i=0; i<fechas.length; i++){
                        
            try{
                //ACTUALIZAR CALENDARIO EY
                //Se especifica la 1a quincena de Enero
                if(fecha <= fechas[0] ){
                    if(fecha <= objFechasMancera.getFechaInicialMancera()){
                        siguienteFecha = fechas[i];
                        break;
                    }else{
                        siguienteFecha = fechas[i+1];
                        break;
                    }
                }else if((fecha >= fechas[i]) & (fecha<=fechas[i+1])){
                    siguienteFecha = fechas[i+2];
                    break;
                }
            }catch(Exception e){
                siguienteFecha = fechas[i];
            }
        }
        
        return siguienteFecha;
    }
    
    public long siguienteQuicenaManceraReporte(long fecha, ObjFechasMancera objFechasMancera){
        long siguienteFecha = 0;
        
        fecha = sis.neg.HerramientasFecha.obtenFinDia(fecha);
        
        long fechas[] = objFechasMancera.getFechasManceraActual();
        
        for(int i=0; i<fechas.length; i++){
                        
            try{
                
                if(fecha == fechas[i]){
                    siguienteFecha = fechas[i];
                    break;
                }else if(fecha <= fechas[0] ){
                    //ACTUALIZAR CALENDARIO EY
                    //Se especifica la 1a quincena de Enero
                    if(fecha <= objFechasMancera.getFechaInicialMancera()){
                        siguienteFecha = fechas[i];
                        break;
                    }else{
                        siguienteFecha = fechas[i];
                        break;
                    }
                }else if((fecha > fechas[i]) & (fecha<fechas[i+1])){
                    siguienteFecha = fechas[i+1];
                    break;
                }
            }catch(Exception e){
                siguienteFecha = fechas[i];
            }
        }
        
        return siguienteFecha;
    }
        
    public int getQuincenaPagoActualMancera(long fechaSolicitud, long fechaReferencia, ObjFechasMancera objFechasMancera){
        int contadorPagos = 0;
        
        long fechas[] = objFechasMancera.getFechasManceraActual();
        
        for(int i=0; i<fechas.length; i++){
            if(fechas[i] == fechaReferencia){
                break;
            }
            
            if(fechaSolicitud <= fechas[i]){
                contadorPagos ++;
            }

        }
        contadorPagos++;
        
        return contadorPagos;
    }
    
    public int indiceInicialPrestamoTabla(long fecha, ObjFechasMancera objFechasMancera){
        int indice = 0;
        
        fecha = sis.neg.HerramientasFecha.obtenFinDia(fecha);
        
        int diasACalcular [] = objFechasMancera.getDiasACalcularActual();        
        long fechas[] = objFechasMancera.getFechasManceraActual();
        
        try{
        //ACTUALIZAR CALENDARIO EY
        //EY Mancera
        // 13/01/2018 - Aqui va la fecha de la 1a quincena de Enero (Fin de dia)
        if((fecha <= objFechasMancera.getFechaInicialMancera())){
            indice = 0;
        // 31/01/2018 - Aqui va la fecha de la 2a quincena de Enero (Fin de dia)
        }else if(fecha < objFechasMancera.getFechasManceraActual()[0]){
            indice = 1;
        }else{

        
        for(int i=0; i<fechas.length; i++){
            try{
                if((fecha > fechas[i]) & (fecha<=fechas[i+1])){
                    indice = i+2;
                    break;
                }
            }catch(Exception e){
                indice = i;
            }
        }
        }
        }catch(Exception e){
            indice = 0;
        }
        
        return indice;
    }

}
