<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true" %>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp"%>
<%
String error = null;
if (((String) session.getAttribute("plan")).equals("2")) {
    Vector ba1 = new NegGrupos().obtenBeneficiosAdquiridosPorTipo(objGrupo.getIdGrupo(),1);
    Vector ba2 = new NegGrupos().obtenBeneficiosAdquiridosPorTipo(objGrupo.getIdGrupo(),2);
    if(ba1 == null || ba2 == null)
        error = "Ocurrio un error procesando la tabla de Beneficios Adquiridos.";
    error = "No se han definido todos los rangos de los beneficios adquiridos para aportaciones empresa basica.";
    for(int i = 0;i<ba1.size();i++){
           if(((ObjBeneficioAdquirido)ba1.elementAt(i)).getFin()<0){
               error = null;
               break;
           }
     }
    if(error == null){
        error = "No se han definido todos los rangos de los beneficios adquiridos para aportaciones empresa adicional.";
        for(int i = 0;i<ba2.size();i++){
               if(((ObjBeneficioAdquirido)ba2.elementAt(i)).getFin()<0){
                   error = null;
                   break;
               }
         }
    }
}
if(error==null){
%>
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>LIQUIDACIONES</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
				<%if(objGrupo != null){%>
					<TR><TD BGCOLOR="#C9E0ED"><A CLASS="lista" HREF="../operacionLiquidaciones/liquidacion.jsp?plan=<%=plan%>">Herramienta de Liquidaciones</A></TD></TR>
					<TR><TD BGCOLOR="#C9E0ED"><A CLASS="lista" HREF="../operacionLiquidaciones/solicitarPorCSV.jsp?plan=<%=plan%>">Archivo CSV</A></TD></TR>
					<TR><TD BGCOLOR="#C9E0ED">&nbsp;</TD></TR>
					<TR><TD BGCOLOR="#C9E0ED"><A CLASS="lista" HREF="../operacionClienteDispersion/inicioDispersion.jsp??plan=<%=plan%>">Proceso de dispersión (Beta)</A></TD></TR>
				<%}else{%>
					<TR><TD CLASS="instruccion" BGCOLOR="#C9E0ED">No ha escogido un cliente</TD></TR>
				<%}%>
			</TABLE>
			</CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</CENTER>
<%}else{%>
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>LIQUIDACIONES</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<%= error%>
		</TD>
	</TR>
</TABLE>
</CENTER>
<%}%>
<%@ include file="../operacion/base.jsp" %>
