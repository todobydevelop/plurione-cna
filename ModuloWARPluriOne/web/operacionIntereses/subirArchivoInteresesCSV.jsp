<%@ page contentType="text/html;charset=ISO-8859-1" pageEncoding="ISO-8859-1" language="java" import="java.io.*, sis.obj.*,sis.neg.*,com.oreilly.servlet.MultipartRequest, java.util.*,java.text.*"%>

<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
  %>
<%@ include file="../operacion/menu.jsp"%>
<%
    String rutaArchivosPrepagos =  ResourceBundle.getBundle("sis.pro.rutas").getString("rutaArchivosPrepagos");
    MultipartRequest multi = new MultipartRequest(request,rutaArchivosPrepagos,10 * 1024 * 1024, "ISO-8859-1",null);
    File archivoPrepago = multi.getFile("archivo");

    String mensajeArchivo = "Falta especificar el nombre del archivo.";
    if(!(archivoPrepago==null)){

	boolean hayErrores = true;
	String nombreArchivo = "";
	String erroresNumeroCampos = "";

	if(archivoPrepago != null && objUsuario !=null){
            nombreArchivo = rutaArchivosPrepagos + new String(archivoPrepago.getName().getBytes("ISO-8859-1"));
            NegVerificadorPrepago negVerificadorPrepago = new NegVerificadorPrepago();
            erroresNumeroCampos = negVerificadorPrepago.verificarNumeroCamposRetroactivos(nombreArchivo,objGrupo.getIdGrupo(),plan,0);

            if(erroresNumeroCampos.equals("") || erroresNumeroCampos.equals("\n")){
                NegPrepagos negPrepagos	= new NegPrepagos();
                Vector participantes	= new Vector();
                participantes	=  negPrepagos.prepagoRetroactivoPorCSV(objGrupo.getIdGrupo(),nombreArchivo,plan);

		session.setAttribute("ArchivoPrepagosRetro",participantes);
                archivoPrepago.delete();
		hayErrores = false;
            }
	}
%>
<BR><BR>
<CENTER>

<FORM method="POST" action="solicitarPorCSVConfirmado.jsp" name="prestamo">
<TABLE width="60%" BGCOLOR="#0089CF">
    <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>REGISTRAR PREPAGO RETROACTIVO</B></TD></TR>
    <TR>
        <TD BGCOLOR="#FFFFFF">
            <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="80%">
                <TR>
                    <TD CLASS="campo">Archivo de Prepago</TD>
                    <TD><input type="hidden" name="nombreArchivo" value="<%=new String(archivoPrepago.getName().getBytes("ISO-8859-1"))%>"><%=new String(archivoPrepago.getName().getBytes("ISO-8859-1"))%></TD>
		</TR>
		<%if(hayErrores){%>
		<TR>
                    <TD CLASS="campo">errores</TD>
                    <TD><BR><textarea rows="20" cols="100"><%=erroresNumeroCampos%></textarea></TD>
		</TR>
		<%}else{%>
		<TR>
                    <TD>&nbsp;</TD>
                    <TD><input type="image" src="../imagenes/botonEnviar.gif" value="SolicitarPrepago"></TD>
		</TR>
		<%}%>
		<TR>
                    <TD colspan="4" align="right"><a href="../operacionIntereses/interesesRetroactivosCSV.jsp"><img src="../imagenes/botonRegresar.gif" border="0" alt="" /></a></TD>
		</TR>
            </TABLE>
            <BR>
	</TD>
    </TR>
</TABLE>
</FORM>
</CENTER>
<%}else{%>
<jsp:forward page="../operacionIntereses/interesesRetroactivosCSV.jsp">
	<jsp:param name="mensajeArchivo" value="<%=mensajeArchivo%>"/>
</jsp:forward>
<%}%>
<%@ include file="../operacion/base.jsp" %>