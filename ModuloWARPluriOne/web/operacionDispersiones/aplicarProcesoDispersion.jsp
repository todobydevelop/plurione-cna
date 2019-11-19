<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*,java.io.*,sis.dat.*" session="true"%>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
String conComision=(String)request.getParameter("comision");
String lista[] =(String[]) session.getAttribute("lista");
int idGrupo = objGrupo.getIdGrupo();
String nombreArchivo = "dispersion.xls";
////////////////////////////////////////////////////
StringBuffer pasarParametros = new  StringBuffer();

for(int i=0; i<lista.length; i++){
    pasarParametros.append("&lista="+lista[i]);
}
////////////////////////////////////////////////////
String listaNombre[] =request.getParameterValues("nombre");
StringBuffer sbListaNombre = new  StringBuffer();
if(listaNombre !=null){
    for(int i=0; i<listaNombre.length; i++){
        sbListaNombre.append("&nombre="+listaNombre[i]);
    }
}
////////////////////////////////////////////////////
String acumuladoP = request.getParameter("Acumulado");
///////////////////////////
String montoPrestamoA[] =request.getParameterValues("montoPrestamo");
StringBuffer sbMontoPrestamo = new  StringBuffer();
if(montoPrestamoA !=null){
    for(int i=0; i<montoPrestamoA.length; i++){
        sbMontoPrestamo.append("&montoPrestamo="+montoPrestamoA[i]);
    }
}

int numParticipantes = lista.length;

String descripcion = "";
double montoTotal = 0;
String cad = "";
boolean errorInsertarDatos = false;
Hashtable aplicaDisperion = null;

String tipo = request.getParameter("tipo");
String operacion = request.getParameter("operacion");
String comision = request.getParameter("comision");
String tipoLiq = request.getParameter("tipoLiq");

Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(idGrupo);

String correosDeParametro = (String) parametros.get("150");


ObjUsuario usuario = null;
Vector usuarios = new sis.ejb.AccesoEJB().inicializaEjbUsuarios().traerTodosLosUsuariosParaGrupo(2,objGrupo.getIdGrupo());
usuario = (ObjUsuario)usuarios.elementAt(0);

sis.ejb.EjbPrestamosRemote epr = new sis.ejb.AccesoEJB().inicializaEjbPrestamos();
boolean envio = false;

