package sis.neg;

import java.util.*;
import java.math.*;
import java.rmi.RemoteException;
import javax.naming.NamingException;
import java.sql.SQLException;

public class NegCalculadora {
	public NegCalculadora() {
	}

	public Hashtable obtenInfoPrestamo(double salarioBruto, double salarioNeto,double montoAhorrado, double prestamoSolicitado, int idGrupo,String plan) throws RemoteException,
		NamingException, SQLException {
		Hashtable resultado = new Hashtable();
		Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(idGrupo);

		double variableRespectoA = 0.0;
		double maximoAPrestar = salarioNeto + montoAhorrado;
//		System.out.println("maximoAPrestar: " + maximoAPrestar);

//	System.out.println("salarioBruto: " + salarioBruto);
//	System.out.println("salarioNeto: " + salarioNeto);
//	System.out.println("montoAhorrado: " + montoAhorrado);
//	System.out.println("prestamoSolicitado: " + prestamoSolicitado);


		if(((String)parametros.get("64")).equals("0")){
			variableRespectoA = salarioNeto;
		}else{
			variableRespectoA = salarioBruto;
		}
//		System.out.println("variableRespectoA: " + variableRespectoA);

		double descuentoMaximo = (variableRespectoA * (Double.parseDouble((String)parametros.get("63"))/100) );
//		System.out.println("descuentoMaximo: " + descuentoMaximo);

		int cantidadAportacionesRestantes = HerramientasFecha.obtenNumeroDeAportacionesRestantes(new Date(),new java.util.Date(Long.parseLong((String)parametros.get("2"))),(String)parametros.get("5"));
//		System.out.println("cantidadAportacionesRestantes: " + cantidadAportacionesRestantes);

		double maximoPermitido = Math.min(prestamoSolicitado,maximoAPrestar);
//		System.out.println("maximoPermitido: " + maximoPermitido);

		double pagosDe = maximoPermitido / cantidadAportacionesRestantes;
//		System.out.println("pagosDe: " + pagosDe);

		resultado.put("maximoPermitido",""+maximoPermitido);
		resultado.put("numeroPagos",""+cantidadAportacionesRestantes);
		resultado.put("pagosDe",""+pagosDe);

		return resultado;
	}
}
