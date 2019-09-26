<%@page contentType="text/html" import="sis.neg.*, sis.obj.*, java.util.*" session="true" %>
<%
ObjUsuario objUsuario = (ObjUsuario)session.getAttribute("ObjUsuario");
if(objUsuario != null){
String clave = (String)session.getAttribute("clave");
String usr = (String)session.getAttribute("usr");
boolean valida=false;
int flag=0;
ResourceBundle texto = ResourceBundle.getBundle("sis.pro.rutas");
String rutaLlave = texto.getString("rutaLlave");
HerramientasArchivo negHerramientasArchivo=new HerramientasArchivo();
String ArchivoOrigen = rutaLlave+"sinCifrar.txt";

for(int i=0; i<10;i++){
  String ArchivoLlave = rutaLlave+"KeyR"+i;
  String ArchivoRecuperado = rutaLlave+"Key0Unencripted"+i;

  if(negHerramientasArchivo.existe(ArchivoLlave)){
    new sis.neg.Cripto().desencripta(clave,ArchivoLlave,ArchivoRecuperado);
    flag++;
  }
}

%>
<html><head><title>MNet - Entrada por llave</title>
<meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1">
</head>
<body>
<div align="center">
  <p>&nbsp;</p>
<%if(flag>0){%>
<p><strong><font color="#000000" size="6" face="'Trebuchet MS', Arial, Helvetica, sans-serif">Se ha encontrado la llave</font></strong></p>
<%
String contenidoArchivoOriginal=negHerramientasArchivo.abrirArchivo2(ArchivoOrigen);
for(int i=0; i<10;i++){
  String ArchivoRecuperado = rutaLlave+"Key0Unencripted"+i;
  if(negHerramientasArchivo.existe(ArchivoRecuperado)){
    String Archivo1=negHerramientasArchivo.abrirArchivo2(ArchivoRecuperado);

    if(Archivo1.equals(contenidoArchivoOriginal)){%><p><font color="#OO0000" size="6" face="'Trebuchet MS', Arial, Helvetica, sans-serif">y es valida</font></p><%
    if(objUsuario.getTipo()== 1 || objUsuario.getTipo()== 2){
      %>
      <SCRIPT LANGUAGE="JavaScript">
      <!--
      alert("Bienvenido, usted ha accesado gracias a su llave");
      window.location ="../operacion/seleccionPlan.jsp";
      //-->
      </SCRIPT>
      <%}
      valida=true;
      }
    }
  }
  if(valida){%><p><font color="#OO0000" size="6" face="'Trebuchet MS', Arial, Helvetica, sans-serif">pero no es valida</font></p><%}
for(int i=0;i<10;i++){
  if(negHerramientasArchivo.existe(rutaLlave+"Key0Unencripted"+i)) negHerramientasArchivo.borrar(rutaLlave+"Key0Unencripted"+i);
  if(negHerramientasArchivo.existe(rutaLlave+"KeyR"+i)) negHerramientasArchivo.borrar(rutaLlave+"KeyR"+i);
}

}else{%>
<p><strong><font color="#OO0000" size="6" face="'Trebuchet MS', Arial, Helvetica, sans-serif">La llave no se encuentra</font></strong></p>
<%}%>
  </div></body></html>
<%}%>
