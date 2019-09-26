<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true"%>

<%
  if (((String) session.getAttribute("plan")).equals("1") || ((String) session.getAttribute("plan")).equals("3")) {
    request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");
  }
  if (((String) session.getAttribute("plan")).equals("2")) {
    request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");
  }
%>
<%@include file="../operacion/menu.jsp"%>
<%
  int idParticipante = Integer.parseInt(request.getParameter("idParticipante"));
  String mensaje = request.getParameter("mensaje") == null ? "" : request.getParameter("mensaje");
  String nombre = request.getParameter("nombre") == null ? "" : request.getParameter("nombre");
  String descripcion = request.getParameter("descripcion") == null ? "" : request.getParameter("descripcion");
  String strPorcentaje = request.getParameter("porcentaje") == null ? "" : request.getParameter("porcentaje");


  double porcentaje = Double.parseDouble(strPorcentaje);
  Vector listaObjPC = new sis.ejb.AccesoEJB().inicializaEjbParametrosCuentas().traerParametrosDeCuenta(idParticipante, plan, "Seguro");
  double porcentajeTotal = 0;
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
    int idTipoBeneficiario = new sis.ejb.AccesoEJB().inicializaEjbTipoParametrosCuentas().obtenerIdTipoParametroCuenta("Seguro");
    int idCuenta = new sis.ejb.AccesoEJB().inicializaEjbCuentas().obtieneIdCuenta(idParticipante, plan);
    ObjBeneficiario objBeneficiario = new ObjBeneficiario();
    objBeneficiario.setIdCuenta(idCuenta);
    objBeneficiario.setIdParticipante(idParticipante);
    objBeneficiario.setDescripcion(descripcion);
    objBeneficiario.setNombre(nombre);
    objBeneficiario.setPorcentaje(porcentaje);
    int idBeneficiario = new sis.ejb.AccesoEJB().inicializaEjbBeneficiarios().insertaBeneficiario(objBeneficiario);
    ObjParametroCuenta objParametroCuenta = new ObjParametroCuenta();
    objParametroCuenta.setIdCuenta(idCuenta);
    objParametroCuenta.setIdTipoParametroCuenta(idTipoBeneficiario);
    objParametroCuenta.setValor(String.valueOf(idBeneficiario));
    objParametroCuenta.setIdParticipante(idParticipante);
    if (!new sis.ejb.AccesoEJB().inicializaEjbParametrosCuentas().insertarParametroCuenta(objParametroCuenta))
	{
		mensaje="Ha ocurrido un error al agregar al beneficiario<BR>";
	}
  }
if (mensaje.equals("")){
%>
<jsp:forward page="../operacionCambios/listaBeneficiariosSeguros.jsp">
	<jsp:param name="idParticipante" value="<%=idParticipante %>"/>
</jsp:forward>
<%}else {%>
<jsp:forward page="../operacionCambios/agregarBeneficiarioSeguro.jsp">
	<jsp:param name="idParticipante" value="<%=idParticipante %>"/>
	<jsp:param name="mensaje" value="<%=mensaje%>"/>
	<jsp:param name="nombre" value="<%=nombre%>"/>
	<jsp:param name="descripcion" value="<%=descripcion%>"/>
	<jsp:param name="porcentaje" value="<%=porcentaje%>"/>
</jsp:forward>
<%}%>
<%@include file="../operacion/base.jsp"%>
