<%@ page contentType="text/html" language="java" import="sis.obj.*,java.sql.*, java.util.*,java.text.*,java.io.*"%>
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

	if(objGrupo != null){
                String idDocumento = request.getParameter("idDocumento");
		String nombre = request.getParameter("nombre");
		new sis.ejb.AccesoEJB().inicializaEjbDocumentos().eliminarDocumento(idDocumento,nombre);
		File documento = new File(rutaDocumentosCliente+nombre);
		if(documento.exists()){
		documento.delete();
		}

%>
<jsp:forward page="../clientesDocumentos/listaDocumentos.jsp?plan=<%=plan%>"></jsp:forward>
<%}%>
<%@ include file="../clientes/base.jsp" %>
