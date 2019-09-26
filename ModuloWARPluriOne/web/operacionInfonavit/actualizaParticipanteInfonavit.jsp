<%@page contentType="text/html" import="sis.obj.*,sis.dat.*,sis.neg.*,java.util.*" session="true"%>
<%@ include file="../operacion/validaSession.jsp" %>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@include file="../operacion/menu.jsp"%>
<%
  int idParticipante = Integer.parseInt(request.getParameter("idParticipante"));
  ObjParticipante objParticipante = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().buscaParticipante(idParticipante);
  DatInformacionParticipante dip = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().traeInformacionParticipante(idParticipante);

  String numeroSeguridadSocial = (dip.getNumeroSeguridadSocial())!=null?dip.getNumeroSeguridadSocial():"";
  String edad = (dip.getEdad())!=null?dip.getEdad():"";
  String identificacion = (dip.getIdentificacion())!=null?dip.getIdentificacion():"";
  String nIdentificacion = (dip.getNumeroIdentificacion())!=null?dip.getNumeroIdentificacion():"";
  String direccion = (dip.getDireccion())!=null?dip.getDireccion():"";
  String nExterior = (dip.getNumeroExterior())!=null?dip.getNumeroExterior():"";
  String nInterior = (dip.getNumeroInterior())!=null?dip.getNumeroInterior():"";
  String coloniaFraccionamiento = (dip.getColoniaOFraccionamiento())!=null?dip.getColoniaOFraccionamiento():"";
  String municipioDelegacion = (dip.getMunicipioODelegacion())!=null?dip.getMunicipioODelegacion():"";
  String claveEstado = (dip.getClaveEstado())!=null?dip.getClaveEstado():"";
  String codigoPostal = (dip.getCodigoPostal())!=null?dip.getCodigoPostal():"";
  String claveLada = (dip.getPrefijoTelefono1())!=null?dip.getPrefijoTelefono1():"";
  String nTelefonico = (dip.getNumeroTelefonico1())!=null?dip.getNumeroTelefonico1():"";
  String nCelular = (dip.getNumeroCelular())!=null?dip.getNumeroCelular():"";
  String email = (dip.getEmail())!=null?dip.getEmail():"";
  String nCreditoInfonavit = (dip.getNumeroCreditoInfonavit())!=null?dip.getNumeroCreditoInfonavit():"";
  String plazoCreditoMeses = (dip.getPlazoCreditoMeses())!=null?dip.getPlazoCreditoMeses():"";
  String montoTotalCredito = (dip.getMontoTotalCredito())!=null?dip.getMontoTotalCredito():"";
  String montoDisponibleEfectivo = (dip.getMontoDisponibleEfectivo())!=null?dip.getMontoDisponibleEfectivo():"";
  String pagoMensual = (dip.getPagoMensual())!=null?dip.getPagoMensual():"";
  String nTarjetaSiVale = (dip.getNumeroTarjetaSiVale())!=null?dip.getNumeroTarjetaSiVale():"";
  String tasaInteres = (dip.getTasaDeInteres())!=null?dip.getTasaDeInteres():"";
  String cat = (dip.getCat())!=null?dip.getCat():"";
  String saldoSubcuentaVivienda97 = (dip.getSaldoSubcuentaVivienda97())!=null?dip.getSaldoSubcuentaVivienda97():"";
  String folioBuro = (dip.getFolioBuro())!=null?dip.getFolioBuro():"";
  String codigoOcupacion = (dip.getCodigoOcupacion())!=null?dip.getCodigoOcupacion():"";

  String mensaje = request.getParameter("mensaje");
  Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());

  //OBTIENE EL NOMBRE POR PARTES
  try{
    String nombreSegmentado = objParticipante.getNombreSegmentado();
    StringTokenizer nombrePartido = new StringTokenizer(nombreSegmentado, "|");
    objParticipante.setApellidoPaterno(nombrePartido.nextToken());
    objParticipante.setApellidoMaterno(nombrePartido.nextToken());
    objParticipante.setNombre(nombrePartido.nextToken());
  } catch (Exception e) {
    e.printStackTrace();
  }

