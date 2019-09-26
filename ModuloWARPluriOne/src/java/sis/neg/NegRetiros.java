package sis.neg;

import sis.dat.*;
import java.util.*;
import sis.obj.*;
import java.sql.*;
import java.io.*;
import sis.mbd.MbdMovimientos;
import sis.mbd.MbdCuentas;
import java.rmi.RemoteException;
import javax.naming.NamingException;

public class NegRetiros {
	public NegRetiros() {
	}


	public Vector retiroPorCSV(int idGrupo, String path, String plan) throws SQLException {
		Vector elementoRetiro = HerramientasArchivo.obtenElementosArchivoRetiro(path);
		Vector v = new Vector();
		try {
			for (int i = 0; i < elementoRetiro.size(); i++) {
				DatRetiro datRetiro = (DatRetiro) elementoRetiro.elementAt(i);
				ObjRetiro objRetiro = new ObjRetiro();
				objRetiro.setIdGrupo(idGrupo);
				objRetiro.setClaveParticipante(datRetiro.getIdParticipante());
				objRetiro.setFecha(HerramientasFecha.convierteCadenaCortaALong(datRetiro.getFecha()));
				objRetiro.setMontoE(datRetiro.getMontoEmpresa());
				objRetiro.setMontoP(datRetiro.getMontoParticipante());
				objRetiro.setMontoPVol(datRetiro.getMontoParticipanteVoluntaria());
				objRetiro.setMontoPExc(datRetiro.getMontoPagoExcedido());
				objRetiro.setMontoExtraordinaria(datRetiro.getMontoExtraordinaria());
                                
                                objRetiro.setMontoIntEmpresa(datRetiro.getMontoIntEmpresa());
                                objRetiro.setMontoIntEmpleado(datRetiro.getMontoIntEmpleado());
                                objRetiro.setMontoIntEmpleadoVol(datRetiro.getMontoIntEmpleadoVol());
                                objRetiro.setMontoIntPagoExcedido(datRetiro.getMontoIntPagoExcedido());
                                objRetiro.setMontoIntRecXPres(datRetiro.getMontoIntRecXPres());
                                objRetiro.setMontoIntRecXLiq(datRetiro.getMontoIntRecXLiq());
                                objRetiro.setMontoPremioAlAhorro(datRetiro.getMontoPremioAlAhorro());
                                
				v.addElement(objRetiro);
			}

		} catch (Exception e) {
			e.printStackTrace();
		}
		return v;

	}

