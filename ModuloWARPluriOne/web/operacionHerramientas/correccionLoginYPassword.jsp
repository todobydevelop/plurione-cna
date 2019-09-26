<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*,sis.mbd.*,sis.ejb.*" session="true" %>

<%
	int correccion = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().corrigeInformacionParticipantes();
    //System.out.println("correccion: " + correccion);

%>
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#507286">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>AGREGAR PARAMETROS COMERCIALES</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
            HOLA
		</TD>
	</TR>
</TABLE>
</CENTER>
<BR><BR>
<CENTER>
</CENTER>