%>
<script src="../popcalendar.js" ></script>
<BR>
<BR>
<CENTER>
    <TABLE width="60%" BGCOLOR="#0089CF">
        <TR>
            <TD CLASS="Subseccion">&nbsp;&nbsp;
                <B>MODIFICAR INFORMACIÓN PARTICIPANTE</B>
            </TD>
        </TR>
        <TR>
            <TD BGCOLOR="#FFFFFF">
                <BR>
                <FORM METHOD=POST ACTION="actualizaParticipanteInfonavitConfirmado.jsp" name="actualizar">
                    <input type="hidden" name="idParticipante" value="<%=idParticipante%>">
                <CENTER>
                    <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="60%">
                    <%if (mensaje != null) {
                        %>
                        <TR align="center"><TD CLASS="campo" colspan="2">errores</TD></TR>
                        <TR align="center"><TD colspan="2"><BR><textarea rows="10" cols="50" readonly><%=mensaje%></textarea></TD></TR>
                    <%}%>
                        <TR>
                            <TD CLASS="campo">Clave / Id de Préstamo Infonavit:</TD>
                            <TD><input name="idPrestamo" type="text" size="25" value="<%=objParticipante.getClave()%>" disabled></TD>
                        </TR>
                        <TR>
                            <TD CLASS="campo">Número Seguridad Social:</TD>
                            <TD><input name="numeroSeguridadSocial" type="text" size="25" value="<%=numeroSeguridadSocial%>"></TD>
                        </TR>
                        <TR>
                            <TD CLASS="campo">Nombre:</TD>
                            <TD><input name="nombre" type="text" size="25" value="<%=objParticipante.getNombre()%>"></TD>
                        </TR>
                        <TR>
                            <TD CLASS="campo">Apellido Paterno</TD>
                            <TD><input name="apellidoPaterno" type="text" size="25" value="<%=objParticipante.getApellidoPaterno()%>"></TD>
                        </TR>
                        <TR>
                            <TD CLASS="campo">Apellido Materno</TD>
                            <TD><input name="apellidoMaterno" type="text" size="25" value="<%=objParticipante.getApellidoMaterno()%>"></TD>
                        </TR>
                        <TR>
                            <TD CLASS="campo">Edad:</TD>
                            <TD><input name="edad" type="text" size="25" value="<%=edad%>"></TD>
                        </TR>
                        <TR>
                            <TD CLASS="campo">RFC:</TD>
                            <TD><input name="rfc" type="text" size="25" value="<%=objParticipante.getRfc()%>"></TD>
                        </TR>
                        <TR>
                            <TD CLASS="campo">Identificación:</TD>
                            <TD><input name="identificacion" type="text" size="25" value="<%=identificacion%>"></TD>
                        </TR>
                        <TR>
                            <TD CLASS="campo">Número Identificación:</TD>
                            <TD><input name="nIdentificacion" type="text" size="25" value="<%=nIdentificacion%>"></TD>
                        </TR>
                        <TR>
                            <TD CLASS="campo">Fecha Validez Identificación:</TD>
                            <TD><input name="fechaIdentificacion" type="text" size="10" value="<%=dip.getFechaValidezIdentificacion()%>" readonly="readonly">
                                <SCRIPT> <!--
                                if (!document.layers) {
                                        document.write("<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, actualizar.fechaIdentificacion,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
                                }//-->
                                </SCRIPT>
                            </TD>
                        </TR>
                        <TR>
                            <TD CLASS="campo">Sexo (F ó M):</TD>
                            <TD><select name="sexo" class="inputs">
                                    <option value="1" <%if(Integer.parseInt(dip.getSexo()) == 1){%>selected<%}%>>M</option>
                                    <option value="1" <%if(Integer.parseInt(dip.getSexo()) == 2){%>selected<%}%>>F</option>
                                </select>
                            </TD>
                        </TR>
                        <TR>
                            <TD CLASS="campo">Estado Civil:</TD>
                            <TD><select name="estadoCivil" class="inputs">
                                    <option value="1" <%if(Integer.parseInt(dip.getEstadoCivil()) == 1){%>selected<%}%>>Casado</option>
                                    <option value="1" <%if(Integer.parseInt(dip.getEstadoCivil()) == 2){%>selected<%}%>>Soltero</option>
                                </select>
                            </TD>
                        </TR>
                        <TR>
                            <TD CLASS="campo">Dirección:</TD>
                            <TD><input name="direccion" type="text" size="25" value="<%=direccion%>"></TD>
                        </TR>
                        <TR>
                            <TD CLASS="campo">Número Exterior:</TD>
                            <TD><input name="nExterior" type="text" size="25" value="<%=nExterior%>"></TD>
                        </TR>
                        <TR>
                            <TD CLASS="campo">Número Interior:</TD>
                            <TD><input name="nInterior" type="text" size="25" value="<%=nInterior%>"></TD>
                        </TR>
                        <TR>
                            <TD CLASS="campo">Colonia o Fraccionamiento:</TD>
                            <TD><input name="coloniaFraccionamiento" type="text" size="25" value="<%=coloniaFraccionamiento%>"></TD>
                        </TR>
                        <TR>
                            <TD CLASS="campo">Municipio o Delegación:</TD>
                            <TD><input name="municipioDelegacion" type="text" size="25" value="<%=municipioDelegacion %>"></TD>
                        </TR>
                        <TR>
                            <TD CLASS="campo">Clave Estado:</TD>
                            <TD><input name="claveEstado" type="text" size="25" value="<%=claveEstado%>"></TD>
                        </TR>
                        <TR>
                            <TD CLASS="campo">Código Postal:</TD>
                            <TD><input name="codigoPostal" type="text" size="25" value="<%=codigoPostal%>"></TD>
                        </TR>
                        <TR>
                            <TD CLASS="campo">Clave Lada:</TD>
                            <TD><input name="claveLada" type="text" size="25" value="<%=claveLada%>"></TD>
                        </TR>
                        <TR>
                            <TD CLASS="campo">Número Telefónico:</TD>
                            <TD><input name="nTelefonico" type="text" size="25" value="<%=nTelefonico%>"></TD>
                        </TR>
                        <TR>
                            <TD CLASS="campo">Número Celular:</TD>
                            <TD><input name="nCelular" type="text" size="25" value="<%=nCelular%>"></TD>
                        </TR>
                        <TR>
                            <TD CLASS="campo">Email:</TD>
                            <TD><input name="email" type="text" size="25" value="<%=email%>"></TD>
                        </TR>
                        <TR>
                            <TD CLASS="campo">Fecha de otorgamiento Crédito Infonavit:</TD>
                            <TD><input name="fechaCreditoInfonavit" type="text" size="10" value="<%=dip.getFechaOtorgamientoCreditoInfonavit()%>" readonly="readonly">
                                <SCRIPT> <!--
                                if (!document.layers) {
                                        document.write("<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, actualizar.fechaCreditoInfonavit,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
                                }//-->
                                </SCRIPT>
                            </TD>
                        </TR>
                        <TR>
                            <TD CLASS="campo">Fecha de otorgamiento Crédito Monex:</TD>
                            <TD><input name="fechaCreditoMonex" type="text" size="10" value="<%=dip.getFechaOtorgamientoCreditoMonex()%>" readonly="readonly">
                                <SCRIPT> <!--
                                if (!document.layers) {
                                        document.write("<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, actualizar.fechaCreditoMonex,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
                                }//-->
                                </SCRIPT>
                            </TD>
                        </TR>
                        <TR>
                            <TD CLASS="campo">Número Crédito Infonavit:</TD>
                            <TD><input name="nCreditoInfonavit" type="text" size="25" value="<%=nCreditoInfonavit%>"></TD>
                        </TR>
                        <TR>
                            <TD CLASS="campo">Plazo del Crédito meses:</TD>
                            <TD><input name="plazoCreditoMeses" type="text" size="25" value="<%=plazoCreditoMeses%>"></TD>
                        </TR>
                        <TR>
                            <TD CLASS="campo">Monto total de crédito:</TD>
                            <TD><input name="montoTotalCredito" type="text" size="25" value="<%=montoTotalCredito%>"></TD>
                        </TR>
                        <TR>
                            <TD CLASS="campo">Monto disponible efectivo:</TD>
                            <TD><input name="montoDisponibleEfectivo" type="text" size="25" value="<%=montoDisponibleEfectivo%>"></TD>
                        </TR>
                        <TR>
                            <TD CLASS="campo">Pago mensual:</TD>
                            <TD><input name="pagoMensual" type="text" size="25" value="<%=pagoMensual%>"></TD>
                        </TR>
                        <TR>
                            <TD CLASS="campo">Número tarjeta Sí Vale:</TD>
                            <TD><input name="nTarjetaSiVale" type="text" size="25" value="<%=nTarjetaSiVale%>"></TD>
                        </TR>
                        <TR>
                            <TD CLASS="campo">Tasa de interés:</TD>
                            <TD><input name="tasaInteres" type="text" size="25" value="<%=tasaInteres%>"></TD>
                        </TR>
                        <TR>
                            <TD CLASS="campo">CAT:</TD>
                            <TD><input name="cat" type="text" size="25" value="<%=cat%>"></TD>
                        </TR>
                        <TR>
                            <TD CLASS="campo">Saldo Subcuenta Vivienda 97:</TD>
                            <TD><input name="saldoSubcuentaVivienda97" type="text" size="25" value="<%=saldoSubcuentaVivienda97%>"></TD>
                        </TR>
                        <TR>
                            <TD CLASS="campo">Folio Buró:</TD>
                            <TD><input name="folioBuro" type="text" size="25" value="<%=folioBuro%>"></TD>
                        </TR>
                        <TR>
                            <TD CLASS="campo">Código Ocupación:</TD>
                            <TD><input name="codigoOcupacion" type="text" size="25" value="<%=codigoOcupacion%>"></TD>
                        </TR>
                        <TR>
                            <TD CLASS="campo">Fecha de pago:</TD>
                            <TD><input name="fechaPago" type="text" size="10" value="<%=dip.getFechaDePago()%>" readonly="readonly">
                                <SCRIPT> <!--
                                if (!document.layers) {
                                        document.write("<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, actualizar.fechaPago,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
                                }//-->
                                </SCRIPT>
                            </TD>
                        </TR>
                        <TR>
                            <TD CLASS="campo">Fecha de corte:</TD>
                            <TD><input name="fechaCorte" type="text" size="10" value="<%=dip.getFechaDeCorte()%>" readonly="readonly">
                                <SCRIPT> <!--
                                if (!document.layers) {
                                        document.write("<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, actualizar.fechaCorte,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
                                }//-->
                                </SCRIPT>
                            </TD>
                        </TR>
                        <TR><TD>&nbsp;</TD></TR>
                        <TR><TD>&nbsp;</TD></TR>
                        <TR>
                            <TD colspan="2" ALIGN="CENTER">
                                <A HREF="javascript:document.actualizar.submit();"><img src="../imagenes/botonModificar.gif" border="0" alt=""/></A>
                                &nbsp;&nbsp;&nbsp;&nbsp;
                                <A HREF="actualizaInfonavit.jsp"><img src="../imagenes/botonRegresar.gif" border="0" alt=""/></A>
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
<%@include file="../operacion/base.jsp"%>