	public void sobreEscribeArchivoRetiros(String nombreArchivo, Vector v) throws IOException
	{
		File f = new File(nombreArchivo);
		FileWriter fw = new FileWriter(f);
		PrintWriter pw = new PrintWriter(fw);
		for(int i=0; i < v.size(); i++)
		{
			ObjRetiro objRetiro = (ObjRetiro)v.elementAt(i);
			java.util.Date d = new java.util.Date(objRetiro.getFecha());
			String fecha = HerramientasFecha.fechaDiaMesAnio(d);
			pw.print(objRetiro.getClaveParticipante()+",");
			pw.print(fecha+",");
			pw.print(objRetiro.getMontoE()+",");
			pw.print(objRetiro.getMontoP()+",");
			pw.print(objRetiro.getMontoPVol()+",");
			pw.println(objRetiro.getMontoPExc());
		}
		pw.flush();
	}
public ObjValidaRetiro validaDiasCalendario(int idGrupo,int idParticipante,String plan,long fechaInicio)throws IOException, RemoteException, NamingException, SQLException {
	ObjValidaRetiro objValidaRetiro=new ObjValidaRetiro();
	objValidaRetiro.montoEmpresa=false;//si hay monto por la empresa
	objValidaRetiro.montoEmpleado=false;//si participante ha hecho movimientos
	objValidaRetiro.montoPExc=false;//si hay monto pago exedido
	objValidaRetiro.montoEmpleadoVoluntaria=false;//si hay aportacion voluntaria
	objValidaRetiro.montoExtraordinaria=false;//si hay estraordinaria
	int idCuenta=new sis.ejb.AccesoEJB().inicializaEjbCuentas().obtieneIdCuenta(idParticipante,plan);
	//int tipoMovimiento[]=new int[]{1001,1002,1003,1026};
	int tipoMovimiento[]=new int[]{1016,1017,1023,1029,1024};
	int numMovimientos=0;
	String	num = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenParametroComercial(idGrupo,31);
	int diasMenos = Integer.parseInt(new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenParametroComercial(idGrupo,90))-1;
	int numMovientosValidos=Integer.parseInt(num);
	long fechaDia=HerramientasFecha.obtenFinDia(fechaInicio);
	long fechaNumDiasMenos=HerramientasFecha.obtenInicioDia((HerramientasFecha.adicionaDiasAFecha(new java.util.Date(fechaDia),-diasMenos)).getTime());

        sis.ejb.EjbMovimientosRemote emr = new sis.ejb.AccesoEJB().inicializaEjbMovimientos();
        
        ObjSaldosMovimientosFA osmFAresultados = (ObjSaldosMovimientosFA)emr.obtenCantidadDeVecesOcurridoMovimientoFA(idCuenta,fechaNumDiasMenos,fechaDia);
        objValidaRetiro = verificaCantidad(osmFAresultados, numMovientosValidos);
        
	return objValidaRetiro;
}

    public ObjValidaRetiro validaAnioCalendario(int idGrupo,int idParticipante,String plan)throws IOException, RemoteException, NamingException, SQLException {
        
        ObjValidaRetiro objValidaRetiro=new ObjValidaRetiro();
	objValidaRetiro.montoEmpresa=false;//si hay monto por la empresa
	objValidaRetiro.montoEmpleado=false;//si participante ha hecho movimientos
	objValidaRetiro.montoPExc=false;//si hay monto pago exedido
	objValidaRetiro.montoEmpleadoVoluntaria=false;//si hay aportacion voluntaria
	objValidaRetiro.montoExtraordinaria=false;//si hay estraordinaria
	objValidaRetiro.montoIntEmpresa=false;
        objValidaRetiro.montoIntEmpleado=false;
        objValidaRetiro.montoIntEmpleadoVol=false;
        objValidaRetiro.montoIntPagoExcedido=false;
        objValidaRetiro.montoIntRecXPres=false;
        objValidaRetiro.montoIntRecXLiq=false;
        objValidaRetiro.montoPremioAlAhorro=false;
                
        int idCuenta=new sis.ejb.AccesoEJB().inicializaEjbCuentas().obtieneIdCuenta(idParticipante,plan);
	int tipoMovimiento[]=new int[]{1016,1017,1023,1029,1024,1035,1036,1037,1038,1039,1040,1041};
	int numMovimientos=0;
	int anio=HerramientasFecha.obtenAnio(new java.util.Date().getTime());
	Calendar inicio = new GregorianCalendar();
	inicio.set(anio,Calendar.JANUARY,1);
	Calendar fin = new GregorianCalendar();
	fin.set(anio,Calendar.DECEMBER,31);
	int numMovientosValidos=0;
	
        long fechaInicioAnio=HerramientasFecha.obtenInicioDia(inicio.getTimeInMillis());
	long fechaFinAnio=HerramientasFecha.obtenFinDia(fin.getTimeInMillis());
	String	num=new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenParametroComercial(idGrupo,31);
	
        if(num.equals("Sin Limite")){
		numMovientosValidos=1000;
	}else{
            numMovientosValidos=Integer.parseInt(num);
        }
        
        sis.ejb.EjbMovimientosRemote emr = new sis.ejb.AccesoEJB().inicializaEjbMovimientos();
        
        ObjSaldosMovimientosFA osmFAresultados = (ObjSaldosMovimientosFA)emr.obtenCantidadDeVecesOcurridoMovimientoFA(idCuenta,0,9999999999999L);
        
        objValidaRetiro = verificaCantidad(osmFAresultados, numMovientosValidos);
	return objValidaRetiro;
    }

