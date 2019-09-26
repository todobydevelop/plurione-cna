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
  String fechaNacimiento = request.getParameter("fechaNacimiento") == null ? "" : request.getParameter("fechaNacimiento");
  String fechaAlta = request.getParameter("fechaAlta") == null ? "" : request.getParameter("fechaAlta");
  String strPorcentaje = request.getParameter("porcentaje") == null ? "" : request.getParameter("porcentaje");
  String objetivo = request.getParameter("objetivo")==null?"":request.getParameter("objetivo");
  
  long fechaNacimientoLong = sis.neg.HerramientasFecha.obtenInicioDia(sis.neg.HerramientasFecha.convierteCadenaALong(fechaNacimiento));
  long fechaAltaLong = sis.neg.HerramientasFecha.obtenInicioDia(sis.neg.HerramientasFecha.convierteCadenaALong(fechaAlta));

  double porcentaje = Double.parseDouble(strPorcentaje);
  Vector listaObjPC = new sis.ejb.AccesoEJB().inicializaEjbParametrosCuentas().traerParametrosDeCuenta(idParticipante, plan, "Beneficiario");
  double porcentajeTotal = 0;
  for (int i = 0; i < listaObjPC.size(); i++) {
    int idBeneficiario = Integer.parseInt(((ObjParametroCuenta) listaObjPC.get(i)).getValor());
    ObjBeneficiario objBeneficiario = new sis.ejb.AccesoEJB().inicializaEjbBeneficiarios().traerBeneficiario(idBeneficiario);
    porcentajeTotal += objBeneficiario.getPorcentaje();
  }
  porcentajeTotal += porcentaje;

  if (mensaje.equals("")) {
    int idTipoBeneficiario = new sis.ejb.AccesoEJB().inicializaEjbTipoParametrosCuentas().obtenerIdTipoParametroCuenta("Beneficiario");
    int idCuenta = new sis.ejb.AccesoEJB().inicializaEjbCuentas().obtieneIdCuenta(idParticipante, plan);
    ObjBeneficiario objBeneficiario = new ObjBeneficiario();
    objBeneficiario.setIdCuenta(idCuenta);
    objBeneficiario.setIdParticipante(idParticipante);
    objBeneficiario.setDescripcion(descripcion);
    objBeneficiario.setFechaNacimiento(fechaNacimientoLong);
    objBeneficiario.setFechaAlta(fechaAltaLong);
    
    //La edad se calculará en el reporte de personas designadas, en base a su fecha de nacimiento y la fecha en que se genera el reporte
    objBeneficiario.setEdad(0);
    
    objBeneficiario.setObjetivo(objetivo);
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
<jsp:forward page="../operacionCambios/listaBeneficiarios.jsp">
	<jsp:param name="idParticipante" value="<%=idParticipante %>"/>
</jsp:forward>
<%}else {%>
<jsp:forward page="../operacionCambios/agregarBeneficiario.jsp">
	<jsp:param name="idParticipante" value="<%=idParticipante %>"/>
	<jsp:param name="mensaje" value="<%=mensaje%>"/>
	<jsp:param name="nombre" value="<%=nombre%>"/>
	<jsp:param name="descripcion" value="<%=descripcion%>"/>
	<jsp:param name="porcentaje" value="<%=porcentaje%>"/>
</jsp:forward>
<%}%>
<%@include file="../operacion/base.jsp"%>
