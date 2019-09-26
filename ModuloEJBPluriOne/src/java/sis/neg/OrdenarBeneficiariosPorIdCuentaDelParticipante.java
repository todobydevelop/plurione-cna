/*
 * OrdenarBeneficiariosPorIdCuentaDelParticipante.java
 *
 * Creada el 17/09/2012, 07:47:00 PM
 *
 * Clase Java desarrollada por Marco Alvarado para PluriOne el día 17/09/2012
 *
 * Para informacion sobre el uso de esta clase, asi como bugs, actualizaciones, o mejoras enviar un mail a
 * malvarado@plurione.bz
 *
 * Cualquier retroalimentación o comentario, contactar al programador
 *
 */

package sis.neg;

import java.util.Comparator;
import sis.obj.ObjBeneficiario;

/**
 * @author Marco Alvarado
 * @version 1.0
 * @author-mail malvarado@plurione.bz
 * @date 17/09/2012
 */
public class OrdenarBeneficiariosPorIdCuentaDelParticipante implements Comparator
{

    //Versión 4 Java (cast)
    public int compare(Object o1, Object o2)
    {
        return ((ObjBeneficiario)o1).getIdCuenta() - ((ObjBeneficiario)o2).getIdCuenta();
    }

}
