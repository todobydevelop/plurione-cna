<%@page contentType="text/html" language="java" import="sis.obj.*,java.util.*,java.io.*,sis.neg.*"%>
<%
ResourceBundle texto = ResourceBundle.getBundle("sis.pro.rutas");
String rutaArchivo = texto.getString("rutaArchivosLiquidaciones");

String nombreArchivo = (String)request.getParameter("nombreArchivo");
if(nombreArchivo==null) nombreArchivo = "dispersionEmpresa.pdf";

String folio = request.getParameter("folio");
String contrasenia = request.getParameter("contrasenia");
String monto = request.getParameter("monto");

String descripcion = "";
StringBuffer pasarParametros = new  StringBuffer();
StringBuffer sbListaNombre = new  StringBuffer();
StringBuffer sbMontoPrestamo = new  StringBuffer();

String acumuladoP = request.getParameter("Acumulado");
if(new File(rutaArchivo+nombreArchivo).exists()){

//INICIO CODIGO REEMPLAZADO
int idUsuario = Integer.parseInt((String)request.getParameter("idUsuario"));
int idGrupo = Integer.parseInt((String)request.getParameter("idGrupo"));
String plan = (String)request.getParameter("plan");

String lista[] =request.getParameterValues("lista");

for(int i=0; i<lista.length; i++){
    pasarParametros.append("&lista="+lista[i]);
}
/////////////////////////////////////////////////////
String listaNombre[] =request.getParameterValues("nombre");
if(listaNombre !=null){
    for(int i=0; i<listaNombre.length; i++){
        sbListaNombre.append("&nombre="+listaNombre[i]);
    }
}
////////////////////////////////////////////////////
String montoPrestamo[] =request.getParameterValues("montoPrestamo");
if(montoPrestamo !=null){
    for(int i=0; i<montoPrestamo.length; i++){
        sbMontoPrestamo.append("&montoPrestamo="+montoPrestamo[i]);
    }
}
///////////////////////////

//FIN CODIGO REEMPLAZADO

descripcion = "Se generó la carta de Dispersion (Analista) "+nombreArchivo;
long hora = System.currentTimeMillis();

/*Generando la informacion para el archivo*/
File archivo = new File(rutaArchivo+nombreArchivo);
byte[] archivoEnBytes = HerramientasArchivo.getBytesFromFile(archivo);
sis.neg.NegBitacora.insertaBitacora(idUsuario, 87, 3,idGrupo, hora,Double.parseDouble(monto),"Folio "+ folio + " :" + descripcion, hora, hora, nombreArchivo, archivoEnBytes, plan);
boolean borrado = archivo.delete();
}else descripcion = "Error, no se ha podido generar la carta de Dispersion "+nombreArchivo;

String comision=(String)request.getParameter("comision");
String tipo = request.getParameter("tipo");
String tipoLiq = request.getParameter("tipoLiq");
String operacion = request.getParameter("operacion");
String descripcion2 = request.getParameter("descripcion");


response.sendRedirect("/"+sis.neg.NegConstantes.CONTEXTO_PRIVADO+"/operacionDispersiones/aplicarProcesoDispersion2.jsp?comision="+comision+"&tipo="+tipo+"&tipoLiq="+tipoLiq+"&operacion="+operacion+"&plan="+request.getParameter("plan")+"&folio="+folio+"&contrasenia="+contrasenia+"&descripcion="+descripcion2+"&monto="+monto+pasarParametros.toString()+sbListaNombre.toString()+sbListaNombre.toString()+"&Acumulado="+acumuladoP+sbMontoPrestamo.toString());
%>
