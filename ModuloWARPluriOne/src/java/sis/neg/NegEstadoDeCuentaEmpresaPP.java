package sis.neg;

import sis.obj.*;
import java.util.*;
import java.sql.*;

public class NegEstadoDeCuentaEmpresaPP {
	public NegEstadoDeCuentaEmpresaPP() {
	}

	public Hashtable obtenMontoSaldoPorPeriodoEspecifico(long fechaInicio, long fechaFin, Vector idCuentas) throws SQLException {
		Vector totalesPorPeriodo = new Vector();
        Hashtable resultado = new Hashtable();

        ObjSaldosMovimientosPP objSaldosMovimientosPP;
        ObjSaldosMovimientosPP objSaldosMovimientosPPResultado;

		Double monto = null;

        double apoEmprBasica = 0;
        double apoEmprAdicional = 0;
        double apoEmplBasica = 0;
        double apoEmplAdicional = 0;
        double apoEmplComplementaria = 0;
        double intApoEmprBasica = 0;
        double intApoEmprAdicional = 0;
        double intApoEmplBasica = 0;
        double intApoEmplAdicional = 0;
        double intApoEmplComplementaria = 0;

		try {

			totalesPorPeriodo = new sis.ejb.AccesoEJB().inicializaEjbEstadoDeCuentaCliente().obtenMontosPorPeriodoEspecificoPP(fechaInicio, fechaFin, idCuentas);

			for (int i = 0; i < totalesPorPeriodo.size(); i++) {
                objSaldosMovimientosPP = (ObjSaldosMovimientosPP)totalesPorPeriodo.elementAt(i);


                apoEmprBasica += objSaldosMovimientosPP.apoEmprBas;
                apoEmprAdicional += objSaldosMovimientosPP.apoEmprAdi;
                apoEmplBasica += objSaldosMovimientosPP.apoEmplBas;
                apoEmplAdicional += objSaldosMovimientosPP.apoEmplAdi;
                apoEmplComplementaria += objSaldosMovimientosPP.apoEmplCom;
                intApoEmprBasica += objSaldosMovimientosPP.intApoEmprBas;
                intApoEmprAdicional += objSaldosMovimientosPP.intApoEmprAdi;
                intApoEmplBasica += objSaldosMovimientosPP.intApoEmplBas;
                intApoEmplAdicional += objSaldosMovimientosPP.intApoEmplAdi;
                intApoEmplComplementaria += objSaldosMovimientosPP.intApoEmplCom;

			}

            objSaldosMovimientosPPResultado = new ObjSaldosMovimientosPP();
            objSaldosMovimientosPPResultado.apoEmprBas = apoEmprBasica;
            objSaldosMovimientosPPResultado.apoEmprAdi = apoEmprAdicional;
            objSaldosMovimientosPPResultado.apoEmplBas = apoEmplBasica;
            objSaldosMovimientosPPResultado.apoEmplAdi = apoEmplAdicional;
            objSaldosMovimientosPPResultado.apoEmplCom = apoEmplComplementaria;
            objSaldosMovimientosPPResultado.intApoEmprBas = intApoEmprBasica;
            objSaldosMovimientosPPResultado.intApoEmprAdi = intApoEmprAdicional;
            objSaldosMovimientosPPResultado.intApoEmplBas = intApoEmplBasica;
            objSaldosMovimientosPPResultado.intApoEmplAdi = intApoEmplAdicional;
            objSaldosMovimientosPPResultado.intApoEmplCom = intApoEmplComplementaria;

			monto = new Double( apoEmprBasica + apoEmprAdicional + apoEmplBasica + apoEmplAdicional + apoEmplComplementaria +
                    intApoEmprBasica + intApoEmprAdicional + intApoEmplBasica + intApoEmplAdicional + intApoEmplComplementaria );

            resultado.put("monto",monto);
            resultado.put("objSaldosMovimientosPPResultado",objSaldosMovimientosPPResultado);

		} catch (Exception e) {
			e.printStackTrace();

		}
		return resultado;
	}


}
