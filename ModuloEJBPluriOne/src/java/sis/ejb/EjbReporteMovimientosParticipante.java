package sis.ejb;

import java.rmi.*;
import javax.ejb.*;
import sis.mbd.MbdReporteMovimientosParticipante;

/**
 * <p>Title: </p> 
 * <p>Description: </p> 
 * <p>Copyright: Copyright (c) 2006</p> 
 * <p>Company: </p>
 * @author not attributable
 * @version 1.0
 */

public class EjbReporteMovimientosParticipante extends MbdReporteMovimientosParticipante implements SessionBean {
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
}