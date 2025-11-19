<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,sis.mbd.*,java.util.*,java.text.SimpleDateFormat,java.text.DateFormat" session="true" %>
<html>
<head>
<script language="Javascript">

function imprSelec()
{
document.getElementById("panel").style.display = "none";
document.getElementById("pane2").style.display = "none";
window.print();
}
</script>
<style type="text/css">
.text1{
    font-family: 'Trebuchet MS' Arial Helvetica sans-serif;
    font-size: 9pt;
}
.text2{
    font-family: 'Trebuchet MS' Arial Helvetica sans-serif;
    font-size: 7pt;
    <%--
    border-top: 1px solid #000000;
    padding: 0 35px; --%>
}
</style>
</head>
<title>
Cartas de Bienvenida
</title>
<body>
<CENTER>
<%
	ObjUsuario objUsuario = (ObjUsuario)session.getAttribute("ObjUsuario");
	if(objUsuario != null){

		String strIdGrupo = request.getParameter("idGrupo");
		String plan = request.getParameter("plan");
		int idGrupo = Integer.parseInt(strIdGrupo);
                Vector listaParticipantes = null;
                if(request.getParameter("idsResultado") != null) { // Filtrado
                    String idsResultado = request.getParameter("idsResultado");
                    listaParticipantes  = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().traerSeccionParticipantesYcuentasDeUnGrupoFiltroIDS(idGrupo, plan, 1, 500, idsResultado)[0];
                } else { // Todos
                    listaParticipantes = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().traerTodosLosParticipantesActivosDeUnGrupo(idGrupo, plan);
                }

		ObjGrupo objGrupo = (ObjGrupo)session.getAttribute("ObjGrupo");
                if(request.getParameter("idGrupo")!=null){
                    objGrupo = new sis.ejb.AccesoEJB().inicializaEjbGrupos().buscaGrupo(Integer.parseInt(request.getParameter("idGrupo")) );
                }

		ResourceBundle texto 	= ResourceBundle.getBundle("sis.pro.rutas");
		String dirWeb 			= texto.getString("dirWeb");
		String dirInterno 			= texto.getString("dirInterno");
		//String idParticipante = request.getParameter("idParticipante");

		Hashtable nombresImagenes = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerNombresImagenes();
		Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());

            boolean sePublicanExt = false;
            if (objUsuario.getTipo() == 3 || objUsuario.getTipo() == 4) {
                if (((String) parametros.get("164")).equals("No")) {//Si no hay confidencialidad
                    sePublicanExt = true;
                }
            } else {
                sePublicanExt = true;
            }

