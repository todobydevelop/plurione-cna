/*
 * To change this template, choose Tools | Templates
 * and open the template in the editor.
 */

package sis.neg;

import java.rmi.RemoteException;
import java.sql.SQLException;
import javax.naming.NamingException;
import sis.obj.*;

/**
 *
 * @author Alejandro Ramos
 */
public class NegCorporativo {

    public void agregarCorporativo(String nombre) throws SQLException, NamingException, RemoteException{

        sis.ejb.EjbUsuariosRemote ejbUsuarios = new sis.ejb.AccesoEJB().inicializaEjbUsuarios();
        sis.ejb.EjbCorporativosRemote ejbCorporativos = new sis.ejb.AccesoEJB().inicializaEjbCorporativos();

        ejbCorporativos.insertaCorporativo(nombre);
        ObjCorporativo objCorporativoTemp = ejbCorporativos.buscaCorporativo(nombre);

        ObjUsuario objUsuario = new ObjUsuario();
        objUsuario.setNombre(""+objCorporativoTemp.getIdCorporativo());
        objUsuario.setPassword(NegPassword.generaPasswordParticipante());
        objUsuario.setLogin(nombre);

        ejbUsuarios.insertaUsuario(objUsuario);
        ObjUsuario objUsuarioTemp = ejbUsuarios.buscaUsuarioCorporativo(objUsuario.getLogin(), objUsuario.getPassword());
        objUsuarioTemp.setTipo(sis.neg.NegConstantes.TIPO_USUARIO_CORPORATIVO);

        String nombreTemp = (objUsuarioTemp.getLogin()).trim();
        if(nombreTemp.length() > 5) nombreTemp = nombreTemp.substring(0,5);
        objUsuarioTemp.setLogin(nombreTemp+objUsuarioTemp.getIdUsuario());
        objUsuarioTemp.setTelefono(" ");
        objUsuarioTemp.setDireccionCorreo(" ");
        ejbUsuarios.actualizaUsuario(objUsuarioTemp);
    }

}
