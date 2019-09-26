<%@page contentType="text/html" language="java" import="sis.obj.*,java.util.*,java.io.*,sis.neg.*" session="true"%>
<%
ResourceBundle texto = ResourceBundle.getBundle("sis.pro.rutas");
String rutaArchivo = texto.getString("rutaArchivosLiquidaciones");
String nombreArchivo = (String)request.getParameter("nombreArchivo");
if(nombreArchivo==null) nombreArchivo = "dispersionEmpresa.pdf";

    String infoPeriodo = request.getParameter("infoPeriodo");
    String infoPayments = request.getParameter("infoPayments");
    String infoDescuento = request.getParameter("infoDescuento");
    String infoAguinaldo = request.getParameter("infoAguinaldo");
    String infoFondoAhorro = request.getParameter("infoFondoAhorro");
    String idGrupo = request.getParameter("idGrupo");
    String idParticipante = request.getParameter("idParticipante");
    String plan = request.getParameter("plan");


    String numeroPagos = "1";
	if(request.getParameter("numeroPagos") != null) numeroPagos = request.getParameter("numeroPagos");
        //String numeroPagos = request.getParameter("numeroPagos");
	String cantidad = request.getParameter("cantidad");
	String formaDeposito = request.getParameter("formaDeposito");
	String correo= request.getParameter("correo");
	String telefono= request.getParameter("telefono");
	String insertaPrestamo = request.getParameter("insertaPrestamo");
	String maximoAPrestar = request.getParameter("maximoAPrestar");
        String opcionesDePago = request.getParameter("opcionesDePago");
%>

<%
String descripcion = "";
if(new File(rutaArchivo+nombreArchivo).exists()){

descripcion = "Se generó la carta de pagos (participante) "+nombreArchivo;
long hora = System.currentTimeMillis();

/*Generando la informacion para el archivo*/
File archivo = new File(rutaArchivo+nombreArchivo);
//System.out.println("rutaArchivo+nombreArchivo:" + (rutaArchivo+nombreArchivo));
byte[] archivoEnBytes = HerramientasArchivo.getBytesFromFile(archivo);
sis.neg.NegBitacora.insertaBitacora(1, 101, 3,Integer.parseInt(idGrupo), hora,Double.parseDouble("0"),descripcion, hora, hora, nombreArchivo, archivoEnBytes, plan);
//boolean borrado = archivo.delete();
}else descripcion = "Error, no se ha podido generar la carta "+nombreArchivo;

response.sendRedirect("enviaSolicitudPrestamoUnivConf.jsp?idGrupo="+idGrupo+"&idParticipante="+idParticipante+"&plan="+plan+"&numeroPagos="+numeroPagos+"&cantidad="+cantidad+"&formaDeposito="+formaDeposito+"&correo="+correo+"&telefono="+telefono+"&insertaPrestamo="+insertaPrestamo+"&maximoAPrestar="+maximoAPrestar+"&opcionesDePago="+opcionesDePago);
%>
