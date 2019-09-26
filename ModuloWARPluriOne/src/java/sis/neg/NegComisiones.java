package sis.neg;

import java.rmi.RemoteException;
import javax.naming.NamingException;
import java.sql.SQLException;
import java.util.*;

public class NegComisiones {
	public NegComisiones() {
	}

	public boolean aplicarComision(int idGrupo, String plan) throws RemoteException, NamingException, SQLException {
		boolean insertar = false;
		try{
		/*Se obtienen los participantes activos*/
		Vector participantes = new sis.ejb.AccesoEJB().inicializaEjbCuentas().obtieneIdentificadoresCuentaValidos(idGrupo,plan);
		//System.out.println("participantes: " + participantes.size());
		/*La comision por administracion se obtiene dividiendo el monto tecleado entre el nomero de participantes activos, se */
	//	insertar = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().insertaMovimientosACuentas(participantes,1032);
		}catch(Exception e){
			e.printStackTrace();
		}


		return insertar;
	}
}
