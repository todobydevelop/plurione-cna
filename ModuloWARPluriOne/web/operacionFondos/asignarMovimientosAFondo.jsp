<%@ page contentType="text/html" language="java" import="sis.obj.*,java.sql.*, java.util.*,java.text.*,sis.neg.*"%>
<%@ include file="../operacion/menu.jsp" %>
<%
    if(objGrupo != null){
        ObjTipoMovimiento objTipoMovimiento;
        ObjFondo objFondo;
        String planA = plan;
        if(plan.equals("3")||plan.equals("4")){
            planA = "1";
        }

        List movimientosActivos = new sis.ejb.AccesoEJB().inicializaEjbFondos().movimientosActivos(planA);
        Map relacionFondos = new sis.ejb.AccesoEJB().inicializaEjbFondos().obtenRelacionFondos(objGrupo.getIdGrupo());
        List fondos = new sis.ejb.AccesoEJB().inicializaEjbFondos().obtenFondos(objGrupo.getIdGrupo(),plan);

        ObjFondo objFondoAux = (ObjFondo)fondos.get(0);
%>
<BR>
<BR>
    <CENTER>
        <TABLE width="60%" BGCOLOR="#0089CF">
            <tr><td class="Subseccion"> &nbsp;&nbsp;<b>PORTAFOLIOS</b></td></tr>
            <tr>
                <td BGCOLOR="#FFFFFF">
                    <BR>
                    <CENTER>
                        <form method="POST" name="asignarMovimientosAFondoConfirmado" action="asignarMovimientosAFondoConfirmado.jsp" id="asignarMovimientosAFondoConfirmado" class="asignarMovimientosAFondoConfirmado">
                            <table border="0" cellpadding="0" cellspacing="0" width="90%">
                                <tr><td colspan="2" class="titulonota">Detalle de Movimientos</td></tr>
                                <tr><td colspan="2">&nbsp;</td></tr>
<%
                                for(int i=0;i<movimientosActivos.size();i++){
                                    objTipoMovimiento = (ObjTipoMovimiento)movimientosActivos.get(i);
                                    ObjRelacionFondo objRelacionFondo = (ObjRelacionFondo)relacionFondos.get(""+objTipoMovimiento.getIdTipoMovimiento());
                                    if(plan.equals("3")||plan.equals("4")){
%>
                                <tr>
                                <td class="texto"><%=objTipoMovimiento.getTipoMovimiento()%></td>
                                <td>
                                    <select name="<%=objTipoMovimiento.getIdTipoMovimiento()%>" id="<%=objTipoMovimiento.getIdTipoMovimiento()%>">
                                        <option value="Sin asignar" selected>Sin asignar</option>
<%
                                        for(int j=0;j<fondos.size();j++){
                                            objFondo = (ObjFondo)fondos.get(j);
                                            if(objRelacionFondo !=null && objRelacionFondo.getIdFondo()==objFondo.getIdFondo()){
%>
                                            <option value="<%=objFondo.getIdFondo()%>" selected><%=objFondo.getDetalleFondo()%></option>
                                            <%} else {%>
                                            <option value="<%=objFondo.getIdFondo()%>"><%=objFondo.getDetalleFondo()%></option>
<%                                          }
                                        }
%>
                                    </select>
                                </td>
                            </tr>
                            <input type="hidden" id="<%=objTipoMovimiento.getIdTipoMovimiento()%>" name="<%=objTipoMovimiento.getIdTipoMovimiento()%>" id="<%=objTipoMovimiento.getIdTipoMovimiento()%>"  value="<%=objFondoAux.getDetalleFondo()%>">
<%
                                } else {
%>
                            <tr>
                                <td class="texto"><%=objTipoMovimiento.getTipoMovimiento()%></td>
                				<td>
                                    <select class="textocombo" id="<%=objTipoMovimiento.getIdTipoMovimiento()%>" name="<%=objTipoMovimiento.getIdTipoMovimiento()%>">
                                        <option value="Sin asignar" selected>Sin asignar</option>
<%                                      for(int j=0;j<fondos.size();j++){
                                            objFondo = (ObjFondo)fondos.get(j);
                                            if(objRelacionFondo !=null && objRelacionFondo.getIdFondo()==objFondo.getIdFondo()){
%>
                                            <option value="<%=objFondo.getIdFondo()%>" selected><%=objFondo.getDetalleFondo()%></option>
<%
                                            } else {
%>
                                            <option value="<%=objFondo.getIdFondo()%>"><%=objFondo.getDetalleFondo()%></option>
<%
                                            }
                                        }
%>
                                    </select>
                                </td>
                            </tr>
<%
                                }
                            }
%>
                            <tr><td>&nbsp;</td></tr>
                        </table>
						<input type="image" src="../imagenes/botonEnviar.gif" onclick="submit" VALUE="Enviar" name="B1">
                	&nbsp;
					&nbsp;
					&nbsp;
					<A HREF="fondos.jsp"><img src="../imagenes/botonRegresar.gif" border="0" alt=""/></A>
			</form>
                    </CENTER>
                <BR>
            </td>
        </tr>
    </TABLE>
    </CENTER>
<BR>
<BR>
<%}%>
<%@ include file="../operacion/base.jsp" %>