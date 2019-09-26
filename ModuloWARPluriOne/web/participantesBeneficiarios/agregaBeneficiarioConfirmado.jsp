<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true"%>
<%@ include file="../participantes/validaSession.jsp"   %>
<%
  if (((String) session.getAttribute("plan")).equals("1") || ((String) session.getAttribute("plan")).equals("3")) {
    request.setAttribute("swf", "../participantes/menuFondodeAhorroParticipante.swf");
  }
  if (((String) session.getAttribute("plan")).equals("2")) {
    request.setAttribute("swf", "../participantes/menuPlandePensionParticipante.swf");
  }
%>
<%@include file="../participantes/menu.jsp"%>
<%
  int idParticipante = Integer.parseInt(request.getParameter("idParticipante"));
  String plan = ((String) session.getAttribute("plan"));

  String mensaje = request.getParameter("mensaje") == null ? "" : request.getParameter("mensaje");
  String nombre = request.getParameter("nombre") == null ? "" : request.getParameter("nombre");
  String descripcion = request.getParameter("descripcion") == null ? "" : request.getParameter("descripcion");
  String strPorcentaje = request.getParameter("porcentaje") == null ? "" : request.getParameter("porcentaje");
  int indice = strPorcentaje.indexOf("%");
  indice = indice> -1 ? indice : strPorcentaje.length();
  int porcentaje = Integer.parseInt(strPorcentaje.substring(0, indice));
  Vector listaObjPC = new sis.ejb.AccesoEJB().inicializaEjbParametrosCuentas().traerParametrosDeCuenta(idParticipante, plan, "Beneficiario");
  int porcentajeTotal = 0;
  for (int i = 0; i < listaObjPC.size(); i++) {
    int idBeneficiario = Integer.parseInt(((ObjParametroCuenta) listaObjPC.get(i)).getValor());
    ObjBeneficiario objBeneficiario = new sis.ejb.AccesoEJB().inicializaEjbBeneficiarios().traerBeneficiario(idBeneficiario);
    porcentajeTotal += objBeneficiario.getPorcentaje();
  }
  porcentajeTotal += porcentaje;
  if (porcentajeTotal > 100) {
    mensaje = "El porcentaje total supera el 100%";
  }
  if (mensaje.equals("")) {
    int idTipoBeneficiario = new sis.ejb.AccesoEJB().inicializaEjbTipoParametrosCuentas().obtenerIdTipoParametroCuenta("Beneficiario");
    int idCuenta = new sis.ejb.AccesoEJB().inicializaEjbCuentas().obtieneIdCuenta(idParticipante, plan);
    ObjBeneficiario objBeneficiario = new ObjBeneficiario();
    objBeneficiario.setIdCuenta(idCuenta);
    objBeneficiario.setDescripcion(descripcion);
    objBeneficiario.setPorcentaje(porcentaje);
    objBeneficiario.setNombre(nombre);

    int idBeneficiario = new sis.ejb.AccesoEJB().inicializaEjbBeneficiarios().insertaBeneficiario(objBeneficiario);

    ObjParametroCuenta objParametroCuenta = new ObjParametroCuenta();
    objParametroCuenta.setIdCuenta(idCuenta);
    objParametroCuenta.setIdTipoParametroCuenta(idTipoBeneficiario);
    objParametroCuenta.setValor(String.valueOf(idBeneficiario));

    if (!new sis.ejb.AccesoEJB().inicializaEjbParametrosCuentas().insertarParametroCuenta(objParametroCuenta))
	{
		mensaje="Ha ocurrido un error al agregar al beneficiario<BR>";
	}

  }
if (mensaje.equals("")){
%>
<jsp:forward page="../participantesBeneficiarios/listaBeneficiarios.jsp">
	<jsp:param name="idParticipante" value="<%=idParticipante %>"/>
	<jsp:param name="plan" value="<%=plan %>"/>
</jsp:forward>
<%}else {%>
<jsp:forward page="../participantesBeneficiarios/agregarBeneficiario.jsp">
	<jsp:param name="idParticipante" value="<%=idParticipante %>"/>
	<jsp:param name="mensaje" value="<%=mensaje%>"/>
	<jsp:param name="nombre" value="<%=nombre%>"/>
	<jsp:param name="descripcion" value="<%=descripcion%>"/>
	<jsp:param name="porcentaje" value="<%=porcentaje%>"/>
</jsp:forward>
<%}%>
<%@include file="../participantes/base.jsp"%>
