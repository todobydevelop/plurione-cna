package sis.neg;

import java.io.File;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.io.IOException;
import java.rmi.RemoteException;
import java.sql.Clob;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.ResourceBundle;
import java.util.StringTokenizer;
import javax.naming.NamingException;
import sis.dat.DatAportacionPP;
import sis.ejb.AccesoEJB;
import sis.obj.ObjArchivo;

public class NegAportacionPensiones
{

    public Map obtenParticipantesAportacion(final int idGrupo, final String plan, final String nombreArchivo) throws SQLException, NamingException, RemoteException, FileNotFoundException, IOException
    {

        //Pensiones - Sin Información de Salario
        long inicio = System.currentTimeMillis();
        String archivoResultado = new AccesoEJB().inicializaEjbAportacion().verificaParticipantesAportacionesPensionesPLSQL(idGrupo, plan, nombreArchivo);

        String[] numerosParticipantes = archivoResultado.split(",");

        Map mapaListas = new HashMap();

        mapaListas.put("faltantes", numerosParticipantes[0]);//Numero de participantes de cada uno de los tipos
        mapaListas.put("reingresos", numerosParticipantes[1]);
        mapaListas.put("nuevos", numerosParticipantes[2]);
        mapaListas.put("normales", numerosParticipantes[3]);
        mapaListas.put("totales", numerosParticipantes[4]);//El ultimo dato es la suma de las aportaciones de los participantes

         return mapaListas;
    }


    public void aportacionPensionesPLSQL(int idGrupo, String plan, String nombreArchivo,long fecha) throws SQLException, NamingException,RemoteException
    {
        new AccesoEJB().inicializaEjbAportacion().aportacionPensionesPLSQL(idGrupo, plan, nombreArchivo,fecha);
    }

    public void cargarArchivoAportacionABD(String nombreArchivo) throws IOException, NamingException, SQLException{

        byte[] archivo = new sis.neg.HerramientasArchivo().getBytesFromFile(new File(nombreArchivo));
        ObjArchivo objArchivo = new ObjArchivo(nombreArchivo,archivo);

        /*
                     /*
            File archivo = new File( strArchivo );
			if ( !archivo.canRead() )
				return 0;

			FileInputStream streamEntrada = new FileInputStream( archivo );
			PreparedStatement pstmt = con.prepareStatement("update investigador set observaciones = ? where nif='" + strNIF+"'");
			pstmt.setBinaryStream(1, streamEntrada, (int)archivo.length());
			resultado = pstmt.executeUpdate();
			pstmt.close();
			streamEntrada.close();


            */ 





        new sis.ejb.AccesoEJB().inicializaEjbAportacion().insertaArchivoTemporal(objArchivo);
    }

}