    public ObjValidaRetiro validaMesCalendario(int idParticipante, long fecha, int idGrupo, String plan) throws
	RemoteException, NamingException, SQLException {

        ObjValidaRetiro objValidaRetiro = new ObjValidaRetiro();
	Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(idGrupo);
	int numMovientosValidos = Integer.parseInt((String)parametros.get("31"));
        
	long fechaInicioMes	= HerramientasFecha.obtenInicioDia((HerramientasFecha.obtenPrimerDiaMes(new java.util.Date(fecha))).getTime());
	long fechaFinMes	= HerramientasFecha.obtenFinDia((HerramientasFecha.obtenUltimoDiaMes(new java.util.Date(fecha))).getTime());

	int idCuenta = new sis.ejb.AccesoEJB().inicializaEjbCuentas().obtieneIdCuenta(idParticipante,plan);
        
        sis.ejb.EjbMovimientosRemote emr = new sis.ejb.AccesoEJB().inicializaEjbMovimientos();
        ObjSaldosMovimientosFA osmFAresultados = (ObjSaldosMovimientosFA)emr.obtenCantidadDeVecesOcurridoMovimientoFA(idCuenta,fechaInicioMes,fechaFinMes);
        
        objValidaRetiro = verificaCantidad(osmFAresultados, numMovientosValidos);
        return objValidaRetiro;
    }

    public ObjValidaRetiro verificaCantidad(ObjSaldosMovimientosFA osmFAresultados, int numMovientosValidos){
        ObjValidaRetiro objValidaRetiro = new ObjValidaRetiro();
        
        if(((int)osmFAresultados.retiroEmpresa)<=numMovientosValidos){
            objValidaRetiro.montoEmpresa=true;
	}
        
        if(((int)osmFAresultados.retiroParticipante)<=numMovientosValidos){
            objValidaRetiro.montoEmpleado=true;
	}
            
        if(((int)osmFAresultados.retiroParticipanteVol)<=numMovientosValidos){
            objValidaRetiro.montoEmpleadoVoluntaria=true;
	}
        
        if(((int)osmFAresultados.retiroExtraordinarias)<=numMovientosValidos){
            objValidaRetiro.montoExtraordinaria=true;
	}
        
        if(((int)osmFAresultados.retiroPagoExcedido)<=numMovientosValidos){
            objValidaRetiro.montoPExc=true;
	}
        
        if(((int)osmFAresultados.retiroIntEmpresa)<=numMovientosValidos){
            objValidaRetiro.montoIntEmpresa=true;
	}
        
        if(((int)osmFAresultados.retiroIntEmpleado)<=numMovientosValidos){
            objValidaRetiro.montoIntEmpleado=true;
	}
        
        if(((int)osmFAresultados.retiroIntEmpleadoVol)<=numMovientosValidos){
            objValidaRetiro.montoIntEmpleadoVol=true;
	}
        
        if(((int)osmFAresultados.retiroIntPagoExcedido)<=numMovientosValidos){
            objValidaRetiro.montoIntPagoExcedido=true;
	}
        
        if(((int)osmFAresultados.retiroIntRecXPres)<=numMovientosValidos){
            objValidaRetiro.montoIntRecXPres=true;
	}
        
        if(((int)osmFAresultados.retiroIntRecXLiq)<=numMovientosValidos){
            objValidaRetiro.montoIntRecXLiq=true;
	}
        
        if(((int)osmFAresultados.retiroPremioAlAhorro )<=numMovientosValidos){
            objValidaRetiro.montoPremioAlAhorro=true;
	}

	return objValidaRetiro;
        
    }
    
}
