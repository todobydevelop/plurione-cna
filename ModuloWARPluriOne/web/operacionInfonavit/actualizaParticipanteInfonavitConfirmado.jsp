<%@page contentType="text/html" import="sis.obj.*,sis.dat.*,sis.neg.*,java.util.*" session="true"%>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@include file="../operacion/menu.jsp"%>
<%
String mensaje = "";
String mensaje1 = null;
String mensaje2 = null;
String idParticipante = request.getParameter("idParticipante");
//String idPrestamo = request.getParameter("idPrestamo"); //idPrestamo es la 'clave' que tiene Asignada el Parcitipante
String numeroSeguridadSocial = (request.getParameter("numeroSeguridadSocial"))!=null?request.getParameter("numeroSeguridadSocial"):"";
String nombre = (request.getParameter("nombre"))!=null?request.getParameter("nombre"):"";
String apellidoPaterno = (request.getParameter("apellidoPaterno"))!=null?request.getParameter("apellidoPaterno"):"";
String apellidoMaterno = (request.getParameter("apellidoMaterno"))!=null?request.getParameter("apellidoMaterno"):"";
String edad = (request.getParameter("edad"))!=null?request.getParameter("edad"):"";
String rfc = (request.getParameter("rfc"))!=null?request.getParameter("rfc"):"";
String identificacion = (request.getParameter("identificacion"))!=null?request.getParameter("identificacion"):"";
String nIdentificacion = (request.getParameter("nIdentificacion"))!=null?request.getParameter("nIdentificacion"):"";
String fechaIdentificacion = request.getParameter("fechaIdentificacion");
String sexo = request.getParameter("sexo");
String estadoCivil = request.getParameter("estadoCivil");
String direccion = (request.getParameter("direccion"))!=null?request.getParameter("direccion"):"";
String nExterior = (request.getParameter("nExterior"))!=null?request.getParameter("nExterior"):"";
String nInterior = (request.getParameter("nInterior"))!=null?request.getParameter("nInterior"):"";
String coloniaFraccionamiento = (request.getParameter("coloniaFraccionamiento"))!=null?request.getParameter("coloniaFraccionamiento"):"";
String municipioDelegacion = (request.getParameter("municipioDelegacion"))!=null?request.getParameter("municipioDelegacion"):"";
String claveEstado = (request.getParameter("claveEstado"))!=null?request.getParameter("claveEstado"):"";
String codigoPostal = (request.getParameter("codigoPostal"))!=null?request.getParameter("codigoPostal"):"";
String claveLada = (request.getParameter("claveLada"))!=null?request.getParameter("claveLada"):"";
String nTelefonico = (request.getParameter("nTelefonico"))!=null?request.getParameter("nTelefonico"):"";
String nCelular = (request.getParameter("nCelular"))!=null?request.getParameter("nCelular"):"";
String email = (request.getParameter("email"))!=null?request.getParameter("email"):"";
String fechaCreditoInfonavit = request.getParameter("fechaCreditoInfonavit");
String fechaCreditoMonex = request.getParameter("fechaCreditoMonex");
String nCreditoInfonavit = (request.getParameter("nCreditoInfonavit"))!=null?request.getParameter("nCreditoInfonavit"):"";
String plazoCreditoMeses = (request.getParameter("plazoCreditoMeses"))!=null?request.getParameter("plazoCreditoMeses"):"";
String montoTotalCredito = (request.getParameter("montoTotalCredito"))!=null?request.getParameter("montoTotalCredito"):"";
String montoDisponibleEfectivo = (request.getParameter("montoDisponibleEfectivo"))!=null?request.getParameter("montoDisponibleEfectivo"):"";
String pagoMensual = (request.getParameter("pagoMensual"))!=null?request.getParameter("pagoMensual"):"";
String nTarjetaSiVale = (request.getParameter("nTarjetaSiVale"))!=null?request.getParameter("nTarjetaSiVale"):"";
String tasaInteres = (request.getParameter("tasaInteres"))!=null?request.getParameter("tasaInteres"):"";
String cat = (request.getParameter("cat"))!=null?request.getParameter("cat"):"";
String saldoSubcuentaVivienda97 = (request.getParameter("saldoSubcuentaVivienda97"))!=null?request.getParameter("saldoSubcuentaVivienda97"):"";
String folioBuro = (request.getParameter("folioBuro"))!=null?request.getParameter("folioBuro"):"";
String codigoOcupacion = (request.getParameter("codigoOcupacion"))!=null?request.getParameter("codigoOcupacion"):"";
String fechaPago = request.getParameter("fechaPago");
String fechaCorte = request.getParameter("fechaCorte");

ObjParticipante objParticipante = new ObjParticipante();
objParticipante = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().buscaParticipante(Integer.parseInt(idParticipante));
objParticipante.setNombre(nombre);
objParticipante.setApellidoPaterno(apellidoPaterno);
objParticipante.setApellidoMaterno(apellidoMaterno);
objParticipante.setRfc(rfc);

