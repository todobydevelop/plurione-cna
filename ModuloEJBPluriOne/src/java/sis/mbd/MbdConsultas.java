package sis.mbd;
import java.sql.*;
import java.util.*;
import javax.naming.NamingException;
import sis.neg.*;

public class MbdConsultas extends Mbd {
	public MbdConsultas() {
		super();
	}

	public String realizaConsulta(String consultaSeleccionada) throws SQLException{
		String resultado = "";
		boolean verificacion = false;

		try {
			getConexion();
			stmt = conn.createStatement();

			rst = stmt.executeQuery( consultaSeleccionada );
			rst = stmt.getResultSet( );

			ResultSetMetaData mdata = rst.getMetaData();  // Obtener Metadatos
			int num_columnas = mdata.getColumnCount();   // Obtener numero de columnas

			/*** Mostrar nombres de columnas ****/
			for ( int i = 1; i <= num_columnas; i++ ) {
				if ( i > 1 )
					resultado += ", " ;
					//System.out.print( ", " );
					resultado += ", ";
					//System.out.print( mdata.getColumnLabel( i ) ); // Mostrar nombres de campos
			}
			resultado += "\n";
			/*** Mostrar resultados. Fila a fila. Dentro de cada fila: columna a columna ****/
			while (rst.next()) {
				resultado +=  "" ;
				//System.out.println( "" );                    // Nueva linea antes de la fila
				for ( int i = 1; i <= num_columnas; i++) {   // Recorro las columnas
					if ( i > 1 )
						resultado += ", " ;
						resultado += rst.getString(i);
						//System.out.print( ", " );
						//System.out.print( rst.getString(i) );
				}
				resultado += "\n";
			}

			stmt = conn.createStatement();
			stmt.executeQuery(consultaSeleccionada);
		} catch (Exception e) {
			e.printStackTrace();
		} finally {
			returnConexion(conn, ps, rst, stmt);
		}
		return resultado;
	}

