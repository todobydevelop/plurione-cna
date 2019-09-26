<%@ page contentType="text/html" language="java" import="sis.obj.*,sis.neg.*, java.util.*,java.text.*"%>
<%@ include file="../operacion/menu.jsp" %>
<%
	if(objGrupo != null){

		String planA = plan;
		if(plan.equals("3")||plan.equals("4")){
                    planA = "1";
                }

		Vector movimientosActivos = new sis.ejb.AccesoEJB().inicializaEjbFondos().movimientosActivos(planA);
  		Hashtable relacionFondos = new sis.ejb.AccesoEJB().inicializaEjbFondos().obtenRelacionFondos(objGrupo.getIdGrupo());

		Vector idMovimientosAsignados = new Vector();
		Vector idFondosAsignados = new Vector();
		Vector fondos = new Vector();
        Vector fondosNuevos = new Vector();
        Vector fondosEliminados = new Vector();

        ObjRelacionFondo objRelacionFondoAux = null;

		String fondosCad="";
		for(int i=0;i<movimientosActivos.size();i++){
			ObjTipoMovimiento objTipoMovimiento = (ObjTipoMovimiento)movimientosActivos.elementAt(i);
			String fondoAsignado = request.getParameter(""+objTipoMovimiento.getIdTipoMovimiento());
            fondosCad+="["+fondoAsignado+"]";
            objRelacionFondoAux = (ObjRelacionFondo)relacionFondos.get(""+objTipoMovimiento.getIdTipoMovimiento());

            if (objRelacionFondoAux!=null){
                  if (!fondoAsignado.equals("Sin asignar")){
                    if (objRelacionFondoAux.getIdFondo()!=Integer.parseInt(fondoAsignado)){
                    ObjRelacionFondo objRelacionFondo = new ObjRelacionFondo();
                    objRelacionFondo.setIdFondo(Integer.parseInt(fondoAsignado));
                    objRelacionFondo.setIdMovimiento(objTipoMovimiento.getIdTipoMovimiento());
                    fondos.addElement(objRelacionFondo);

                    ObjRelacionFondo objRelacionFondoEliminadoAux = new ObjRelacionFondo();
                    objRelacionFondoEliminadoAux.setIdFondo(objRelacionFondoAux.getIdFondo());
                    objRelacionFondoEliminadoAux.setIdMovimiento( objTipoMovimiento.getIdTipoMovimiento());
                    fondosEliminados.addElement(objRelacionFondoEliminadoAux);
                    }
                 }else{
                    ObjRelacionFondo objRelacionFondoEliminado = new ObjRelacionFondo();
                    objRelacionFondoEliminado.setIdFondo(objRelacionFondoAux.getIdFondo());
                    objRelacionFondoEliminado.setIdMovimiento( objTipoMovimiento.getIdTipoMovimiento());
                    fondosEliminados.addElement(objRelacionFondoEliminado);
                  }
            }else{

                if (!fondoAsignado.equals("Sin asignar")){
                  ObjRelacionFondo objRelacionFondoNuevo = new ObjRelacionFondo();
                  objRelacionFondoNuevo.setIdFondo(Integer.parseInt(fondoAsignado));
                  objRelacionFondoNuevo.setIdMovimiento( objTipoMovimiento.getIdTipoMovimiento());
                  fondos.addElement(objRelacionFondoNuevo);
                }
             }
		}


		new sis.ejb.AccesoEJB().inicializaEjbFondos().actualizaFondos(objGrupo.getIdGrupo(), plan, fondos,"A");
        new sis.ejb.AccesoEJB().inicializaEjbFondos().actualizaFondos(objGrupo.getIdGrupo(), plan, fondosEliminados,"D");
		sis.neg.NegBitacora.insertaBitacora(objUsuario.getIdUsuario(),19,1,objGrupo.getIdGrupo(),new Date().getTime(), -999,"Fondos:"+fondosCad,-999,-999,plan); //Tipo mov. 19 Fondos. Asignacion de Movimientos a Fondo
%>
<jsp:forward page="../operacionFondos/fondos.jsp"></jsp:forward>
<%}%>
<%@ include file="../operacion/base.jsp" %>
