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
  
  //Obtener el porcentaje que se le puede descontar para su(s) pensionada(s)
  sis.ejb.EjbParticipantesRemote ejbPart = new sis.ejb.AccesoEJB().inicializaEjbParticipantes();
  ObjParticipante objParticipanteTemp = ejbPart.buscaParticipante(idParticipante);
  
  String valorPorcentaje = ejbPart.buscaInformacionDeParticipante(objParticipanteTemp.getClave(), objParticipanteTemp.getIdGrupo(), plan, 58); //58: Porcentaje de Descuento Pensionada
  
  Vector listaObjPC = new sis.ejb.AccesoEJB().inicializaEjbParametrosCuentas().traerParametrosDeCuenta(idParticipante, plan, "Pensionada");
  double porcentajeTotal = 0;
  for (int i = 0; i < listaObjPC.size(); i++) {
    int idBeneficiario = Integer.parseInt(((ObjParametroCuenta) listaObjPC.get(i)).getValor());
    ObjBeneficiario objBeneficiario = new sis.ejb.AccesoEJB().inicializaEjbBeneficiarios().traerBeneficiario(idBeneficiario);
    porcentajeTotal += objBeneficiario.getPorcentaje();
  }

  double porcentajeRestante = Double.parseDouble(valorPorcentaje) - porcentajeTotal;
  
%>

<script language="javascript">
<!--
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
        document.frmAgregarBeneficiarios.method="POST";
        document.frmAgregarBeneficiarios.action="agregaPensionadaConfirmado.jsp?idParticipante=<%= idParticipante %>";
        document.frmAgregarBeneficiarios.submit();
    }
}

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

-->
</script>
<script src="../popcalendar.js"></script>
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
    <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>AGREGAR PENSIONADA</B></TD></TR>
    <TR>
        <TD BGCOLOR="#FFFFFF">
            <BR>
            <FORM NAME = "frmAgregarBeneficiarios" METHOD="POST" ACTION="agregaPensionadaConfirmado.jsp?idParticipante=<%= idParticipante %>">
                <CENTER>
                    <TABLE>
                        <TR>
                            <TD CLASS="campo">Identificador:</TD>
                            <TD><input name="identificador" id="identificador" type="text" size="50"></TD>
			</TR>
			<TR>
                            <TD CLASS="campo">Nombre:</TD>
                            <TD><input name="nombre" id="nombre" type="text" size="50"></TD>
			</TR>
			<TR>
                            <TD CLASS="campo">Porcentaje:</TD>
                            <TD><input name="porcentaje" id="porcentaje" type="text" size="50" onkeyup="compPorcentajes(event);" onkeypress="return float_data(this.id);" ></TD>
			</TR>
                        <TR><TD BGCOLOR="#FFFFFF" ALIGN="center" colspan="2"><SPAN CLASS="listaMensajeAlerta"><div id='msjLimite'></div></SPAN></TD></TR>
			<TR>
                            <td colspan="2">
                            <table>
                                <tr>
                                    <TD ALIGN="RIGHT">
                                        <div id="registrar" style="display: none;">
                                        <a href="#" onClick="validaPagina()"><img src="../imagenes/botonAgregar.gif" border="0" alt="" /></a>
                                        </div>
                                    </TD>
                                    <TD ALIGN="RIGHT">
                                        <A HREF="listaPensionadas.jsp?idParticipante=<%= idParticipante %>"><img src="../imagenes/botonRegresar.gif" border="0" alt=""/></A>
                                    </TD>
				</tr>
                            </table>
                            </td>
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