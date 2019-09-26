package sis.neg;

import sis.ejb.*;
import java.rmi.RemoteException;
import javax.naming.NamingException;
import java.sql.SQLException;

public class NegUnificar {
	public NegUnificar() {
	}

	public boolean eliminarInformacionParticipante(int idCuenta, int idParticipante) throws
		RemoteException, NamingException, SQLException {
		boolean valida = false;
		new sis.ejb.AccesoEJB().inicializaEjbPrestamos().eliminarPrestamo(idCuenta);
		new sis.ejb.AccesoEJB().inicializaEjbDigitoVerificador().eliminaDigitoVerificador(idCuenta);
		new sis.ejb.AccesoEJB().inicializaEjbCuentas().eliminaCuenta(idCuenta);
		new sis.ejb.AccesoEJB().inicializaEjbParticipantes().eliminaParticipante(idParticipante);

		//Faltan Beneficiarios NOTA
		return valida;
	}
}
