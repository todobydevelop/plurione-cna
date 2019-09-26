<%-- 
    Archivo   : reporteCuentaEmpresa
    Creado el : 15/03/2013, 10:23:31 AM
    Autor     : Marco Alvarado
    Autor mail: malvarado@plurione.bz
--%>
<%@page import="sis.obj.ObjCuentaEmpresa"%>
<%@page import="java.util.Date"%>
<%@page import="sis.neg.HerramientasFecha"%>
<%@page import="java.util.Vector"%>
<%@page import="sis.ejb.EjbCuentasRemote"%>
<%@page import="sis.obj.ObjGrupo"%>
<%@page import="java.text.DecimalFormat"%>
<%@page import="java.text.NumberFormat"%>
<%@page import="java.util.Locale"%>
<%@ page contentType="text/html;charset=UTF-8" language="java" errorPage="" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1" session="true" />
        <title>Reporte Cuenta Empresa</title>
        <style type="text/css">
            <jsp:include flush="" page="../general.css"></jsp:include>
        </style>
        <%

            ObjGrupo objGrupo = (ObjGrupo) session.getAttribute("ObjGrupo");
            if (objGrupo != null)
            {
                EjbCuentasRemote ejbC = new sis.ejb.AccesoEJB().inicializaEjbCuentas();
                int tipoCuentaEmpresa = Integer.parseInt(request.getParameter("idTipoCuenta"));
                int idGrupo = objGrupo.getIdGrupo();
                Vector movs = new Vector();
                String nombre = "";
                if (tipoCuentaEmpresa == 1) {
                    nombre = request.getParameter("nombre"); //Es variable de acuerdo al parámetro que se manda (parámetro 156)
                }
                else if (tipoCuentaEmpresa == 2)
                    nombre = "Intereses por repartir al Final de Fondo";
                else if (tipoCuentaEmpresa == 3)
                    nombre = "Comisiones por Dispersión";
                else if (tipoCuentaEmpresa == 4) {
                    if(((String)request.getParameter("tipoArchivo")).equals("3")) { //Es variable de acuerdo al parámetro que se manda (parámetro 59)
                        nombre = "Fondo de Contingencia";
                    } else {
                        nombre = "Cuenta Reserva";
                    }
                }
                else if (tipoCuentaEmpresa == 5)
                    nombre = "Premio al Ahorro";
                else if (tipoCuentaEmpresa == 6)
                    nombre = "Intereses Cuenta Virtual";
                else if (tipoCuentaEmpresa == 7)
                    nombre = "Intereses Fondo de Contingencia";
                else if (tipoCuentaEmpresa == 8)
                    nombre = "Reserva";
                NumberFormat nf = NumberFormat.getNumberInstance(Locale.ENGLISH);
                DecimalFormat df = (DecimalFormat) nf;
                df.applyPattern("$###,###,###,##0.00");

                movs = ejbC.getMovsCuentaEmpresa(idGrupo, tipoCuentaEmpresa);
                
                if(null != request.getParameter("plan")){
                    if(request.getParameter("plan").equals("2")){
                        if (tipoCuentaEmpresa == 4) {
                            nombre = "Fondo de Contingencia";
                        }
                    }
                }

        %>
    </head>
    <body>
        <TABLE width="100%" BGCOLOR="#0089CF">
            <TR>
                <TD CLASS="Subseccion">&nbsp;&nbsp;<B>Reporte Cuenta Empresa: <%=nombre%></B></TD>
            </TR>
            <TR>
                <TD BGCOLOR="#FFFFFF">
                    <BR>
                        <CENTER>
                                <table cellspacing="2" cellpadding="1" border="0" width="90%">
                                    <tr>
                                        <td></td>
                                    </tr>
                                    <tr>
                                        <td BGCOLOR="#0089CF" class="Subseccion" align="center" colspan="2">Fecha</td>
                                        <td BGCOLOR="#0089CF" class="Subseccion" align="center">Descripci&oacute;n</td>
                                        <td BGCOLOR="#0089CF" class="Subseccion" align="center">Ingresos</td>
                                        <td BGCOLOR="#0089CF" class="Subseccion" align="center">Egresos</td>
                                    </tr>
                                    <%
                                        double totIngresos = 0.0;
                                        double totEgresos = 0.0;
                                        if (movs.size() > 0)
                                        {
                                            for (int i = 0; i < movs.size(); i++)
                                            {
                                                ObjCuentaEmpresa cuentaEmpresa = (ObjCuentaEmpresa) movs.elementAt(i);
                                                if (cuentaEmpresa.getMonto() != 0)
                                                {%>
                                                <tr>
                                                    <td bgcolor="#DDDDDD" class="lista" colspan="2" align="center"><%=HerramientasFecha.fechaDiaMesAnio(new Date(cuentaEmpresa.getFecha()))%></td>
                                                    <td bgcolor="#DDDDDD" class="lista"><%=cuentaEmpresa.getDescripcion()==null?"":cuentaEmpresa.getDescripcion()%></td>
                                                    <%if (cuentaEmpresa.getMonto() < 0){
                                                            cuentaEmpresa.setMonto(cuentaEmpresa.getMonto() * -1); //Le cambiamos el signo
                                                            totEgresos += cuentaEmpresa.getMonto();%>
                                                        <td bgcolor="#DDDDDD" class="lista"></td>
                                                        <td bgcolor="#DDDDDD" class="lista" align="center"><%=df.format(cuentaEmpresa.getMonto())%></td>
                                                    <%} else {
                                                        totIngresos += cuentaEmpresa.getMonto();%>
                                                        <td bgcolor="#DDDDDD" class="lista" align="center"><%=df.format(cuentaEmpresa.getMonto())%></td>
                                                        <td bgcolor="#DDDDDD" class="lista"></td>
                                                    <%}%>
                                                </tr>
                                                <%}
                                              }%>
											<tr>
                                                <td colspan="5" >&nbsp;</td>
                                            </tr>
                                            <tr>
                                                <td colspan="3" class="lista"><div align="right"><b>Sub totales:</b></div></td>
                                                <td colspan="1" align="center" BGCOLOR="#DDDDDD" class="lista"><b><%=df.format(totIngresos)%></b></td>
                                                <td colspan="1" align="center" BGCOLOR="#DDDDDD" class="lista"><b><%=df.format(totEgresos)%></b></td>
                                            </tr>
                                            <tr>
                                                <td colspan="4" class="lista"><div align="right"><b>Total:</b></div></td>
                                                <td colspan="1" align="center" BGCOLOR="#DDDDDD" class="lista"><b><%=df.format(totIngresos - totEgresos)%></b></td>
                                            </tr>
                                </table>
                                        <BR>
                                        <%} else {%>
                                        <BR>
                                        <table CELLSPACING="5" CELLPADDING="1" BORDER="0" WIDTH="90%" class="lista">
                                            <tr>
                                                <td colspan="4" ><div align="left"><b>No existen movimientos de este tipo</b></div></td>
                                            </tr>
                                        </table>

                                        <%}
            }
            else
            {
                out.print("<script>window.close ();</script>");
            }
        %>
</body>
</html>
