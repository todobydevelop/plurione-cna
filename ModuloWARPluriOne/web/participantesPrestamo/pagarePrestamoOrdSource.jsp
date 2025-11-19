<%@page contentType="text/html" language="java" import="sis.neg.*, sis.obj.*" %>
<%
    String fechaPago = request.getParameter("fechaPago");
    String cantidad = request.getParameter("cantidad");
    String montoLetra = request.getParameter("montoLetra");
    String centavos = request.getParameter("centavos");
    String nomParticipante = request.getParameter("nomParticipante");
    int idParticipante = (Integer.valueOf(request.getParameter("idParticipante"))).intValue();
    sis.ejb.EjbParticipantesRemote eparticipantes = new sis.ejb.AccesoEJB().inicializaEjbParticipantes();
    ObjParticipante objParticipante = eparticipantes.buscaParticipanteAgregaCuenta(idParticipante);
    sis.ejb.EjbGruposRemote egrupos = new sis.ejb.AccesoEJB().inicializaEjbGrupos();
    String nombreEmpresa = egrupos.obtieneNombreEmpresa(objParticipante.getIdGrupo());

%>



<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1">
        <title>Formato Pagaré</title>
        <style type="text/css">
            .datosTabla { font-size:55px;
            }
        </style>
    </head>
    <body>
        <%        StringBuffer url = request.getRequestURL();
            url.delete(url.lastIndexOf("/"), url.length());
            url.delete(url.lastIndexOf("/"), url.length());
            String imagenesurl = url + "/imagenes/";
        %>
        <TABLE width="100%" border="0">
            <%--
           <tr>
                <td><IMG src="<%=imagenesurl+"/logos/logoPluri.gif"%>" alt=""></td> 
               <td class="datosTabla" align="right">Saltillo, Coahuila a <%=fechaPago%>.</td> 
           </tr>--%>
            <%--
            <tr>
                <td colspan="2">&nbsp;</td>
            </tr>
            <tr>
                <td class="datosTabla"><p><strong>MONEX CASA DE BOLSA, S.A. DE C.V.,</strong><br>
                    <strong>Corporativo de Negocios y Administracion</strong><br>
                    <strong>Av. Paseo de la Reforma 284, Piso 15</strong><br>
                    <strong>Colonia Ju&aacute;rez</strong><br>
                    <strong>Delegaci&oacute;n Cuauht&eacute;moc</strong><br>
                    <strong>06600 M&eacute;xico, D.F.</strong></p>
                </td><br><br><br><br><br><br><br><br>

        </tr>
        <tr>
            <td colspan="2">&nbsp;</td>
        </tr>
            --%>
            <tr>
                <td align="center" class="datosTabla" colspan="2"><B>PAGARÉ</B></td>
            </tr>
            <tr>
                <td colspan="2">&nbsp;</td>

            </tr>
            <tr>
                <td colspan="2">&nbsp;</td>
            </tr>
            <tr>
                <td colspan="2">&nbsp;</td>
            </tr>
            <tr>
                <td align="center" class="datosTabla" colspan="2">Bueno por: <%=sis.neg.HerramientasFormato.formatoNumero(Double.parseDouble(cantidad))%> </td> 
            </tr>
            <tr>
                <td colspan="2">&nbsp;</td>
            </tr>
            <tr>
                <td align="center" class="datosTabla" colspan="2">
                    <p style="text-align:justify">
                        Debo y pagaré incondicionalmente por este pagaré en Saltillo, Coahuila, el día <%=fechaPago%>, a la orden de la Caja de Ahorro Voluntaria 
                        de Trabajadores de <%=nombreEmpresa%> la cantidad <%=sis.neg.HerramientasFormato.formatoNumero(Double.parseDouble(cantidad))%> (<%=montoLetra%> pesos <%=centavos%>/100 MN).<br><br><br>
                        Cantidad recibida a mi entera satisfacción. Desde su depósito a mi cuenta de cheques hasta su liquidación, la suma que ampara este 
                        documento causará interés de TIIE + 10 anualizado sobre saldos insolutos y si no es pagada en los tiempos correspondientes causará 
                        intereses moratorios a una tasa de TIIE + 20. <br><br><br>
                    </p>
                </td>
            </tr>
            <tr>
                <td class="datosTabla" align="left">Saltillo, Coahuila a <%=fechaPago%>.</td>
            </tr>
            <tr>
                <td colspan="2">&nbsp;</td>
            </tr>
            <tr>
                <td colspan="2">&nbsp;</td>
            </tr>
            <tr>
                <td align="center" class="datosTabla" colspan="2">
                    <p style="text-align:center">
                        ___________________________________<br>
                        <%=nomParticipante%><br>
                        FIRMA
                    </p>
                </td>
            </tr>
            <%--  
                    <tr>
                        <td align="center" class="datosTabla" colspan="2"><p style="text-align:center">
                                            Acepto y pagaré a su vencimiento:<br><br><br>
                            _______________________________________<br>
                                        <%=nomParticipante%>
                        </p>
                        </td>
                    </tr>
            --%>

        </TABLE>
    </body>
</html>
