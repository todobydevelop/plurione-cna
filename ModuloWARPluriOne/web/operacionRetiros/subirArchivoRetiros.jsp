<%@ page contentType="text/html;charset=ISO-8859-1" pageEncoding="ISO-8859-1" language="java" import="java.io.*, sis.obj.*,sis.neg.*,com.oreilly.servlet.MultipartRequest, java.util.*,java.text.*"%>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
  %>
<%@ include file="../operacion/menu.jsp" %>
<%
    String rutaArchivosRetiro =  ResourceBundle.getBundle("sis.pro.rutas").getString("rutaArchivosRetiros");
    MultipartRequest multi = new MultipartRequest(request,rutaArchivosRetiro,10 * 1024 * 1024, "ISO-8859-1",null);
    File archivoRetiro = multi.getFile("archivo");
    String fecha = multi.getParameter("fecha");
    String mensajeArchivo = "Falta especificar el nombre del archivo.";

    if(!(archivoRetiro==null)){

        boolean hayErrores = true;
	String nombreArchivo = "";
	String erroresNumeroCampos = "";

	if(archivoRetiro != null && objUsuario !=null){
            nombreArchivo = rutaArchivosRetiro + new String(archivoRetiro.getName().getBytes("ISO-8859-1"));
            NegVerificadorRetiro negVerificadorRetiro = new NegVerificadorRetiro();
            erroresNumeroCampos = negVerificadorRetiro.verificarNumeroCampos(nombreArchivo,objGrupo.getIdGrupo(),plan);
            //System.out.println("=" + erroresNumeroCampos);
            if(erroresNumeroCampos.equals("") || erroresNumeroCampos.equals("\n")){
                hayErrores = false;
            }
	}
%>
<BR><BR>
<CENTER>

<FORM method="POST" action="solicitarPorCSVConfirmado.jsp" name="retiro">
<input type="hidden" name="nombreArchivo" value="<%=nombreArchivo%>"/>
<TABLE width="60%" BGCOLOR="#0089CF">
    <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>SOLICITAR RETIRO</B></TD></TR>
        <TR>
            <TD BGCOLOR="#FFFFFF">
                <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="80%">
                    <TR>
                        <TD CLASS="campo" >Archivo de Retiro: </TD>
			<TD CLASS="campo" ><%=new String(archivoRetiro.getName().getBytes("ISO-8859-1"))%> </TD>
                    </TR>
                    <%if(hayErrores){%>
                    <TR>
                        <TD CLASS="campo">Errores</TD>
			<TD><BR><textarea rows="20" cols="100"><%=erroresNumeroCampos%></textarea></TD>
                    </TR>
                    <%}else{%>
                    <TR>
                        <input type="hidden" name="fecha" value="<%=fecha%>"/>
			<TD>&nbsp;</TD>
			<TD><input type="image" src="../imagenes/botonEnviar.gif" value="SolicitarRetiro"></TD>
                    </TR>
                    <%}%>
                    <TR>
                        <TD colspan="4" align="right"><a href="../operacion/menuOperacion.jsp"><img src="../imagenes/botonRegresar.gif" border="0" alt=""/></a></TD>
                    </TR>
		</TABLE>
		<BR>
            </TD>
        </TR>
</TABLE>
</FORM>
</CENTER>
<%}else{%>
<jsp:forward page="../operacionRetiros/solicitarPorCSV.jsp">
	<jsp:param name="mensajeArchivo" value="<%=mensajeArchivo%>"/>
</jsp:forward>
<%}%>
<%@ include file="../operacion/base.jsp" %>