//		ObjParticipante objParticipante = new ObjParticipante();
//		objParticipante = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().buscaParticipante(Integer.parseInt(idParticipante));

		for(int participanteActual = 0; participanteActual < listaParticipantes.size(); participanteActual++)
		{
			ObjParticipante  objParticipante = (ObjParticipante)listaParticipantes.get(participanteActual);
			if(objParticipante != null)
			{

		DigitoVerificador digitoVerificador = new DigitoVerificador();

		long hi = new Date().getTime();
                Date fecha = new Date(hi);
		String fechaAMostrar =  HerramientasFecha.fechaDiaMesAnio(fecha);
		Vector v= new sis.ejb.AccesoEJB().inicializaEjbUsuarios().traerTodosLosUsuariosParaGrupo("2,"+sis.neg.NegConstantes.TIPO_USUARIO_EJECUTIVO_CUENTA_AP,objGrupo.getIdGrupo());

		ObjUsuario ou=(ObjUsuario)(v.elementAt(0));

		int idUsuario = 0;
		if(request.getParameter("idUsuario") != null)
		idUsuario = Integer.parseInt(request.getParameter("idUsuario"));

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
		}else if(plan.equals("2")){
                    textoPlan = "Pensiones";
                    textoPlan2 = "Pensiones";
                }else if(plan.equals("3")){
                    textoPlan = "Caja de Ahorro";
                    textoPlan2 = "Cajas de Ahorro";
                    if(((String)parametros.get("59")).equals("3")|((String)parametros.get("59")).equals("6")){
                    textoPlan = "Caja de Ahorro Flexible";
                    textoPlan2 = "Cajas de Ahorro Flexible";
		}
		}else if(plan.equals("4")){
                    textoPlan = "Plan Educacional";
                    textoPlan2 = "Plan Educacional";
		}
        String password = objParticipante.getPassword();
        //if(objUsuario.getTipo()==3 || objUsuario.getTipo()==4) password = objParticipante.getPasswordOriginal();
if(!(((objParticipante.getClave() == "999999999") | (objParticipante.getNombre().equals("PARTICIPANTE EMPRESA"))) & ((String)parametros.get("59")).equals("4"))){
%>

<TABLE WIDTH="90%" >
	<TR>
		<TD><IMG src="<%=dirWeb+"plecaSuperior.gif"%>" width="600" height="38" alt=""></TD>
	</TR>
	<TR>
		<TD width="26%" height="1">
			<TABLE WIDTH="100%" HEIGHT="1">
				<TR>
					<TD width="26%" height="1"><IMG border="0" src=<%=dirWeb + "logoPluri.gif"%> ></TD>
					<TD width="26%" height="1"><IMG border="0" src=<%=dirInterno + nombresImagenes.get(""+objGrupo.getIdGrupo())%> align="right" alt=""> </TD>
				</TR>
			</TABLE>
		</TD>
	</TR>
	<TR>
		<TD>
          <P align="right">
          <span class="text1">Fecha: <%=fechaAMostrar%></span>
          </p>
			<P align="justify">
				<span class="text1">Estimado(a):</span>
				<span class="text1">  <%=objParticipante.getNombre()%>  </span><BR><BR>
                <% if(((String)parametros.get("59")).equals("3")|((String)parametros.get("59")).equals("6")){ %>
                <span class="text2">
                  <%= ((String) parametros.get("121")).replaceAll("\n","<br/>") %><br />
                </span>
                <%} else {%>
				<span class="text1">Por medio de la presente le damos la más cordial bienvenida y al mismo tiempo le damos a conocer las características de los nuevos servicios que Corporativo de Negocios y Administracion le ofrecerá a usted a partir de hoy. Las principales ventajas dentro de este nuevo esquema de administración integral de <%=textoPlan%> con las que usted contar&aacute; son las siguientes:</span><BR>

		  <UL>
						<LI><P align="justify"><span class="text1">Administración de su <%=textoPlan%> de forma individualizada y personalizada.</span>
						<LI><P align="justify"><span class="text1">Consulta permanente al estatus que guarda su <%=textoPlan%>,  aportaciones, rendimientos, intereses, comisiones etc.</span><BR>
						<LI><P align="justify"><span class="text1">Para acceder a su cuenta en Internet, usted necesitará entrar a nuestro sitio <B><a href="https://corporativo-ag.com.mx">corporativo-ag.com.mx</a></B> e ingresar su nombre de usuario (LOGIN) y su contraseña (PASSWORD), mismos que encontrará al pie de esta hoja.</span><BR>
		  </UL>
		  <P align="justify">
				<span class="text1">Quedamos a sus órdenes para cualquier duda o comentario al respecto sobre el manejo de su <%=textoPlan%> en el teléfono <%=ou.getTelefono()%> o al 01-800-746-6639 (opción 2) sin costo desde el interior del país.</span><BR><BR>
				<span class="text1">ATENTAMENTE</span><BR><BR>
				<span class="text1">  <%=ou.getNombre()%>
				</span><BR>
				<span class="text1">Analista de <%=textoPlan2%></span><BR>
				<span class="text1">  <%=ou.getDireccionCorreo()%>
				</span></p>
                <% } %>

		</TD>
	</TR>
	<TR>
		<TABLE WIDTH="90%">
			<TR>
				<TD align="right" colspan="2"><span class="text2"><B>Login:<%=objParticipante.getLogin()%></B></span></TD>
			</TR>
			<TR>
				<TD align="right" colspan="2"><span class="text2"><B>Password:<%=password%></B></span></TD>
			</TR>
		  <%if(sePublicanExt){
		  if(((String)parametros.get("59")).equals("3")|((String)parametros.get("59")).equals("6")){%>
		  <TR>
		    <TD align="center" colspan="2">
				<span class="text2">
                  <B>
                    <U>AVISO IMPORTANTE
                    </U>
                  </B>
                  </span>
                  <P align="justify">
               <span class="text2">
                  <%= ((String) parametros.get("119")).replaceAll("\n","<br/>") %><br />
                </span>
                  </p>
			</TD>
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
                <TD align="center"><span class="text2"><B>VENTANILLA:</B></span></TD>
                <TD align="center"><span class="text2"><B>TRANSFERENCIA BANCARIA / SPEI</B></span></TD><BR>
              </TR>
              <TR>
                <TD align="center"><span class="text2"><B>Referencia:   <%=claveReferencia%> </B></span></TD>
                <%if(objParticipante.getSpei() == null){%>
                <TD align="center"><span class="text2"><B>No se ha registrado</B></span></TD>
                <%}else{%>
                <TD align="center"><span class="text2"><B><%=objParticipante.getSpei()%></B></span></TD>
                <%}%>

              </TR>
			<%if(((String)parametros.get("77")).equals("2")){%>
            <TR>
				<TD align="center"><span class="text2"><B>Referencia2 o Concepto:   <%=claveReferencia2%> </B></span></TD>
				<TD align="center"></TD>
				<TD align="center">&nbsp;</TD>
			</TR>
			<%
			}
          }
          %>
          <Tr>
            <TD colspan="2">
             <P align="justify">
              <span class="text2">
              <%=((String)parametros.get("120")).replaceAll("\n","<br/>") %>
              </span>
              </p>
            </TD>
          </TR>
          <%--<Tr>
            <TD align="center" colspan="2">
              <br />
              <br />
              <span class="text2">
                 __________________________________________
              </span>
            </TD>
            </tr>
            <tr>
            <TD align="center" colspan="2">
              <span class="text2">
                 Nombre y Firma
              </span>
            </TD>
          </TR>
          --%>
        <%
          }}//Fin del if de parametro depositos extraordinarios%>
		</TABLE>
	</TR>
</TABLE>
<%if(participanteActual < (listaParticipantes.size()-1)){%>
                 <BR style="PAGE-BREAK-BEFORE: always; mso-special-character: line-break" clear=all>
                 <%}%>
<%
		String descripcion = "Se consulto la carta de bienvenida del participante "+objParticipante.getNombre();
		sis.neg.NegBitacora.insertaBitacora(idUsuario, 86, 1,objParticipante.getIdGrupo(), hi, -999, descripcion, hi, new Date().getTime(),(String) session.getAttribute("plan"));
}}
		}
%>
</CENTER>
</body>
</html>
<%

}else{
	response.sendRedirect("../clientes/entradaUsuario.jsp");
	%>

<%}%>

