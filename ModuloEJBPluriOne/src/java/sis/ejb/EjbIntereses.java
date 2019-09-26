package sis.ejb;

import java.sql.SQLException;

import javax.ejb.SessionBean;
import javax.ejb.SessionContext;

import sis.mbd.MbdIntereses;

/**
 * <p>Title: </p>
 * <p>Description: </p>
 * <p>Copyright: Copyright (c) 2006</p>
 * <p>Company: </p>
 * @author not attributable
 * @version 1.0
 */

public class EjbIntereses extends MbdIntereses implements SessionBean {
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
	 * EjbIntereses
	 *
	 * @throws SQLException
	 */
	public EjbIntereses() throws SQLException {
	}
}
