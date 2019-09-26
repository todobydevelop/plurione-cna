package sis.ejb;

import javax.ejb.SessionBean;
import javax.ejb.SessionContext;
import javax.naming.NamingException;

import sis.mbd.MbdPermisos;

/**
 * <p>Title: </p>
 * <p>Description: </p>
 * <p>Copyright: Copyright (c) 2006</p>
 * <p>Company: </p>
 * @author not attributable
 * @version 1.0
 */

public class EjbPermisos extends MbdPermisos implements SessionBean {
    SessionContext sessionContext;
    public void ejbCreate() {
    }
    public void ejbRemove() {
    }
    public void ejbActivate() {
    }
    public void ejbPassivate() {
    }
    public void setSessionContext(SessionContext sessionContext) {
	this.sessionContext = sessionContext;
    }

	/**
	 * EjbPermisos
	 *
	 * @throws NamingException
	 */
	public EjbPermisos() throws NamingException {
	}
}
