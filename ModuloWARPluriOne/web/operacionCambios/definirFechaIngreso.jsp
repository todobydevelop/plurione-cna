<%-- 
    Archivo   : definirFechaIngreso
    Creado el : 25/07/2014, 10:11:08 AM
    Autor     : Marco Alvarado
    Autor mail: malvarado@plurione.bz
--%>
<%@page contentType="text/html;charset=utf-8" import="sis.obj.*,sis.neg.*,java.util.*,javax.naming.*" session="true" %>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
  String calculadora = request.getParameter("cal");
  String descripcion = "";
  if(calculadora.equals("10")) {
      descripcion = " Y SALARIOS";
  }
%>
<BR/><BR/>
<CENTER>
<TABLE width="60%" bgcolor="#0089CF">
    <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>REGISTRO DE INFORMACION <%=descripcion%></B></TD></TR>
    <TR>
        <TD BGCOLOR="#FFFFFF">
            <BR>
            <CENTER>
            <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
                <TR>
                    <TD colspan="2" class="lista">
                            <A HREF="agregarModificarEliminarFechaIngreso.jsp?ran=<%=Math.random()%>&tipo=1&cal=<%=calculadora%>">• Agregar / Modificar</A>
                    </TD>
                </TR>
                <TR>
                    <TD colspan="2" class="lista">
                            <A HREF="agregarModificarEliminarFechaIngreso.jsp?ran=<%=Math.random()%>&tipo=2&cal=<%=calculadora%>">• Eliminar</A>
                    </TD>
                </TR>
                <TR>
                    <TD colspan="2" ALIGN="CENTER">
                            <A HREF="listaParticipantesDatosPersonales.jsp"><img src="../imagenes/botonRegresar.gif" border="0" alt=""/></A>
                    </TD>
                </TR>
            </TABLE>
            </CENTER>
            <BR>
        </TD>
    </TR>
</TABLE>
</CENTER>
<%@ include file="../operacion/base.jsp" %>