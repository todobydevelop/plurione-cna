<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true"%>
<%@ include file="../operacion/validaSession.jsp" %>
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
int idParticipante  = Integer.parseInt(request.getParameter("idParticipante"));
int idBeneficiario  = Integer.parseInt(request.getParameter("idBeneficiario"));
int tipo            = Integer.parseInt(request.getParameter("tipo"));

sis.ejb.EjbParticipantesRemote ejbPart = new sis.ejb.AccesoEJB().inicializaEjbParticipantes();

ObjBeneficiario objBeneficiario = new sis.ejb.AccesoEJB().inicializaEjbBeneficiarios().traerBeneficiario(idBeneficiario);
ObjParticipante objParticipanteTemp = ejbPart.buscaParticipante(idParticipante);

String valorPorcentaje = ejbPart.buscaInformacionDeParticipante(objParticipanteTemp.getClave(), objParticipanteTemp.getIdGrupo(), plan, 58); //58: Porcentaje de Descuento Pensionada
  
  Vector listaObjPC = new sis.ejb.AccesoEJB().inicializaEjbParametrosCuentas().traerParametrosDeCuenta(idParticipante, plan, "Pensionada");
  double porcentajeTotal = 0;
  for (int i = 0; i < listaObjPC.size(); i++) {
    int idBeneficiarioTemp = Integer.parseInt(((ObjParametroCuenta) listaObjPC.get(i)).getValor());
    ObjBeneficiario objBeneficiarioTemp = new sis.ejb.AccesoEJB().inicializaEjbBeneficiarios().traerBeneficiario(idBeneficiarioTemp);
    porcentajeTotal += objBeneficiarioTemp.getPorcentaje();
  }

  double porcentajeRestante = Double.parseDouble(valorPorcentaje) - porcentajeTotal + objBeneficiario.getPorcentaje();

%>
<script language="javascript">
<!--
function LP_data(){
    var key=window.event.keyCode;//codigo de tecla.
    if (key < 46 || key > 57){//si no es numero
        window.event.keyCode=0;//anula la entrada de texto.
    }
}

    function float_data(txt){
        if(event.keyCode > 47 && event.keyCode < 58 || event.keyCode == 46){
        var txtbx=document.getElementById(txt);
        var amount = document.getElementById(txt).value;
        var present=0;
        var count=0;
        do{
            present=amount.indexOf(".",present);
            if(present!=-1){
                count++;
                present++;
            }
        }while(present!=-1);
        if(present==-1 && amount.length==0 && event.keyCode == 46){
                event.keyCode=0;//alert("Wrong position of decimal point not  allowed !!");
                return false;
        }
        if(count>=1 && event.keyCode == 46){
                event.keyCode=0;//alert("Only one decimal point is allowed !!");
                return false;
        }
        if(count==1){
            var lastdigits=amount.substring(amount.indexOf(".")+1,amount.length);
            if(lastdigits.length>=2){//alert("Two decimal places only allowed");
                event.keyCode=0;
                return false;
            }
        }
        return true;
    }else{
        event.keyCode=0;//alert("Only Numbers with dot allowed !!");
        return false;
    }
    }

    function compPorcentajes(Tecla) {
            
        Tecla = (Tecla) ? Tecla: window.event;
        input = (Tecla.target) ? Tecla.target :
        Tecla.srcElement;

        var limite = '<%=porcentajeRestante%>';
        
        if(Tecla.type == "keyup"){
            if(input.value){
                if(parseFloat(input.value) > parseFloat(limite)) { //No se puede pedir más de la máxima cantidad
                    document.getElementById('msjLimite').style.display="";
                    document.getElementById('msjLimite').innerHTML = "<div id='msjLimite'>NO PUEDE DEFINIR MÁS DEL MÁXIMO A DESCONTAR</div>"
                    document.getElementById('registrar').style.display="none";
                }else {
                    document.getElementById('msjLimite').style.display="none";
                    document.getElementById('registrar').style.display="";
                }
            }
        }
    }
    
function validaPagina(){
    
    var mensaje = "";
    
    if(document.getElementById('identificador').value == ''){
        mensaje += "Se debe de especificar un identificador.\n";
    }
    if(document.getElementById('nombre').value == ''){
        mensaje += "Se debe de especificar un nombre.\n";
    }
    if(document.getElementById('porcentaje').value == ''){
        mensaje += "Se debe de especificar un porcentaje.\n";
    }
    
    if(mensaje != ""){
        window.alert(mensaje);
    }else{
        document.beneficiarios.method="POST";
        document.beneficiarios.action="modificarPensionadaConfirmado.jsp?idParticipante=<%= idParticipante %>";
        document.beneficiarios.submit();
    }
}

-->
</script>
<CENTER>
    <BR>
    <BR>
    <form name="beneficiarios" action="modificarPensionadaConfirmado.jsp" method="POST">
        <input type="hidden" name="idParticipante" value="<%=idParticipante%>">
        <input type="hidden" name="idBeneficiario" value="<%=idBeneficiario%>">
        <TABLE width="80%" BGCOLOR="#0089CF">
            <TR>
                <TD CLASS="Subseccion">&nbsp;&nbsp;
                    <B>PENSIONADAS</B>
                </TD>
            </TR>
            <TR>
                <TD BGCOLOR="#FFFFFF">
                    <BR>
                    <CENTER>
                    <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="80%">
                        <TR BGCOLOR="#0089CF" CLASS="Subseccion">
                            <TH>IDENTIFICADOR</TH>
                            <TH>NOMBRE</TH>
                            <TH>PORCENTAJE</TH>
                        </TR>
                        <TR>
                            <TD BGCOLOR="#EAF4FF" class="texto"><input type="text" size="30" maxlength="50" id="identificador" name="identificador" value="<%=objBeneficiario.getDescripcion()%>"/></TD>
                            <TD BGCOLOR="#EAF4FF" class="texto"><input type="text" size="30" maxlength="50" id="nombre" name="nombre" value="<%=objBeneficiario.getNombre()%>"/></TD>
                            <TD BGCOLOR="#EAF4FF" class="texto"><input type="text" size="10" maxlength="50" id="porcentaje" name="porcentaje" value="<%=objBeneficiario.getPorcentaje()%>" onkeyup="compPorcentajes(event);" onkeypress="return float_data(this.id);"/></TD>
                        </TR>
                        <TR><TD BGCOLOR="#FFFFFF" ALIGN="center" COLSPAN="3"><SPAN CLASS="listaMensajeAlerta"><div id='msjLimite'></div></SPAN></TD></TR>
                        <TR>
                            <TD rowspan="1" align="right">
                                <div id="registrar" style="display: block;">
                                <a href="#" onClick="validaPagina()"><img src="../imagenes/botonModificar.gif" border="0"/></A>
                                </div>
                            </TD>
                            <TD height="40" align="left">
                                <A HREF="listaPensionadas.jsp?idParticipante=<%= idParticipante %>">
                                    <img src="../imagenes/botonRegresar.gif" border="0" alt=""/>
                                </A>
                            </TD>
                        </TR>
                    </TABLE>
                    </CENTER>
                    <BR>
                </TD>
            </TR>
        </TABLE>
    </form>
</CENTER>
<%@include file="../operacion/base.jsp"%>