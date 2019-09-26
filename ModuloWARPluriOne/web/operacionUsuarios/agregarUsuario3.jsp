<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,sis.mbd.*,java.util.*" session="true" %>

<% request.setAttribute("swf", "../operacionUsuarios/menuUsuariosFA.swf"); %>
<SCRIPT LANGUAGE="JavaScript">

function generaLogin(nombre){
	var chars = "";
	var logon="";
	var cadenas=nombre.split(" ");
	if (cadenas.length!=0){
		nombre="";
		for (var index=0; index<cadenas.length;index++){
			nombre=nombre.concat(cadenas[index]);
		}
	}

	var charIni=nombre;

	if (charIni.length!=0){
	var randomstring = '';
		if (charIni.length>=4){
			var string_length = 4;
			charIni=charIni.substring(0,4);
			chars="01234";
		}else{
			var string_length = 6;
			charIni=charIni.substring(0,2);
			chars="0123456";
		}

		for (var i=0; i<string_length; i++) {
			var rnum = Math.floor(Math.random() * chars.length);
			randomstring += chars.substring(rnum,rnum+1);
		}

		logon=charIni.concat(randomstring)
		document.frmUsuario3.login.value =logon.toLowerCase();
		document.frmUsuario3.password.value =logon.toLowerCase();
                generaClaveOp();
	}

}

function generaClaveOp(){
	var aleat = Math.round(Math.random() * 9999999);
	aleat += 10000000;
	document.frmUsuario3.claveOp.value =aleat;
}

</SCRIPT>

<%@ include file="../operacion/menu.jsp"%>
<%
	Vector ejecutivosCuenta = new sis.ejb.AccesoEJB().inicializaEjbUsuarios().traerTodosLosUsuarios(2);
	String nombre = request.getParameter("nombre");
	String login = request.getParameter("login");
	String password= request.getParameter("password");
	String direccionCorreo = request.getParameter("direccionCorreo");
	String telefono = request.getParameter("telefono");
	String mensaje = request.getParameter("mensaje");
	if(nombre == null) nombre="";
	if(login == null) login="";
	if(password == null) password="";
	if(direccionCorreo == null) direccionCorreo="";
	if(telefono == null) telefono="";
	if(mensaje == null) mensaje="";
        Hashtable parametros   = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());

%>


<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>AGREGAR CLIENTE A</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>

			<FORM name="frmUsuario3" METHOD="POST" ACTION="agregarUsuarioConfirmado3.jsp">
				<CENTER>
				<TABLE>
					<TR>
						<TD colspan="2"><p align="center"><strong><font color="#FFFFFF" size="6" face="'Trebuchet MS', Arial, Helvetica, sans-serif">Agregar Administrador</font></strong><p align="center"></TD>
					</TR>
					<TR>
						<TD CLASS="instruccion" colspan="2"><%=mensaje%></TD>
					</TR>
					<TR>
						<TD CLASS="campo">Nombre:</TD>
						<TD><input name="nombre" type="text" size="50" value="<%=nombre%>"></TD>
					</TR>
					<TR>
						<TD CLASS="campo">Login:</TD>
						<TD><input name="login" type="text" size="8" value="<%=login%>">
							<input name="gLogin" type="button" value="Genera Login y Password" onClick="generaLogin(nombre.value);"/>
						</TD>
					</TR>
					<TR>
						<TD CLASS="campo">Password:</TD>
						<TD><input name="password" type="password" size="8">
						</TD>

					</TR>
					<TR>
						<TD CLASS="campo">Clave de Operaci&oacute;n:</TD>
						<TD><input name="claveOp" type="password" size="8">
						</TD>

					</TR>
					<TR>
						<TD CLASS="campo">Correo Electr&oacute;nico:</TD>
						<TD><input name="direccionCorreo" type="text" size="50" value="<%=direccionCorreo%>"></TD>
					</TR>
					<TR>
						<TD CLASS="campo">Tel&eacute;fono:</TD>
						<TD><input name="telefono" type="text" size="20" value="<%=telefono%>"></TD>
					  </TR>
					<TR>
						<TD CLASS="campo">Tipo:</TD>
						<TD>Cliente A<input name="tipo" type="hidden" value="3"></TD>
					 </TR>
                                         <%if(((String)parametros.get("254")).equals("Si")){%>
                                        <TR>
						<TD CLASS="campo">Nivel de autorización:</TD>
                                                <TD>
                                                    <SELECT name="nivelAutorizacion">
                                                        <%for(int i=0; i<NegConstantes.TIPO_DE_AUTORIZACION.length; i++ ){ %>
                                                        <OPTION value="<%=NegConstantes.TIPO_DE_AUTORIZACION[i]%>"><%=NegConstantes.TIPO_DE_AUTORIZACION[i]%></OPTION>
                                                        <%}%>
                                                    </SELECT>
                                                </TD>
					</TR>
                                        <%}%>
                                         <TR>
						<TD COLSPAN="2">&nbsp;</TD>
					 </TR>
					<TR>
						<TD colspan="2" ALIGN="center">
                            <input type="image" src="../imagenes/botonEnviar.gif" VALUE="Enviar" id="elBoton" name="elBoton">
                            &nbsp;&nbsp;
							<A HREF="administracionUsuarios3.jsp"><img src="../imagenes/botonRegresar.gif" border="0" /></A>
						</TD>
					</TR>
				</TABLE>
			  </CENTER>
			</FORM>

			<BR>
		</TD>
	</TR>
</TABLE>
</CENTER>

<%@ include file="../operacion/base.jsp" %>
