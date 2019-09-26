package sis.obj;

import java.util.Vector;

/**
 * <p>Title: </p>
 *
 * <p>Description: </p>
 *
 * <p>Copyright: Copyright (c) 2006</p>
 *
 * <p>Company: </p>
 *
 * @author not attributable
 * @version 1.0
 */
public class ObjDetalleFondo implements java.io.Serializable {
	public ObjFondo objFondo = new ObjFondo();
	public Vector movimientosAsociados = new Vector();
	public double totalActual = 0.0;
	public double totalAnterior = 0.0;


	public ObjDetalleFondo() {
	}
}
