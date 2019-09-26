<%//@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*,com.monex.infraestructura.aplicacion.*" session="true"%>
<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true"%>
<!--
HABILITAR MONEX-->
<%//@ taglib uri="Aplicacion" prefix="Monex"%>

<!--
<Monex:FrmSesion funcion="778" permisos="true"/>
<Monex:FrmGetSession id="usuario" tipo="com.monex.infraestructura.aplicacion.UsuarioVO" nombre="Usuario" campo="sCveUsuario" imprime="false" incluir="true"/>
-->
<%
	/*DESHABILITAR PARA MONEX*/
String usr = request.getParameter("usr");
	/*HABILITAR PARA MONEX*/
	//String usr = usuario.sCveUsuario;

	String psw = request.getParameter("psw");

	ObjUsuario objUsuario = new NegEntrar().verificar(usr,psw,session);

	if(objUsuario != null  && (objUsuario.getTipo()== 1 || objUsuario.getTipo()== 2 || objUsuario.getTipo()== 5|| objUsuario.getTipo()== 6 || objUsuario.getTipo()== sis.neg.NegConstantes.TIPO_USUARIO_EJECUTIVO_CUENTA_AP )){
		sis.neg.NegBitacora.insertaBitacora(objUsuario.getIdUsuario(),1,1,0,new Date().getTime(),-999,"Acceso al sistema con usr:" + usr + " psw: " + psw + " de la direccion: " + request.getRemoteAddr() + " " + request.getRemoteHost() + " " + request.getRemoteUser() + " " + request.getRequestURL(),-999,-999,"0");
		%><jsp:forward page="seleccionPlan.jsp"></jsp:forward><%
	}else{
		sis.neg.NegBitacora.insertaBitacora(0,1,1,0,new Date().getTime(),-999,"Intento de acceso con usr:" + usr + " psw: " + psw + " de la direccion: " + request.getRemoteAddr() + " " + request.getRemoteHost() + " " + request.getRemoteUser() + " " + request.getRequestURL(),-999,-999,"0");
		%><jsp:forward page="sinAcceso.jsp"></jsp:forward><%
}%>
