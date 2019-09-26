<%@ page contentType="text/html" language="java" import="sis.dat.*,java.io.*, sis.obj.*,sis.neg.*,com.oreilly.servlet.MultipartRequest, java.util.*,java.text.*"%>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
Vector elementos = (Vector)session.getAttribute("InformacionCalculadoraUniv");
session.removeAttribute("InformacionCalculadoraUniv");
sis.ejb.EjbParticipantesRemote epr = new sis.ejb.AccesoEJB().inicializaEjbParticipantes();
int validacion = 0;
for(int i=0; i<elementos.size(); i++){
    DatValCalculadoraUniversal datValCalculadoraUniversal = (DatValCalculadoraUniversal)elementos.get(i);
    boolean resultado = epr.actualizaInfoPrestamosUniversal(datValCalculadoraUniversal, objGrupo.getIdGrupo(),(String) session.getAttribute("plan"));
    if(!resultado)validacion++;
}
%>
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
    <TR>
        <TD CLASS="Subseccion">&nbsp;&nbsp;<B>REGISTRAR VALORES CALCULADORA UNIVERSAL</B></TD>
    </TR>
    <TR>
        <TD BGCOLOR="#FFFFFF" align="center">
	<TABLE BORDER="0" WIDTH="80%">
            <%if(validacion>0){%>
            <tr>
                <td class="lista" align="center"><font color="#FF0000">Ocurrió un error, favor de intentarlo nuevamente.</font></td>
            </tr>
            <%}else{%>
            <tr>
                <td class="lista" align="center">La información se actualizó correctamente.</td>
            </tr>
            <%}%>
            <TR>
                <TD align="right"><a href="../operacionCambios/listaParticipantesDatosPersonales.jsp"><img src="../imagenes/botonRegresar.gif" border="0" alt="" /></a></TD>
            </TR>
	</TABLE>
	<BR>
	</TD>
    </TR>
</TABLE>
</CENTER>
<%@ include file="../operacion/base.jsp" %>