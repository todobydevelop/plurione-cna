<%@ page contentType="text/html" language="java" import="sis.obj.*,sis.neg.*,java.util.*,java.text.*,java.math.*,java.io.*"%>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>

<%
    String mensaje = "";
    String EC2 = (String)request.getParameter("EC2");
    String EC1 = (String)request.getParameter("EC1");
    String ResumenEC = (String)request.getParameter("REC");
    long hora = System.currentTimeMillis();
        %>
        <%@ include file="../operacion/menu.jsp" %>
        <%
   
    if(objGrupo != null)
    {


                    Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(((ObjGrupo) session.getAttribute("ObjGrupo")).getIdGrupo());

                    long tiempoInicio = 0L;
                    long inicio = System.currentTimeMillis();


                        long hi=new java.util.Date().getTime();

                        Hashtable parametrosFinancieros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenParametrosFinancieros();
                        double saldoAnterior = ((ObjSaldosMovimientosPP)new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenSaldosGrupoPP(objGrupo.getIdGrupo())).getSaldoFondo();

                        double montoEscrito = 0.0, saldoMovimientosDia = 0.0, saldoIntereses = 0.0;

                        String fondoAnterior ="";
                        String estatus = request.getParameter("estatus");

                        long fechaActualIntereses = HerramientasFecha.convierteCadenaCortaALongReal(request.getParameter("fechaIntereses"));
                        long fechaI = fechaActualIntereses;
                        String fecha = (String)request.getParameter("fechaIntereses");
                        double comisionAdministracion = Double.parseDouble( request.getParameter("comisionAdministracion") );

                        long fechaActualInteresesTemp = 0;

                        tiempoInicio = System.currentTimeMillis();
                        long fechaAnteriorIntereses = new sis.ejb.AccesoEJB().inicializaEjbIntereses().obtenUltimaFechaDeCalculoDeIntereses(objGrupo.getIdGrupo(),plan);

                        tiempoInicio = System.currentTimeMillis();
                        int diferenciaDias = HerramientasFecha.diferenciaDeDiasEfectivos(fechaActualIntereses,fechaAnteriorIntereses);

                        if(diferenciaDias == 0)
                        {%>
                            <jsp:forward page="../operacionIntereses/calcularInteresesPP.jsp">
                                <jsp:param name="mensajeIntereses" value="Ya se habian calculado intereses para esta fecha"/>
                            </jsp:forward>
                        <%}

                        if(diferenciaDias < 0)
                        {%>
                            <jsp:forward page="../operacionIntereses/calcularInteresesPP.jsp">
                                <jsp:param name="mensajeIntereses" value="La fecha no es v&aacute;lida"/>
                            </jsp:forward>
                        <%}

                        tiempoInicio = System.currentTimeMillis();
                        boolean existenMovimientos = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().verificaMovimientosDia(objGrupo.getIdGrupo(),plan,fechaActualIntereses);

                        if(existenMovimientos)
                        {
                            tiempoInicio = System.currentTimeMillis();
                            fechaActualInteresesTemp = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().fechaDeUltimoMovimientoPorEmpresaPorPlan(objGrupo.getIdGrupo(),plan);
                        }

                        if(fechaActualIntereses<fechaActualInteresesTemp)
                        {
                            fechaActualIntereses = fechaActualInteresesTemp;
                        }


                        tiempoInicio = System.currentTimeMillis();
                        Vector totalesFondo = new sis.ejb.AccesoEJB().inicializaEjbIntereses().obtenTotalesFondoPP(objGrupo.getIdGrupo(),plan);

                        double maximaVariacionPositiva = Double.parseDouble((String)parametrosFinancieros.get("3"));
                        double maximaVariacionNegativa = Double.parseDouble((String)parametrosFinancieros.get("4"));

                        for (int i = 0; i < totalesFondo.size(); i++)
                        {
                            ObjDetalleFondo detalleFondo = (ObjDetalleFondo) totalesFondo.elementAt(i);

                            String fondo  = request.getParameter("fondo" + detalleFondo.objFondo.getIdFondo());
                            fondoAnterior = request.getParameter("fondoAnterior" + detalleFondo.objFondo.getIdFondo());

                            montoEscrito = detalleFondo.totalActual = Double.parseDouble(fondo);

                            double diferencia = Math.pow((detalleFondo.totalActual - detalleFondo.totalAnterior) / detalleFondo.totalAnterior+1,365/diferenciaDias)-1;

                            if(diferencia > 0 && diferencia > maximaVariacionPositiva)
                            {

                                mensaje += "El límite de intereses no es válido (max. pos. " + maximaVariacionPositiva + ") " + diferencia + "<BR>";
                            }

                            if(diferencia < 0 && diferencia > maximaVariacionNegativa)
                            {
                                mensaje += "El límite de intereses no es válido (max. neg. " + maximaVariacionNegativa + ")<BR>";
                            }
                            detalleFondo.totalAnterior = Double.parseDouble(fondoAnterior);
                        }

                        double saldoActual = ((ObjSaldosMovimientosPP)new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenSaldosGrupoPP(objGrupo.getIdGrupo())).getSaldoFondo();

                        if(mensaje.equals(""))
                        {
                            if( Integer.parseInt((String)parametros.get("34")) == 4 )//Si es Tasa variable sobre saldos insolutos
                            {
                                saldoMovimientosDia = (new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenSaldosGrupoPorPeriodoPPActivos(objGrupo.getIdGrupo(),HerramientasFecha.obtenInicioDia(fechaActualIntereses),HerramientasFecha.obtenFinDia(fechaActualIntereses),"1")).getSaldoFondo();
                            }

                            //new sis.ejb.AccesoEJB().inicializaEjbIntereses().calcularInteresesPP(objGrupo.getIdGrupo(), fechaActualIntereses, totalesFondo);
                            new sis.ejb.AccesoEJB().inicializaEjbIntereses().calcularInteresesPPPLSQL(objGrupo.getIdGrupo(), fechaActualIntereses, totalesFondo, plan, comisionAdministracion);

                            if( Integer.parseInt((String)parametros.get("34")) == 4 )//Si es Tasa variable sobre saldos insolutos
                            {
                                double tasaInteresDelDia= (montoEscrito/(Double.parseDouble(fondoAnterior)+saldoMovimientosDia))-1;

                                saldoIntereses = Math.pow(1+tasaInteresDelDia,365.0/(double)(diferenciaDias))-1;

                                if(estatus.equals("No se habian calculado Intereses<BR>"))
                                {
                                    new sis.ejb.AccesoEJB().inicializaEjbIntereses().insertaMontoIntereses(objGrupo.getIdGrupo(),plan,fechaActualIntereses,Math.abs(saldoIntereses));
                                }
                                else
                                {
                                    new sis.ejb.AccesoEJB().inicializaEjbIntereses().insertaMontoIntereses(objGrupo.getIdGrupo(),plan,fechaActualIntereses,saldoIntereses);
                                }
                            }
                        }

           
        new sis.neg.NegDatosDeEncabezadoMenuAdministrador().actualizaDatos(objGrupo,1, plan, objUsuario, session);
        %>
        <BR><BR>
        <CENTER>
        <TABLE width="60%" BGCOLOR="#1369A2">
                    <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>INTERESES</B></TD></TR>
                    <TR>
                            <TD BGCOLOR="#FFFFFF">
                                    <BR>
                                    <%if(mensaje.equals("")){%>
                                            <p>Intereses Calculados Adecuadamente</p>
                                            <%}else{%>
                                            <p>No se han calculado los intereses...</p>
                                            <p><%=mensaje%></p>
                                    <%}%>
                                    <BR>
                            </TD>
                    </TR>
        </TABLE>
        </CENTER>
  <%}%>
  <%@ include file="../operacion/base.jsp"%>
