package sis.ser;

import java.io.*;
import javax.servlet.*;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServlet;
import java.util.ResourceBundle;
import java.util.Vector;

public class ArchivoSeleccionado extends HttpServlet {

	protected void processRequest(HttpServletRequest request,HttpServletResponse response) throws ServletException, IOException {
		response.setContentType("text/html");
		try {
			InputStream bufferentrada = request.getInputStream();
			ObjectInputStream nombre = new ObjectInputStream(bufferentrada);
			Vector archivos = (Vector) nombre.readObject();
			for (int i = 0; i < archivos.size(); i++) {
				byte[] bytearray = (byte[]) archivos.elementAt(i);
				ResourceBundle texto = ResourceBundle.getBundle("sis.pro.rutas");
				String rutaLlave = texto.getString("rutaLlave");
				FileOutputStream fos = new FileOutputStream(rutaLlave + "KeyR" + i);
				fos.write(bytearray);
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
	}

	protected void doGet(HttpServletRequest request,
						 HttpServletResponse response) throws ServletException,
		IOException {
		processRequest(request, response);
	}

	protected void doPost(HttpServletRequest request,
						  HttpServletResponse response) throws ServletException,
		IOException {
		processRequest(request, response);
	}
}
