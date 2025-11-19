<%@ page contentType="text/html" language="java"
import="sis.obj.*,sis.mbd.*,java.util.*,java.text.*,sis.neg.*" session="true"%>

<%
	String plan = request.getParameter("plan");
	if(plan.equals("1"))request.setAttribute("swf", "../participantes/menuFondodeAhorroParticipante.swf");
	else if(plan.equals("3")||plan.equals("4"))request.setAttribute("swf", "../participantes/menuCajadeAhorroParticipante.swf");
%>
<%@ include file="../participantes/menu.jsp" %>
<%
ObjGrupo objGrupo= new sis.ejb.AccesoEJB().inicializaEjbGrupos().buscaGrupo(objParticipante.getIdGrupo());
int idParticipante = objParticipante.getIdParticipante();

ResourceBundle texto 	= ResourceBundle.getBundle("sis.pro.rutas");
String dirWeb 			= texto.getString("dirWeb");
String dirInterno 			= texto.getString("dirInterno");
Hashtable nombresImagenes = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerNombresImagenes();
Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());

Date fecha = new Date();
long hi=new Date().getTime();
DigitoVerificador digitoVerificador = new DigitoVerificador();
String fechaAMostrar =  HerramientasFecha.convierteLongACadenaMesDiaAnio(hi);
Vector v= new sis.ejb.AccesoEJB().inicializaEjbUsuarios().traerTodosLosUsuariosParaGrupo("2,"+sis.neg.NegConstantes.TIPO_USUARIO_EJECUTIVO_CUENTA_AP,objGrupo.getIdGrupo());
ObjUsuario ou=(ObjUsuario)(v.elementAt(0));

		String textoPlan = "";
        String textoPlan2 = "";
//		"Sin información de Salario","Con información de Salario","Monex", "Monex Multiplan", "Fonac"};
		if(plan.equals("1")){
			textoPlan = "Fondo de Ahorro";
            textoPlan2 = "Fondos de Ahorro";
			if(((String)parametros.get("59")).equals("4")){
				textoPlan = "Fonac";
                textoPlan2 = "Fonac";
			}
		}
		else if(plan.equals("2")){
          textoPlan = "Pensiones";
          textoPlan2 = "Pensiones";
        }
		else if(plan.equals("3")){
			textoPlan = "Caja de Ahorro";
            textoPlan2 = "Cajas de Ahorro";
			if(((String)parametros.get("59")).equals("3")|((String)parametros.get("59")).equals("6")){
				textoPlan = "Caja de Ahorro Flexible";
                textoPlan2 = "Caja de Ahorro Flexible";
			}
		}else if(plan.equals("4")){
                    textoPlan = "Plan Educacional";
                    textoPlan2 = "Plan Educacional";
		}

