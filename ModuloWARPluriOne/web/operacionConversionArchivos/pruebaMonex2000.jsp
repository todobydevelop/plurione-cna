<%@ page contentType="text/html" language="java" import="java.io.*,sis.obj.*, java.util.*,java.text.*"%>
<%@ include file="../operacion/validaSession.jsp" %>
<%
String param = request.getParameter("param");
/*
File nombreArchivos = new File("C:\\pruebas\\");
String[] listaTodos = nombreArchivos.list();
String [] restantes = new String[listaTodos.length];

for (int i = 0; i < listaTodos.length; i++) {
	if (listaTodos[i].endsWith("csv")) {
		restantes[i] = listaTodos[i];
	}
}
*/
//		 File file = new File("C:\\pruebas\\apo1.csv");
		 BufferedWriter salida = new BufferedWriter(new FileWriter("c:\\apo1.csv"));
		 String id;
		 String nombre;
		 String rfc;
		 String fechaIngreso;
		 String apoEmpr;
		 String apoEmpl;
		 String apoVol;

		 String linea = null;
		 Hashtable valores = new Hashtable();
         String[] abcArray;/* = {"A", "B", "C", "D", "E", "F", "G", "H", "I", "J", "K", "L", "M", "N", "O", "P", "Q", "R", "S", "T", "U", "V", "W", "X", "Y", "Z"};*/

		 for(int i=1; i<= 80000; i++){
			 id				= "100"+i;
			 //nombre = "Participante" + i + "A " +  "Participante" + i + "B " + "Participante" + i;
			 rfc				= "PRUEBARFC"+i;
			 fechaIngreso	= "12/12/2007";
			 apoEmpr			= "500";
			 apoEmpl			= "500";
			 apoVol				= "0";



			 salida.write(id + "," + "ParticipanteA " + ","
            +  "ParticipanteB, "
            +  "PartC, "
             + rfc + "," + fechaIngreso + "," + new Double(apoEmpr.trim()) + "," + new Double(apoEmpl.trim()) + "," + new Double(apoVol.trim()) + ",CURP" + i + "\n");
		 }
		 salida.close();
%>