DatAportacionInfonavit datAportacionInfonavit = new DatAportacionInfonavit();
datAportacionInfonavit.setNumeroSeguridadSocial(numeroSeguridadSocial);
datAportacionInfonavit.setEdad(edad);
datAportacionInfonavit.setRfc(rfc);
datAportacionInfonavit.setIdentificacion(identificacion);
datAportacionInfonavit.setNumeroIdentificacion(nIdentificacion);
datAportacionInfonavit.setFechaValidezIdentificacion(fechaIdentificacion);
datAportacionInfonavit.setSexo(sexo);
datAportacionInfonavit.setEstadoCivil(estadoCivil);
datAportacionInfonavit.setDireccion(direccion);
datAportacionInfonavit.setNumeroExterior(nExterior);
datAportacionInfonavit.setNumeroInterior(nInterior);
datAportacionInfonavit.setColoniaOFraccionamiento(coloniaFraccionamiento);
datAportacionInfonavit.setMunicipioODelegacion(municipioDelegacion);
datAportacionInfonavit.setClaveEstado(claveEstado);
datAportacionInfonavit.setCodigoPostal(codigoPostal);
datAportacionInfonavit.setPrefijoTelefono1(claveLada);
datAportacionInfonavit.setNumeroTelefonico1(nTelefonico);
datAportacionInfonavit.setNumeroCelular(nCelular);
datAportacionInfonavit.setEmail(email);
datAportacionInfonavit.setFechaOtorgamientoCreditoInfonavit(fechaCreditoInfonavit);
datAportacionInfonavit.setFechaOtorgamientoCreditoMonex(fechaCreditoMonex);
datAportacionInfonavit.setNumeroCreditoInfonavit(nCreditoInfonavit);
datAportacionInfonavit.setPlazoCreditoMeses(plazoCreditoMeses);
datAportacionInfonavit.setMontoTotalCredito(montoTotalCredito);
datAportacionInfonavit.setMontoDisponibleEfectivo(montoDisponibleEfectivo);
datAportacionInfonavit.setPagoMensual(pagoMensual);
datAportacionInfonavit.setNumeroTarjetaSiVale(nTarjetaSiVale);
datAportacionInfonavit.setTasaDeInteres(tasaInteres);
datAportacionInfonavit.setCat(cat);
datAportacionInfonavit.setSaldoSubcuentaVivienda97(saldoSubcuentaVivienda97);
datAportacionInfonavit.setFolioBuro(folioBuro);
datAportacionInfonavit.setCodigoOcupacion(codigoOcupacion);
datAportacionInfonavit.setFechaDePago(fechaPago);
datAportacionInfonavit.setFechaDeCorte(fechaCorte);

mensaje = NegValidacion.validaCamposDatosParticipanteInfonavit(objParticipante, datAportacionInfonavit);

if (mensaje!=""){
%>
    <jsp:forward page="../operacionInfonavit/actualizaParticipanteInfonavit.jsp">
        <jsp:param name="idParticipante" value="<%=idParticipante%>"/>
        <jsp:param name="mensaje" value="<%=mensaje%>"/>
    </jsp:forward>
<%
}else{
    objParticipante.setNombre(apellidoPaterno+"|"+apellidoMaterno+"|"+nombre); //Reemplaza el valor de Nombre por el de Nombre Completo para la Actualización
    mensaje1 = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().actualizaParticipante(objParticipante);
    mensaje2 = new sis.ejb.AccesoEJB().inicializaEjbAportacion().actualizarInfonavit(datAportacionInfonavit,Integer.parseInt(idParticipante));
    if (mensaje1.equals("") && mensaje2.equals("")) {
%>
    <BR><BR>
    <CENTER>
    <TABLE width="60%" BGCOLOR="#0089CF">
        <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>MODIFICAR INFORMACIÓN PARTICIPANTE</B></TD></TR>
        <TR>
            <TD BGCOLOR="#FFFFFF">
                <BR>
                <CENTER>
                <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
                    <TR><TD CLASS="instruccion" BGCOLOR="#C9E0ED">Valores Modificados Correctamente</TD></TR>
                    <TR><TD align="center"><a href="../operacionInfonavit/actualizaInfonavit.jsp"><img alt="" src="../imagenes/botonRegresar.gif" border="0"/></a></TD></TR>
                </TABLE>
                </CENTER>
                <BR>
            </TD>
        </TR>
    </TABLE>
    </CENTER>
    <%} else {%>
        <jsp:forward page="../operacionInfonavit/actualizaParticipanteInfonavit.jsp">
            <jsp:param name="idParticipante" value="<%=idParticipante%>"/>
        </jsp:forward>
    <%}
}%>
<%@include file="../operacion/base.jsp"%>
