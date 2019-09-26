<%@page contentType="text/html;charset=ISO-8859-1" pageEncoding="ISO-8859-1" language="java" import="sis.obj.*,java.util.*,java.text.*,sis.neg.*,java.io.*,com.oreilly.servlet.MultipartRequest" session="true"%>
<%
String plan = request.getParameter("plan");
if (plan.equals("1")) {request.setAttribute("swf", "../clientes/menuFondoDeAhorroCliente.swf");}
else if (plan.equals("3")||plan.equals("4")) {request.setAttribute("swf", "../clientes/menuCajaDeAhorroCliente.swf");}
else if (plan.equals("2")) {request.setAttribute("swf", "../clientes/menuReportesPP.swf");}
%>
<%@ include file="../clientes/menu.jsp" %>
<%
   ResourceBundle texto            = ResourceBundle.getBundle("sis.pro.rutas");
   String rutaDocumentosCliente 	= texto.getString("rutaDocumentosCliente");
   int idDocumento = new sis.ejb.AccesoEJB().inicializaEjbDocumentos().obtieneUltimoDocumento()+1;
   MultipartRequest multi = new MultipartRequest(request,rutaDocumentosCliente,10 * 1024 * 1024, "ISO-8859-1",null);
   int posicionPunto = 0;
   String descripcion	= multi.getParameter("descripcion");
   String nombreArchivo = "";
   String tempNom = "";

   if (multi.getFilesystemName("archivoSeleccionado")!=null){
       File archivoNuevo = multi.getFile("archivoSeleccionado");
       tempNom = new String(archivoNuevo.getName().getBytes("ISO-8859-1"));
       posicionPunto = (tempNom).indexOf(".");
       archivoNuevo.renameTo(new File(""+  new String(archivoNuevo.getParent().getBytes("ISO-8859-1"))     +File.separator+ idDocumento + (tempNom).substring(0,posicionPunto)+ (tempNom).substring(posicionPunto)));

       nombreArchivo = "" + idDocumento + (tempNom).substring(0,posicionPunto)+ (tempNom).substring(posicionPunto);
       }
       boolean mensaje = new NegDocumentos().ingresarDocumento(objGrupo.getIdGrupo(), nombreArchivo, descripcion,Integer.parseInt(plan));
%>
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>DOCUMENTOS</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<BR>
			<%if(mensaje==true){%>
				<p>El documento ha sido ingresado adecuadamente</p>
				<a href="../clientesDocumentos/listaDocumentos.jsp?plan=<%=plan%>"><img src="../imagenes/botonRegresar.gif" border="0" alt=""/></a>

			<%}else{%>
				<p>Hubo un error al subir el documento...</p>
			<%}%>
			<CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</CENTER>
<%@ include file="../clientes/base.jsp" %>