if(operacion.equals("0")){
    descripcion = "Se generó carta de dispersión de "+ (numParticipantes-1) +" participantes";
    String montoPrestamo[] =(String[]) session.getAttribute("montoPrestamo");

    try{
            aplicaDisperion = new sis.ejb.AccesoEJB().inicializaEjbLiquidaciones().aplicarDispersiones2(lista, montoPrestamo, conComision, idGrupo, 1, tipoLiq, tipo);
    }catch (Exception e){
        errorInsertarDatos = true;
    }

    String folio = "SIN FOLIO";
    String password = "NO HAY PASSWORD";
    String strMonto = "";
    String errorDispersion = "";
    
    String msgError = "";
    
    if(aplicaDisperion!=null){
        folio = (String)aplicaDisperion.get("folio");
        password = (String)aplicaDisperion.get("password");
        strMonto = (String)aplicaDisperion.get("monto");
        errorDispersion = (String)aplicaDisperion.get("error");
        
        if(folio==null){
            errorInsertarDatos = true;
            msgError = "No se gener&oacute; folio. Imposible generar la carta.";
        }
        
        if(errorDispersion!=null && errorDispersion.length()>0){
            errorInsertarDatos = true;
            msgError = errorDispersion;
        }
    }else{
            errorInsertarDatos = true;
            msgError = "No se termin&oacute; el proceso de dispersi&oacute;n. Imposible generar la carta.";
    }

    if(!errorInsertarDatos){
            double monto = strMonto != null ? Double.parseDouble(strMonto) : 0;
    if(tipo.equals("0")){
        cad = new NegInformacionMail().completaInformacionMailDispersiones(objGrupo.getNombre(), folio, password, (""+(numParticipantes-1)), monto, parametros);
    }else{
        cad = new NegInformacionMail().completaInformacionMailDispersiones(objGrupo.getNombre(), folio, password, (""+(numParticipantes-1)), monto, parametros);
    }

    try{
        if(operacion.equals("0")){
            epr.enviarMail("200.57.71.82","sistemaFondos@monex.com.mx",usuario.getDireccionCorreo(),"jcardenas@monex.com.mx","Envio de Dispersión - Sistema Fondos", cad,correosDeParametro.trim());
        }else{
            epr.enviarMail("200.57.71.82","sistemaFondos@monex.com.mx",usuario.getDireccionCorreo(),"jcardenas@monex.com.mx","Envio de Traspasos a Cuenta de la Empresa - Sistema Fondos", cad,correosDeParametro.trim());
        }
    }catch(Exception e){
        envio = false;
        e.printStackTrace();
    }

////////////////////////////////////////////////////////////////////////////////
String confirmacion = null;
String tipoCarta = request.getParameter("tipoCarta");
new sis.neg.NegDatosDeEncabezadoMenuAdministrador().actualizaDatos(objGrupo,1, plan, objUsuario, session);
/*SECCION DEL REGISTRO DE CARTAS EN PDF*/
response.sendRedirect("/"+sis.neg.NegConstantes.CONTEXTO_PUBLICO+"/operacionDispersiones/pagCartaDispersionGeneral.jsp?comision="+comision+"&tipoLiq="+tipoLiq+"&tipo="+tipo+"&operacion="+operacion+"&plan="+request.getParameter("plan")+"&guardar=si"+"&descripcion="+descripcion+"&folio="+folio+"&contrasenia="+password+"&monto="+monto+"&idGrupo="+objGrupo.getIdGrupo()+"&idUsuario="+objUsuario.getIdUsuario()+pasarParametros.toString()+sbListaNombre.toString()+"&Acumulado="+acumuladoP+sbMontoPrestamo.toString()+"&visualizacionCarta="+parametros.get("201"));
%>
<%
}else{%>
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>ERROR - APLICAR PROCESO DE DISPERSION</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
                            <TR><TD CLASS="instruccion" BGCOLOR="#C9E0ED">Ocurri&oacute; un Error al aplicar la dispersi&oacute;n, verificar que el contrato sea válido.</TD></TR>
                            <TR><TD CLASS="instruccion" BGCOLOR="#C9E0ED"><%=msgError%></TD></TR>
				<TR><TD align="center"><a href="validacionCifras.jsp?plan=<%=plan%>&tipo=<%=tipo%>&operacion=<%=operacion%>"><img alt="" src="../imagenes/botonRegresar.gif" border="0"/></a></TD></TR>
			</TABLE>
			</CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</CENTER>
<%}
}else{
    descripcion = "Se solicitó el traspaso para "+ (numParticipantes-1) +" participantes";
    String montoPrestamo[] =(String[]) session.getAttribute("montoPrestamo");
    String monto[] =(String[]) session.getAttribute("montos");
    Hashtable completarInformacion = null;

    double montoComision = 0;
    if (((String)(parametros.get("146"))).equals("Si")){
        montoComision = (Double.parseDouble((String) parametros.get("147")));
    }


    if(tipo.equals("0")){
        completarInformacion = new NegInformacionMail().completaInformacionMailTraspasos(objGrupo.getNombre(), lista, monto, "Liquidación",""+montoComision);
        cad = (String)completarInformacion.get("cadCorreo");

        for(int h=0; h<monto.length; h++){
            montoTotal += Double.parseDouble(monto[h]);
        }

    }else{
        completarInformacion = new NegInformacionMail().completaInformacionMailTraspasos(objGrupo.getNombre(), lista, montoPrestamo, "Préstamo",""+montoComision);
        cad = (String)completarInformacion.get("cadCorreo");

        for(int h=0; h<montoPrestamo.length; h++){
            montoTotal += Double.parseDouble(montoPrestamo[h]);
        }
    }

    try{
        if(operacion.equals("0")){
            epr.enviarMail("200.57.71.82","sistemaFondos@monex.com.mx",usuario.getDireccionCorreo(),"jcardenas@monex.com.mx","Envio de Dispersión - Sistema Fondos", cad,correosDeParametro.trim());
        }else{
            epr.enviarMail("200.57.71.82","sistemaFondos@monex.com.mx",usuario.getDireccionCorreo(),"jcardenas@monex.com.mx","Envio de Traspasos a Cuenta de la Empresa - Sistema Fondos", cad,correosDeParametro.trim());
        }
    }catch(Exception e){
        envio = false;
        e.printStackTrace();
    }

    long hora = System.currentTimeMillis();
    String cadBitacora = "Se realizó el traspaso para "+ (numParticipantes-1) +" participantes";
    cadBitacora += "<BR>" + (String)completarInformacion.get("cadBitacora");

    sis.neg.NegBitacora.insertaBitacora(objUsuario.getIdUsuario(), 88, 3,objGrupo.getIdGrupo(),hora,montoTotal,cadBitacora, hora, hora, request.getParameter("plan"));


    session.removeAttribute("montoPrestamo");
    session.removeAttribute("montos");
%>
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>APLICAR PROCESO DE DISPERSION</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
				<TR><TD CLASS="instruccion" BGCOLOR="#C9E0ED"><%=descripcion%></TD></TR>
				<TR><TD align="center"><a href="validacionCifras.jsp?plan=<%=request.getParameter("plan")%>&tipo=<%=tipo%>&operacion=<%=operacion%>"><img alt="" src="../imagenes/botonRegresar.gif" border="0"/></a></TD></TR>
			</TABLE>
			</CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</CENTER>
<%}%>
<%@ include file="../operacion/base.jsp" %>