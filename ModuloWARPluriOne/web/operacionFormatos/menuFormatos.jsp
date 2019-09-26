<%@ page contentType="text/html;charset=ISO-8859-1" language="java" import="sis.obj.*,java.sql.*, java.util.*,java.text.*"%>
<%
    if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
    if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
    sis.ejb.EjbBitacoraArchivosRemote ebar = new sis.ejb.AccesoEJB().inicializaEjbBitacoraArchivos();
    Vector archivosFormatos = ebar.traerArchivosOrdenados(objGrupo.getIdGrupo(), 105,0,9999999999999L);
%>

<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
    <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>FORMATOS</B></TD></TR>
    <TR>
        <TD BGCOLOR="#FFFFFF" align="center">
            <BR>
            <CENTER>
            <table >
                <% 
                if(archivosFormatos.size() > 0){
                %>
                <tr>
                    <th>Formato</th>
                    <th></th>
                    <th></th>
		</tr>
                <%
                    for(int i=0; i<archivosFormatos.size(); i++){
                    
                        ObjInformacionBitacora objInformacionBitacora = (ObjInformacionBitacora)archivosFormatos.elementAt(i);
                        ObjBitacoraArchivos oba = (ObjBitacoraArchivos)objInformacionBitacora.getBitacoraArchivos();
                        ObjBitacoraDescripcion obd = (ObjBitacoraDescripcion)objInformacionBitacora.getBitacoraDescripcion();
                %>
                <tr>
                    <td bgcolor="#C9E0ED" class="texto" align="left"><%=obd.getDescripcion()%></td>
                    <td bgcolor="#C9E0ED" class="lista" align="center"><a href="../operacionFormatos/descargarArchivo.jsp?identificador=<%=oba.getIdBitacora()%>">Descargar</a></td>
                    <td bgcolor="#C9E0ED" class="lista" align="center"><a href="../operacionFormatos/eliminarArchivo.jsp?identificador=<%=oba.getIdBitacora()%>">Eliminar</a></td>
                </tr>
                <%
                    }%>
                <%    
                }else{
                %>
                <tr>
                    <td class="texto" colspan="3">No se han agredado archivos aún.</td>
		</tr>
                <%}%>
		<tr>
                    <td>&nbsp;</td>
                    <td><a href="agregarFormato.jsp"><img src="../imagenes/botonAgregar.gif" border="0" /></a></td>
                    <td>&nbsp;</td>
		</tr>
            </table>
            </CENTER>
            <BR>
	</TD>
    </TR>
</TABLE>
</CENTER>
<%@ include file="../operacion/base.jsp" %>