    public boolean cargaInformacionBancos() throws SQLException, NamingException {{
        boolean resultado = false;

        getConexion();
		stmt = conn.createStatement();

		try {
            stmt.executeUpdate("INSERT INTO CATALOGO_BANCOS VALUES(90638,'AKALA',1)");
            stmt.executeUpdate("INSERT INTO CATALOGO_BANCOS VALUES(40103,'AMERICAN EXPRESS, S.A.',1)");
            stmt.executeUpdate("INSERT INTO CATALOGO_BANCOS VALUES(40128,'AUTOFINANCIAMIENTO MEXICO, S.A. DE C.V',1)");
            stmt.executeUpdate("INSERT INTO CATALOGO_BANCOS VALUES(40002,'BANAMEX',1)");
            stmt.executeUpdate("INSERT INTO CATALOGO_BANCOS VALUES(40062,'BANCA AFIRME, S.A.',1)");
            stmt.executeUpdate("INSERT INTO CATALOGO_BANCOS VALUES(40042,'BANCA MIFEL S.A.',1)");
            stmt.executeUpdate("INSERT INTO CATALOGO_BANCOS VALUES(40138,'BANCO AMIGO',1)");
            stmt.executeUpdate("INSERT INTO CATALOGO_BANCOS VALUES(40127,'BANCO AZTECA',1)");
            stmt.executeUpdate("INSERT INTO CATALOGO_BANCOS VALUES(40137,'BANCO COPPEL',1)");
            stmt.executeUpdate("INSERT INTO CATALOGO_BANCOS VALUES(2001,'BANCO DE MEXICO',1)");
            //stmt.executeUpdate("INSERT INTO CATALOGO_BANCOS VALUES(2001,'SIAC',1)");
            stmt.executeUpdate("INSERT INTO CATALOGO_BANCOS VALUES(40142,'BANCO DE UNO',1)");
            stmt.executeUpdate("INSERT INTO CATALOGO_BANCOS VALUES(40030,'BANCO DEL BAJIO',1)");
            stmt.executeUpdate("INSERT INTO CATALOGO_BANCOS VALUES(37019,'BANCO DEL EJERCITO',1)");
            stmt.executeUpdate("INSERT INTO CATALOGO_BANCOS VALUES(40131,'BANCO FAMSA',1)");
            stmt.executeUpdate("INSERT INTO CATALOGO_BANCOS VALUES(40036,'BANCO INBURSA S.A',1)");
            stmt.executeUpdate("INSERT INTO CATALOGO_BANCOS VALUES(40037,'BANCO INTERACCIONES S.A.',1)");
            stmt.executeUpdate("INSERT INTO CATALOGO_BANCOS VALUES(40059,'BANCO INVEX',1)");
            stmt.executeUpdate("INSERT INTO CATALOGO_BANCOS VALUES(40072,'BANCO MERCANTIL DEL NORTE',1)");
            stmt.executeUpdate("INSERT INTO CATALOGO_BANCOS VALUES(40112,'BANCO MONEX',1)");
            //stmt.executeUpdate("INSERT INTO CATALOGO_BANCOS VALUES(40112,'COMERICA BANK MEXICO',1)");
            stmt.executeUpdate("INSERT INTO CATALOGO_BANCOS VALUES(40132,'BANCO MULTIVA',1)");
            stmt.executeUpdate("INSERT INTO CATALOGO_BANCOS VALUES(40113,'BANCO VE POR MAS S.A. DE C.V.',1)");
            stmt.executeUpdate("INSERT INTO CATALOGO_BANCOS VALUES(37006,'BANCOMEXT S.N.C.',1)");
            stmt.executeUpdate("INSERT INTO CATALOGO_BANCOS VALUES(40106,'BANK OF AMERICA',1)");
            stmt.executeUpdate("INSERT INTO CATALOGO_BANCOS VALUES(40108,'BANK OF TOKYO MEXICO',1)");
            stmt.executeUpdate("INSERT INTO CATALOGO_BANCOS VALUES(37009,'BANOBRAS S.N.C.',1)");
            stmt.executeUpdate("INSERT INTO CATALOGO_BANCOS VALUES(40058,'BANREGIO S.A.',1)");
            stmt.executeUpdate("INSERT INTO CATALOGO_BANCOS VALUES(37166,'BANSEFI S.N.C.',1)");
            stmt.executeUpdate("INSERT INTO CATALOGO_BANCOS VALUES(40060,'BANSI S.A.',1)");
            stmt.executeUpdate("INSERT INTO CATALOGO_BANCOS VALUES(40129,'BARCLAYS BANK LONDON',1)");
            stmt.executeUpdate("INSERT INTO CATALOGO_BANCOS VALUES(40012,'BBVA BANCOMER',1)");
            stmt.executeUpdate("INSERT INTO CATALOGO_BANCOS VALUES(40143,'CONSULTORIA INTERNACIONAL BANCO',1)");
            stmt.executeUpdate("INSERT INTO CATALOGO_BANCOS VALUES(40124,'DEUTSCHE BANK (MEXICO)',1)");
            stmt.executeUpdate("INSERT INTO CATALOGO_BANCOS VALUES(40130,'FINANCIERA COMPARTAMOS S.A. DE C.V.',1)");
            stmt.executeUpdate("INSERT INTO CATALOGO_BANCOS VALUES(90601,'GRUPO BURSATIL MEXICANO SA DE CV',1)");
            stmt.executeUpdate("INSERT INTO CATALOGO_BANCOS VALUES(40021,'HSBC GROUP',1)");
            stmt.executeUpdate("INSERT INTO CATALOGO_BANCOS VALUES(40116,'ING BANK MEXICO',1)");
            stmt.executeUpdate("INSERT INTO CATALOGO_BANCOS VALUES(40032,'IXE BANCO S.A. DE C.V.',1)");
            stmt.executeUpdate("INSERT INTO CATALOGO_BANCOS VALUES(40110,'JP MORGAN',1)");
            stmt.executeUpdate("INSERT INTO CATALOGO_BANCOS VALUES(90600,'MONEX CASA DE BOLSA',1)");
            stmt.executeUpdate("INSERT INTO CATALOGO_BANCOS VALUES(37135,'NACIONAL FINANCIERA S.A.',1)");
            stmt.executeUpdate("INSERT INTO CATALOGO_BANCOS VALUES(40014,'SANTANDER',1)");
            //stmt.executeUpdate("INSERT INTO CATALOGO_BANCOS VALUES(40014,'BANCA SERFIN SNC',1)");
            stmt.executeUpdate("INSERT INTO CATALOGO_BANCOS VALUES(40044,'SCOTIA BANK INVERLAT',1)");
            stmt.executeUpdate("INSERT INTO CATALOGO_BANCOS VALUES(90629,'SU CASITA',1)");
            stmt.executeUpdate("INSERT INTO CATALOGO_BANCOS VALUES(40102,'THE ROYAL BANK OF SCOTLAND',1)");
            //stmt.executeUpdate("INSERT INTO CATALOGO_BANCOS VALUES(40102,'ABN AMRO BANK, S.A.',1)");
            stmt.executeUpdate("INSERT INTO CATALOGO_BANCOS VALUES(40139,'UBS BANK MEXICO, S.A.',1)");
            stmt.executeUpdate("INSERT INTO CATALOGO_BANCOS VALUES(40134,'WAL-MART DE MEXICO S.A. DE C.V.',1)");

            resultado = true;

        } catch (Exception e) {
			e.printStackTrace();
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
        return resultado;
    }
    }
}