%>
<CENTER>
<TABLE WIDTH="90%">
	<TR>
		<TD><IMG src="<%=dirWeb+"plecaSuperior.gif"%>" width="750" height="38" alt=""></TD>
	</TR>
	<TR>
		<TD width="26%" height="1">
			<TABLE WIDTH="100%" HEIGHT="1">
				<TR>
					<TD width="26%" height="1"><IMG border="0" src=<%=dirWeb + "logoPluri.gif"%> ></TD>
					<TD width="26%" height="1"><IMG border="0" src=<%=dirInterno + nombresImagenes.get(""+objGrupo.getIdGrupo())%> align="right"></TD>
				</TR>
			</TABLE>
		</TD>
	</TR>
	<TR>
		<TD>
			<P align="justify"><BR>
				<FONT FACE='Trebuchet MS', Arial, Helvetica, sans-serif>Fecha: <%=fechaAMostrar%></FONT><BR><BR>
				<FONT FACE='Trebuchet MS', Arial, Helvetica, sans-serif>Estimado(a):</FONT><BR><BR>
				<FONT FACE='Trebuchet MS', Arial, Helvetica, sans-serif>  <%=objParticipante.getNombre()%>  </FONT><BR><BR><BR>
				<FONT FACE='Trebuchet MS', Arial, Helvetica, sans-serif>Por medio de la presente le damos la más cordial bienvenida y al mismo tiempo le damos a conocer las características de los nuevos servicios que Corporativo de Negocios y Administracion le ofrecerá a usted a partir de hoy. Las principales ventajas dentro de este nuevo esquema de administración integral de <%=textoPlan%> con las que usted contara son las siguientes:</FONT><BR><BR><BR>
					<UL>
						<LI><FONT FACE='Trebuchet MS', Arial, Helvetica, sans-serif>Administración de su <%=textoPlan%> de forma individualizada y personalizada.</FONT>
						<LI><FONT FACE='Trebuchet MS', Arial, Helvetica, sans-serif>Consulta permanente al estatus que guarda su <%=textoPlan%>,  aportaciones, rendimientos, intereses, comisiones etc.</FONT><BR>
						<LI><FONT FACE='Trebuchet MS', Arial, Helvetica, sans-serif>Para acceder a su cuenta en Internet, usted necesitará entrar a nuestro sitio <B><a href="https://corporativo-ag.com.mx">corporativo-ag.com.mx</a></B> e ingresar su nombre de usuario (LOGIN) y su contraseña (PASSWORD), mismos que encontrará al pie de esta hoja.</FONT><BR>
					</UL>
				<FONT FACE='Trebuchet MS', Arial, Helvetica, sans-serif>Quedamos a sus órdenes para cualquier duda o comentario al respecto sobre el manejo de su <%=textoPlan%> en el teléfono <%=ou.getTelefono()%> o al 01-800-746-6639 (opción 2) sin costo desde el interior del país.</FONT><BR><BR><BR><BR>
				<FONT FACE='Trebuchet MS', Arial, Helvetica, sans-serif>ATENTAMENTE</FONT><BR><BR><BR>
				<FONT FACE='Trebuchet MS', Arial, Helvetica, sans-serif>  <%=ou.getNombre()%>
				</FONT><BR>
				<FONT FACE='Trebuchet MS', Arial, Helvetica, sans-serif>Analista de <%=textoPlan2%></FONT><BR>
				<FONT FACE='Trebuchet MS', Arial, Helvetica, sans-serif>  <%=ou.getDireccionCorreo()%>
				</FONT></BR></BR>
		</TD>
	</TR>
	<TR>
		<TD>
			<HR>
		</TD>
	</TR>
	<TR>
		<TABLE WIDTH="90%">
			<TR>
				<TD align="right" colspan="2"><FONT FACE='Trebuchet MS', Arial, Helvetica, sans-serif SIZE=2><B>Login:   <%=objParticipante.getLogin()%>	</B></FONT></TD>
			</TR>
			<TR>
				<TD align="right" colspan="2"><FONT FACE='Trebuchet MS', Arial, Helvetica, sans-serif SIZE=2><B>Password:   <%=objParticipante.getPassword()%>	</B></FONT></TD>
			</TR>
		  <%if(!(objUsuario.getTipo()==3 || objUsuario.getTipo()==4)){
		  if(((String)parametros.get("59")).equals("3")|((String)parametros.get("59")).equals("6")){%>
		  <TR>
			  <TD align="left" colspan="2"><FONT FACE='Trebuchet MS', Arial, Helvetica, sans-serif SIZE=2>Las <B>"referencias o conceptos"</B> siguientes son requeridos para efectuar depósitos bancarios referenciados por concepto de sus aportaciones extraordinarias.</FONT></TD>
		  </TR>
		  <%

			if(((String)parametros.get("59")).equals("3")|((String)parametros.get("59")).equals("6")){
              String numReferencias	= (String)parametros.get("77");
              String claveReferencia = "0" + digitoVerificador.completaReferencia((String)parametros.get("7"));
              String claveReferencia2 = "";
              if(((String)parametros.get("75")).equals("idParticipante")) claveReferencia2 = digitoVerificador.obtenReferenciaConDigito(""+objParticipante.getIdParticipante());
              else if(((String)parametros.get("75")).equals("claveParticipante")) claveReferencia2 = digitoVerificador.obtenReferenciaConDigito(objParticipante.getClave());
              if(((String)parametros.get("77")).equals("1")) claveReferencia+=claveReferencia2;
              %>

              <TR>
                <TD align="left"></TD>
                <TD align="right"><FONT FACE='Trebuchet MS', Arial, Helvetica, sans-serif SIZE=2><B>Referencia:   <%=claveReferencia%> </B></FONT></TD>
              </TR>
			<%if(((String)parametros.get("77")).equals("2")){%>
            <TR>
				<TD align="left">&nbsp;</TD>
				<TD align="right"><FONT FACE='Trebuchet MS', Arial, Helvetica, sans-serif SIZE=2><B>Referencia2 o Concepto:   <%=claveReferencia2%> </B></FONT></TD>
			</TR>
			<%
			}
          }}}//Fin del if de parametro depositos extraordinarios%>
		</TABLE>
	</TR>
</TABLE>
</CENTER>
<%@ include file="../participantes/base.jsp" %>
