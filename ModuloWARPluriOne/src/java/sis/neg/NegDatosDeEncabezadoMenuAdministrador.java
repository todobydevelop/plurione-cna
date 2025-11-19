package sis.neg;

import sis.obj.*;
import sis.dat.*;
import java.util.Hashtable;

import javax.servlet.http.HttpSession;

public class NegDatosDeEncabezadoMenuAdministrador {
	public NegDatosDeEncabezadoMenuAdministrador() {}


    public void actualizaDatos(ObjGrupo objGrupo,int actualizar,String plan,ObjUsuario objUsuario, HttpSession session){
        try{

            double totales = 0;
            int numeroDepositosExtraordinarios = 0;
            int numRetiros = 0;

            sis.ejb.EjbParametrosRemote epR         = new sis.ejb.AccesoEJB().inicializaEjbParametros();
            sis.ejb.EjbRetirosRemote erR            = new sis.ejb.AccesoEJB().inicializaEjbRetiros();
            sis.ejb.EjbPrestamosRemote epresR       = new sis.ejb.AccesoEJB().inicializaEjbPrestamos();
            sis.ejb.EjbParticipantesRemote epartiR  = new sis.ejb.AccesoEJB().inicializaEjbParticipantes();
            sis.ejb.EjbMovimientosRemote emovR      = new sis.ejb.AccesoEJB().inicializaEjbMovimientos();
            sis.ejb.EjbCuentasRemote rcr            = new sis.ejb.AccesoEJB().inicializaEjbCuentas();

            Hashtable parametros            = epR.obtenerParametrosDeGrupo(objGrupo.getIdGrupo());
            int numeroPrestmos              = epresR.numeroPrestmosEnInternet(objGrupo.getIdGrupo());
            int numeroParticipantes         = epartiR.numeroParticipantesActivos(objGrupo.getIdGrupo(), plan);
            String fechaUltimaOperacion     = (String)session.getAttribute("fechaUltimaOperacion");
            System.out.println("fechaUltimaOperacionActual");
            long init=System.currentTimeMillis();
            long fechaUltimaOperacionActual =  emovR.fechaDeUltimoMovimientoPorEmpresaPorPlan(objGrupo.getIdGrupo(),plan);
            System.out.println("fechaUltimaOperacionActual;;"+(System.currentTimeMillis()-init));
            System.out.println("OK1");
            if(((String)parametros.get("217")).equals("Si")){
                numRetiros = erR.getNumSolicitudesGrupoEstatus(objGrupo.getIdGrupo(), 1);
            }
            System.out.println("OK1");
            if(actualizar ==1 || fechaUltimaOperacion == null || (fechaUltimaOperacion != null && !fechaUltimaOperacion.equals("" + fechaUltimaOperacionActual))){
System.out.println("OK2");
                double cuentaVirtual                        = 0;
		double interesesPorRepartirAlFinalDeFondo   = 0;
		double premioAlAhorro                       = 0;
                double interesescuentaVirtual               = 0;
		double fondoDeContingencia                  = 0;
                double interesesfondoDeContingencia         = 0;

                Hashtable saldosCuentaEmpresa = rcr.obtenerSaldosCuentasEmpresa(objGrupo.getIdGrupo());
System.out.println("OK3");
                if((ObjCuentaEmpresa)saldosCuentaEmpresa.get("1") != null){
                    cuentaVirtual = ((ObjCuentaEmpresa)saldosCuentaEmpresa.get("1")).getMonto();
                }
                if((ObjCuentaEmpresa)saldosCuentaEmpresa.get("2") != null){
                    interesesPorRepartirAlFinalDeFondo = ((ObjCuentaEmpresa)saldosCuentaEmpresa.get("2")).getMonto();
                }
                if((ObjCuentaEmpresa)saldosCuentaEmpresa.get("5") != null){
                    premioAlAhorro = ((ObjCuentaEmpresa)saldosCuentaEmpresa.get("5")).getMonto();
                }
                if((ObjCuentaEmpresa)saldosCuentaEmpresa.get("6") != null){
                    interesescuentaVirtual = ((ObjCuentaEmpresa)saldosCuentaEmpresa.get("6")).getMonto();
                }
                if((ObjCuentaEmpresa)saldosCuentaEmpresa.get("4") != null){
                    fondoDeContingencia = ((ObjCuentaEmpresa)saldosCuentaEmpresa.get("4")).getMonto();
                }
                if((ObjCuentaEmpresa)saldosCuentaEmpresa.get("7") != null){
                    interesesfondoDeContingencia = ((ObjCuentaEmpresa)saldosCuentaEmpresa.get("7")).getMonto();
                }
System.out.println("OK4");
		if(plan.equals("1")||plan.equals("3")||plan.equals("4")){
                    totales = emovR.obtenTotalGrupoFA(objGrupo.getIdGrupo()) + cuentaVirtual + interesesPorRepartirAlFinalDeFondo + premioAlAhorro;
                }else{
                    totales = emovR.obtenTotalGrupoPP(objGrupo.getIdGrupo()) + cuentaVirtual + interesesPorRepartirAlFinalDeFondo + premioAlAhorro + fondoDeContingencia + interesescuentaVirtual + interesesfondoDeContingencia;
                }
System.out.println("OK5");
		boolean esMultiplan = false;

		if((parametros.containsKey("59") && plan.equals("3")) | (parametros.containsKey("59") && plan.equals("4"))){
                    if((parametros.get("59").equals("3")) | (parametros.get("59").equals("4"))){
                        esMultiplan = true;
			numeroDepositosExtraordinarios = new sis.ejb.AccesoEJB().inicializaEjbFahoAportacionExtr().obtenerActivas((String)parametros.get("7")).size();
                    }System.out.println("OK6");
		}
System.out.println("OK7");
		//La cantidad de participantes disminuye en 1 si es FONAC debido a que es un participante especial que tiene
		//movimientos de Empresa

		if(((String)parametros.get("59")).equals("4")){
                    numeroParticipantes--;
		}
System.out.println("OK8");
		sis.dat.DatMenuOperaciones datMenuOperaciones = new sis.dat.DatMenuOperaciones();
		datMenuOperaciones.setNombreUsuario(objUsuario.getNombre());
		datMenuOperaciones.setNombreEmpresa(objGrupo.getNombre());
		datMenuOperaciones.setFechaInicio(HerramientasFecha.convierteLongACadenaCorta(Long.parseLong((String) parametros.get("3"))));
		datMenuOperaciones.setFechaFin(HerramientasFecha.convierteLongACadenaCorta(Long.parseLong((String) parametros.get("2"))));
		datMenuOperaciones.setDiasParaFinFondo(""+HerramientasFecha.diferenciaDeDiasEfectivos(fechaUltimaOperacionActual,Long.parseLong((String) parametros.get("2"))));
		datMenuOperaciones.setPrestamosInternet("" + numeroPrestmos);
		datMenuOperaciones.setNumeroParticipantes("" + numeroParticipantes);
		datMenuOperaciones.setSaldoTotal("" + totales);
                datMenuOperaciones.setPrestamosInternet("" + new sis.ejb.AccesoEJB().inicializaEjbPrestamos().numeroPrestmosEnInternet(objGrupo.getIdGrupo()));
                datMenuOperaciones.setRetirosSolicitados("" + numRetiros);
		datMenuOperaciones.setPlan(plan);
		datMenuOperaciones.setEsMultiplan(esMultiplan);
		datMenuOperaciones.setDepositosExtraordinarios(""+numeroDepositosExtraordinarios);
		datMenuOperaciones.setFechaActualizacion(""+HerramientasFecha.convierteLongACadenaCorta(fechaUltimaOperacionActual));
System.out.println("OK9");
		session.setAttribute("DatMenuOperaciones", datMenuOperaciones);
		session.setAttribute("fechaUltimaOperacion", "" + fechaUltimaOperacionActual);
                System.out.println("OK10");
            }
	}catch(Exception e){
            e.printStackTrace();
	}
    }

	public void reiniciarDatos(HttpSession session){
		try{
			sis.dat.DatMenuOperaciones datMenuOperaciones = new sis.dat.DatMenuOperaciones();
			session.setAttribute("DatMenuOperaciones", datMenuOperaciones);
		}catch(Exception e){
			e.printStackTrace();
		}
	}

}
