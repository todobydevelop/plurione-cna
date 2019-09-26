<%@page contentType="text/html" language="java" import="sis.obj.*,java.util.*,java.io.*,sis.neg.*" session="true"%>
<%
ResourceBundle texto = ResourceBundle.getBundle("sis.pro.rutas");
String rutaArchivo = texto.getString("rutaArchivosLiquidaciones");
String nombreArchivo = (String)request.getParameter("nombreArchivo");
String idGrupo = request.getParameter("idGrupo");

if(nombreArchivo==null) nombreArchivo = "dispersionEmpresa.pdf";

String folio = request.getParameter("folio");
String contrasenia = request.getParameter("contrasenia");
String monto = request.getParameter("monto");

String descripcion = "";
if(new File(rutaArchivo+nombreArchivo).exists()){

ObjUsuario objUsuario = (ObjUsuario)session.getAttribute("ObjUsuario");


ObjGrupo objGrupo= new sis.ejb.AccesoEJB().inicializaEjbGrupos().traerGrupoParaUsuarioCliente(objUsuario);

if(request.getParameter("idGrupo") != null){
    objGrupo = new sis.ejb.AccesoEJB().inicializaEjbGrupos().buscaGrupo(Integer.parseInt(idGrupo));
}

String plan = (String)request.getParameter("plan");

descripcion = "Se generó la carta de Dispersion (Cliente) "+nombreArchivo;
long hora = System.currentTimeMillis();

/*Generando la informacion para el archivo*/
File archivo = new File(rutaArchivo+nombreArchivo);
byte[] archivoEnBytes = HerramientasArchivo.getBytesFromFile(archivo);
sis.neg.NegBitacora.insertaBitacora(objUsuario.getIdUsuario(), 87, 3,objGrupo.getIdGrupo(), hora,Double.parseDouble(monto),"Folio "+ folio + " :" + descripcion, hora, hora, nombreArchivo, archivoEnBytes, plan);
boolean borrado = archivo.delete();
}else descripcion = "Error, no se ha podido generar la carta de Dispersion "+nombreArchivo;

String comision=(String)request.getParameter("comision");
String tipo = request.getParameter("tipo");
String tipoLiq = request.getParameter("tipoLiq");
String operacion = request.getParameter("operacion");
String descripcion2 = request.getParameter("descripcion");


response.sendRedirect("aplicarProcesoDispersion2.jsp?comision="+comision+"&tipo="+tipo+"&tipoLiq="+tipoLiq+"&operacion="+operacion+"&plan="+request.getParameter("plan")+"&folio="+folio+"&contrasenia="+contrasenia+"&descripcion="+descripcion2+"&monto="+monto);
%>
