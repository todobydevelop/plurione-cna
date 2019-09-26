<%-- 
    Archivo   : menuReporteEstadistico
    Creado el : 19/03/2013, 11:58:25 AM
    Autor     : Marco Alvarado
    Autor mail: malvarado@plurione.bz
--%>
<%@page import="sis.neg.HerramientasFecha"%>
<%@page import="java.util.Date"%>
<%@page import="sis.ejb.EjbGruposRemote"%>
<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*,java.awt.*" session="true" %>
<%
  request.setAttribute("swf", "../operacionOperativos/menuOperativosFA.swf");
%>
<%@ include file="../operacion/menu.jsp" %>
<%
EjbGruposRemote ejbGrupos = new sis.ejb.AccesoEJB().inicializaEjbGrupos();
int[] extremos = ejbGrupos.traerExtremosAniosVigentes(objUsuario, plan);
int anioVigencia = HerramientasFecha.obtenAnio(new Date().getTime());
%>
<script type="text/javascript">
function generaReporteEstadistico(type,plan){
    if(type=="web"){
        javascript:window.open('reporteEstadistico.jsp',"_blank","toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=630 , left=10,top=10");
    }
    if(type=="xls"){
        parent.location='reporteEstadistico.jsp?descarga='+type+'&plan='+plan;
    }
    if(type=="doc"){
        parent.location='reporteEstadistico.jsp?descarga='+type+'&plan='+plan;
    }
    if(type=="pdf"){
        javascript:window.open('reporteEstadistico.jsp?descarga='+type+'&plan='+plan,"_blank","toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=630 , left=10,top=10");
    }
}
</script>
</head>
<body>
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
    <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>INFORMACIÓN DE MOVIMIENTOS</B></TD></TR>
    <TR>
	<TD BGCOLOR="#FFFFFF">
	<BR>
	<FORM METHOD="POST" ACTION="" name="form1">
        <CENTER>
            <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="80%">
                <TR>
                    <TD ALIGN="CENTER" colspan="4">&nbsp;</TD>
                </TR>
                <TR>
                    <TD align="center"> Reporte:
                        <A CLASS="lista" HREF="#" onClick="generaReporteEstadistico('web','<%=plan%>');return false"><img alt="IE" src="../imagenes/ie_icon.gif" border="0" /></A>
			<A CLASS="lista" HREF="#" onClick="generaReporteEstadistico('xls','<%=plan%>');return false"><img alt="Excel" src="../imagenes/xls_icon.gif" border="0" /></A>
			<A CLASS="lista" HREF="#" onClick="generaReporteEstadistico('doc','<%=plan%>');return false"><img alt="Word" src="../imagenes/doc_icon.gif" border="0" /></A>
                        <A CLASS="lista" HREF="#" onClick="generaReporteEstadistico('pdf','<%=plan%>');return false"><img alt="PDF" src="../imagenes/pdf2.gif" border="0" /></A>
                    </TD>
                    <TD CLASS="campo">&nbsp;</TD>
                </TR>
                <TR>
                    <TD ALIGN="CENTER" colspan="4">&nbsp;</TD>
                </TR>
            </TABLE>
	</CENTER>
	</FORM>
        </TD>
    </TR>
</TABLE>
</CENTER>
</body>
<%@ include file="../operacion/base.jsp" %>
