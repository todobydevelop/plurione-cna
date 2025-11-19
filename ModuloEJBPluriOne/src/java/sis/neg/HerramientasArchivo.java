package sis.neg;

import sis.dat.*;
import javax.swing.*;
import java.util.*;
import java.io.*;
import java.awt.*;
import java.util.zip.ZipOutputStream;
import java.util.zip.ZipEntry;
import sis.obj.*;
import java.nio.charset.*;

public class HerramientasArchivo {

	public HerramientasArchivo(){}

	public static Vector obtenElementosArchivoPP(String path) {
		Vector datosArchivo = new Vector();

		try {
			File file = new File(path); // Abrimos archivo
			FileReader openFile = new FileReader(file);
			BufferedReader in = new BufferedReader(openFile);
			String linea = null;
			while ( (linea = in.readLine()) != null) {
				DatAportacionPP datAportacionPP = new DatAportacionPP();
				StringTokenizer lineaPartida = new StringTokenizer(linea, ",");

                datAportacionPP.setRFC(lineaPartida.nextToken());
                datAportacionPP.setNombre(lineaPartida.nextToken());
				datAportacionPP.setClave(lineaPartida.nextToken());
				datAportacionPP.setFechaAlta(lineaPartida.nextToken());
				datAportacionPP.setEmpresaBasica(Double.parseDouble(lineaPartida.nextToken()));
				datAportacionPP.setEmpresaAdicional(Double.parseDouble(lineaPartida.nextToken()));
				datAportacionPP.setEmpleadoBasica(Double.parseDouble(lineaPartida.nextToken()));
				datAportacionPP.setEmpleadoAdicional(Double.parseDouble(lineaPartida.nextToken()));
                datAportacionPP.setEmpleadoComplementaria(Double.parseDouble(lineaPartida.nextToken()));

				datosArchivo.addElement(datAportacionPP);
			}
			in.close(); // Cierra archivo
			openFile.close();
		} catch (Exception e) {
			e.printStackTrace();
		}
        return datosArchivo;
	}
        
	public static Vector obtenElementosArchivoInteresesPensiones(String path) {
		Vector datosArchivo = new Vector();

		try {
			File file = new File(path); // Abrimos archivo
			FileReader openFile = new FileReader(file);
			BufferedReader in = new BufferedReader(openFile);
			String linea = null;
			while ( (linea = in.readLine()) != null) {
				DatInteresesPensiones datIntereses = new DatInteresesPensiones();
				StringTokenizer lineaPartida = new StringTokenizer(linea, ",");

				datIntereses.setIdParticipante(lineaPartida.nextToken());
				datIntereses.setEmpresaBasica(Double.parseDouble(lineaPartida.nextToken()));
				datIntereses.setEmpresaAdicional(Double.parseDouble(lineaPartida.nextToken()));
				datIntereses.setEmpleadoBasica(Double.parseDouble(lineaPartida.nextToken()));
				datIntereses.setEmpleadoAdicional(Double.parseDouble(lineaPartida.nextToken()));
				datIntereses.setEmpleadoComplementaria(Double.parseDouble(lineaPartida.nextToken()));
				datIntereses.setEmpleadoComplementariaExcedida(Double.parseDouble(lineaPartida.nextToken()));
				datosArchivo.addElement(datIntereses);
			}
			in.close(); // Cierra archivo
			openFile.close();
		} catch (Exception e) {
			e.printStackTrace();
		}
		return datosArchivo;
	}

    public static Vector obtenElementosArchivoFA(String path, String tipo) {
        Vector datosArchivo = new Vector();
        Vector datosClasificacion = new Vector();
        DatClasificacionParticipante datClasificacionParticipante = null;
        boolean primeraLineaProcesada = false; // Para manejar el BOM solo una vez

        try {
            File file = new File(path);

            // CAMBIO: Usar FileInputStream e InputStreamReader con UTF-8
            FileInputStream fis = new FileInputStream(file);
            InputStreamReader isr = new InputStreamReader(fis, StandardCharsets.UTF_8); // O "UTF-8" como String
            BufferedReader in = new BufferedReader(isr);

            String linea = null;

            if (tipo.equals("0")) { // Sin informacion de Salarios
                while ((linea = in.readLine()) != null) {
                    DatAportacionFA datAportacionFA = new DatAportacionFA();
                    datClasificacionParticipante = new DatClasificacionParticipante();
                    StringTokenizer lineaPartida = new StringTokenizer(linea, ",");

                    String rfc = lineaPartida.nextToken();
                    if (!primeraLineaProcesada) {
                        rfc = limpiarBom(rfc);
                        primeraLineaProcesada = true;
                    }
                    datAportacionFA.setRFC(rfc);
                    datAportacionFA.setNombre(lineaPartida.nextToken());
                    datAportacionFA.setClave(lineaPartida.nextToken());
                    // ... (resto del código para tipo "0" sin cambios)
                    datClasificacionParticipante.setRegion(lineaPartida.nextToken());
                    datClasificacionParticipante.setSucursal(lineaPartida.nextToken());
                    datClasificacionParticipante.setTipoNomina(Integer.parseInt(lineaPartida.nextToken()));
                    datClasificacionParticipante.setTipoContrato(Integer.parseInt(lineaPartida.nextToken()));
                    datClasificacionParticipante.setTipoParticipante(Integer.parseInt(lineaPartida.nextToken()));
                    datClasificacionParticipante.setTipoPuesto(Integer.parseInt(lineaPartida.nextToken()));
                    datAportacionFA.setFechaAlta(lineaPartida.nextToken());
                    datAportacionFA.setEmpresa(Double.parseDouble(lineaPartida.nextToken()));
                    datAportacionFA.setEmpleado(Double.parseDouble(lineaPartida.nextToken()));
                    datAportacionFA.setAdicional(Double.parseDouble(lineaPartida.nextToken()));
                    datosArchivo.addElement(datAportacionFA);
                    datosClasificacion.addElement(datClasificacionParticipante);
                }
            } else if (tipo.equals("1")) { // Con informacion de Salarios
                while ((linea = in.readLine()) != null) {
                    DatAportacionFA datAportacionFA = new DatAportacionFA();
                    datClasificacionParticipante = new DatClasificacionParticipante();
                    StringTokenizer lineaPartida = new StringTokenizer(linea, ",");

                    String rfc = lineaPartida.nextToken();
                    if (!primeraLineaProcesada) {
                        rfc = limpiarBom(rfc);
                        primeraLineaProcesada = true;
                    }
                    datAportacionFA.setRFC(rfc);
                    datAportacionFA.setNombre(lineaPartida.nextToken());
                    datAportacionFA.setClave(lineaPartida.nextToken());
                    // ... (resto del código para tipo "1" sin cambios)
                    datClasificacionParticipante.setRegion(lineaPartida.nextToken());
                    datClasificacionParticipante.setSucursal(lineaPartida.nextToken());
                    datClasificacionParticipante.setTipoNomina(Integer.parseInt(lineaPartida.nextToken()));
                    datClasificacionParticipante.setTipoContrato(Integer.parseInt(lineaPartida.nextToken()));
                    datClasificacionParticipante.setTipoParticipante(Integer.parseInt(lineaPartida.nextToken()));
                    datClasificacionParticipante.setTipoPuesto(Integer.parseInt(lineaPartida.nextToken()));
                    datAportacionFA.setFechaAlta(lineaPartida.nextToken());
                    datAportacionFA.setSalarioBruto(Double.parseDouble(lineaPartida.nextToken()));
                    datAportacionFA.setSalarioNeto(Double.parseDouble(lineaPartida.nextToken()));
                    datAportacionFA.setEmpresa(Double.parseDouble(lineaPartida.nextToken()));
                    datAportacionFA.setEmpleado(Double.parseDouble(lineaPartida.nextToken()));
                    datAportacionFA.setAdicional(Double.parseDouble(lineaPartida.nextToken()));
                    datosArchivo.addElement(datAportacionFA);
                    datosClasificacion.addElement(datClasificacionParticipante);
                }
            } else if (tipo.equals("2")) { // Monex
                 while ((linea = in.readLine()) != null) {
                    DatAportacionFA datAportacionFA = new DatAportacionFA();
                    datClasificacionParticipante = new DatClasificacionParticipante();
                    StringTokenizer lineaPartida = new StringTokenizer(linea, ",");

                    String rfc = lineaPartida.nextToken();
                    if (!primeraLineaProcesada) {
                        rfc = limpiarBom(rfc);
                        primeraLineaProcesada = true;
                    }
                    datAportacionFA.setRFC(rfc);
                    // ... (resto del código para tipo "2" sin cambios)
                    datAportacionFA.setNombre(lineaPartida.nextToken());
                    datAportacionFA.setClave(lineaPartida.nextToken());
                    datClasificacionParticipante.setRegion(lineaPartida.nextToken());
                    datClasificacionParticipante.setSucursal(lineaPartida.nextToken());
                    datClasificacionParticipante.setTipoNomina(Integer.parseInt(lineaPartida.nextToken()));
                    datClasificacionParticipante.setTipoContrato(Integer.parseInt(lineaPartida.nextToken()));
                    datClasificacionParticipante.setTipoParticipante(Integer.parseInt(lineaPartida.nextToken()));
                    datClasificacionParticipante.setTipoPuesto(Integer.parseInt(lineaPartida.nextToken()));
                    datAportacionFA.setFechaAlta(lineaPartida.nextToken());
                    lineaPartida.nextToken(); // Salta campos
                    lineaPartida.nextToken();
                    lineaPartida.nextToken();
                    lineaPartida.nextToken();
                    lineaPartida.nextToken();
                    lineaPartida.nextToken();
                    lineaPartida.nextToken();
                    lineaPartida.nextToken();
                    lineaPartida.nextToken();
                    datAportacionFA.setEmpresa(Double.parseDouble(lineaPartida.nextToken()));
                    datAportacionFA.setEmpleado(Double.parseDouble(lineaPartida.nextToken()));
                    datAportacionFA.setPrepago(Double.parseDouble(lineaPartida.nextToken()));
                    datAportacionFA.setAdicional(Double.parseDouble(lineaPartida.nextToken()));
                    lineaPartida.nextToken(); // Salta campos
                    lineaPartida.nextToken();
                    lineaPartida.nextToken();
                    lineaPartida.nextToken();
                    datosArchivo.addElement(datAportacionFA);
                    datosClasificacion.addElement(datClasificacionParticipante);
                }
            } else if (tipo.equals("3")) { // Monex Multiplan
                while ((linea = in.readLine()) != null) {
                    DatAportacionFA datAportacionFA = new DatAportacionFA();
                    datClasificacionParticipante = new DatClasificacionParticipante();
                    StringTokenizer lineaPartida = new StringTokenizer(linea, ",");

                    String clave = lineaPartida.nextToken(); // CLAVE es el primer campo aquí
                    if (!primeraLineaProcesada) {
                        clave = limpiarBom(clave);
                        primeraLineaProcesada = true;
                    }
                    datAportacionFA.setClave(clave);
                    // ... (resto del código para tipo "3" sin cambios)
                    datAportacionFA.setNombre(lineaPartida.nextToken());
                    datAportacionFA.setRFC(lineaPartida.nextToken());
                    datAportacionFA.setCurp(lineaPartida.nextToken());
                    datClasificacionParticipante.setRegion(lineaPartida.nextToken());
                    datClasificacionParticipante.setSucursal(lineaPartida.nextToken());
                    datClasificacionParticipante.setTipoNomina(Integer.parseInt(lineaPartida.nextToken()));
                    datClasificacionParticipante.setTipoContrato(Integer.parseInt(lineaPartida.nextToken()));
                    datClasificacionParticipante.setTipoParticipante(Integer.parseInt(lineaPartida.nextToken()));
                    datClasificacionParticipante.setTipoPuesto(Integer.parseInt(lineaPartida.nextToken()));
                    datAportacionFA.setNumeroDeCuenta(lineaPartida.nextToken());
                    datAportacionFA.setClaveSpei(lineaPartida.nextToken());
                    datAportacionFA.setSueldo(lineaPartida.nextToken());
                    datAportacionFA.setEmpresa(Double.parseDouble(lineaPartida.nextToken()));
                    datAportacionFA.setEmpleado(Double.parseDouble(lineaPartida.nextToken()));
                    datAportacionFA.setAdicional(Double.parseDouble(lineaPartida.nextToken()));
                    datAportacionFA.setExtraordinaria(Double.parseDouble(lineaPartida.nextToken()));
                    datAportacionFA.setVecSeguroBeneficiario(null); // Asumiendo que la lógica de beneficiarios está comentada
                    datosArchivo.addElement(datAportacionFA);
                    datosClasificacion.addElement(datClasificacionParticipante);
                }
            } else if (tipo.equals("4")) { // Fonac
                while ((linea = in.readLine()) != null) {
                    DatAportacionFA datAportacionFA = new DatAportacionFA();
                    datClasificacionParticipante = new DatClasificacionParticipante();
                    StringTokenizer lineaPartida = new StringTokenizer(linea, ",");

                    String rfc = lineaPartida.nextToken();
                    if (!primeraLineaProcesada) {
                        rfc = limpiarBom(rfc);
                        primeraLineaProcesada = true;
                    }
                    datAportacionFA.setRFC(rfc);
                    // ... (resto del código para tipo "4" sin cambios)
                    datAportacionFA.setNombre(lineaPartida.nextToken());
                    datAportacionFA.setClave(lineaPartida.nextToken());
                    datClasificacionParticipante.setRegion(lineaPartida.nextToken());
                    datClasificacionParticipante.setSucursal(lineaPartida.nextToken());
                    datClasificacionParticipante.setTipoNomina(Integer.parseInt(lineaPartida.nextToken()));
                    datClasificacionParticipante.setTipoContrato(Integer.parseInt(lineaPartida.nextToken()));
                    datClasificacionParticipante.setTipoParticipante(Integer.parseInt(lineaPartida.nextToken()));
                    datClasificacionParticipante.setTipoPuesto(Integer.parseInt(lineaPartida.nextToken()));
                    datAportacionFA.setTipo(lineaPartida.nextToken());
                    datAportacionFA.setInicial(Double.parseDouble(lineaPartida.nextToken()));
                    datAportacionFA.setEmpresa(Double.parseDouble(lineaPartida.nextToken()));
                    datAportacionFA.setEmpleado(Double.parseDouble(lineaPartida.nextToken()));
                    datAportacionFA.setAdicional(Double.parseDouble(lineaPartida.nextToken()));
                    datosArchivo.addElement(datAportacionFA);
                    datosClasificacion.addElement(datClasificacionParticipante);
                }
            } else if (tipo.equals("6")) { // Educacional
                 while ((linea = in.readLine()) != null) {
                    DatAportacionFA datAportacionFA = new DatAportacionFA();
                    datClasificacionParticipante = new DatClasificacionParticipante();
                    StringTokenizer lineaPartida = new StringTokenizer(linea, ",");

                    String rfc = lineaPartida.nextToken();
                    if (!primeraLineaProcesada) {
                        rfc = limpiarBom(rfc);
                        primeraLineaProcesada = true;
                    }
                    datAportacionFA.setRFC(rfc);
                    // ... (resto del código para tipo "6" sin cambios)
                    datAportacionFA.setNombre(lineaPartida.nextToken());
                    datAportacionFA.setClave(lineaPartida.nextToken());
                    datClasificacionParticipante.setRegion(lineaPartida.nextToken());
                    datClasificacionParticipante.setSucursal(lineaPartida.nextToken());
                    datClasificacionParticipante.setTipoNomina(Integer.parseInt(lineaPartida.nextToken()));
                    datClasificacionParticipante.setTipoContrato(Integer.parseInt(lineaPartida.nextToken()));
                    datClasificacionParticipante.setTipoParticipante(Integer.parseInt(lineaPartida.nextToken()));
                    datClasificacionParticipante.setTipoPuesto(Integer.parseInt(lineaPartida.nextToken()));
                    datAportacionFA.setNumeroDeCuenta(lineaPartida.nextToken());
                    datAportacionFA.setClaveSpei(lineaPartida.nextToken());
                    datAportacionFA.setEmpresa(Double.parseDouble(lineaPartida.nextToken()));
                    datAportacionFA.setEmpleado(Double.parseDouble(lineaPartida.nextToken()));
                    datAportacionFA.setAdicional(Double.parseDouble(lineaPartida.nextToken()));
                    datosArchivo.addElement(datAportacionFA);
                    datosClasificacion.addElement(datClasificacionParticipante);
                }
            } else if (tipo.equals("7")) { // Jabil
                 while ((linea = in.readLine()) != null) {
                    DatAportacionFA datAportacionFA = new DatAportacionFA();
                    datClasificacionParticipante = new DatClasificacionParticipante();
                    StringTokenizer lineaPartida = new StringTokenizer(linea, ",");
                    
                    String rfc = lineaPartida.nextToken();
                    if (!primeraLineaProcesada) {
                        rfc = limpiarBom(rfc);
                        primeraLineaProcesada = true;
                    }
                    datAportacionFA.setRFC(rfc);
                    // ... (resto del código para tipo "7" sin cambios)
                    datAportacionFA.setNombre(lineaPartida.nextToken());
                    datAportacionFA.setClave(lineaPartida.nextToken());
                    datClasificacionParticipante.setRegion(lineaPartida.nextToken());
                    datClasificacionParticipante.setSucursal(lineaPartida.nextToken());
                    datClasificacionParticipante.setTipoNomina(Integer.parseInt(lineaPartida.nextToken()));
                    datClasificacionParticipante.setTipoContrato(Integer.parseInt(lineaPartida.nextToken()));
                    datClasificacionParticipante.setTipoParticipante(Integer.parseInt(lineaPartida.nextToken()));
                    datClasificacionParticipante.setTipoPuesto(Integer.parseInt(lineaPartida.nextToken()));
                    datAportacionFA.setFechaNacimiento(lineaPartida.nextToken());
                    datAportacionFA.setEmpresa(Double.parseDouble(lineaPartida.nextToken()));
                    datAportacionFA.setEmpleado(Double.parseDouble(lineaPartida.nextToken()));
                    datAportacionFA.setAdicional(Double.parseDouble(lineaPartida.nextToken()));
                    datosArchivo.addElement(datAportacionFA);
                    datosClasificacion.addElement(datClasificacionParticipante);
                }
            }

            // Asegúrate de cerrar los streams en un bloque finally o usar try-with-resources (como se muestra arriba)
            in.close();
            isr.close();
            fis.close();

        } catch (Exception e) {
            e.printStackTrace(); // Es buena idea loggear esto o manejarlo de forma más robusta
        }

        Vector aEnviar = new Vector();
        aEnviar.add(datosArchivo);
        aEnviar.add(datosClasificacion);
        return aEnviar;
    }

    // Método auxiliar para limpiar el BOM
    private static String limpiarBom(String texto) {
        if (texto != null && texto.startsWith("\uFEFF")) {
            return texto.substring(1);
        }
        return texto;
    }

	public static ArrayList obtenElementosArchivoFAArrayList(String path, String tipo) {
			ArrayList datosArchivo = new ArrayList();
			ArrayList datosClasificacion = new ArrayList();
			DatClasificacionParticipante datClasificacionParticipante = null;
			try {
				File file = new File(path); // Abrimos archivo
				FileReader openFile = new FileReader(file);
				BufferedReader in = new BufferedReader(openFile);
				String linea = null;
				if(tipo.equals("0")){//Sin informacion de Salarios
					while ( (linea = in.readLine()) != null) {
						DatAportacionFA datAportacionFA = new DatAportacionFA();
						datClasificacionParticipante = new DatClasificacionParticipante();
						StringTokenizer lineaPartida = new StringTokenizer(linea, ",");
						datAportacionFA.setRFC(lineaPartida.nextToken());
						datAportacionFA.setNombre(lineaPartida.nextToken());
						datAportacionFA.setClave(lineaPartida.nextToken());
						datClasificacionParticipante.setRegion(lineaPartida.nextToken());//Estos nuevos cambios se dan con el nuevo Layout
						datClasificacionParticipante.setSucursal(lineaPartida.nextToken());
						datClasificacionParticipante.setTipoNomina(Integer.parseInt(lineaPartida.nextToken()));
						datClasificacionParticipante.setTipoContrato(Integer.parseInt(lineaPartida.nextToken()));
						datClasificacionParticipante.setTipoParticipante(Integer.parseInt(lineaPartida.nextToken()));
						datClasificacionParticipante.setTipoPuesto(Integer.parseInt(lineaPartida.nextToken()));
						datAportacionFA.setFechaAlta(lineaPartida.nextToken());
						datAportacionFA.setEmpresa(Double.parseDouble(lineaPartida.nextToken()));
						datAportacionFA.setEmpleado(Double.parseDouble(lineaPartida.nextToken()));
						datAportacionFA.setAdicional(Double.parseDouble(lineaPartida.nextToken()));
						datosArchivo.add(datAportacionFA);
						datosClasificacion.add(datClasificacionParticipante);
					}
				}else if(tipo.equals("1")){//Con informacion de Salarios
					while ( (linea = in.readLine()) != null) {
						DatAportacionFA datAportacionFA = new DatAportacionFA();
						datClasificacionParticipante = new DatClasificacionParticipante();
						StringTokenizer lineaPartida = new StringTokenizer(linea, ",");
						datAportacionFA.setRFC(lineaPartida.nextToken());
						datAportacionFA.setNombre(lineaPartida.nextToken());
						datAportacionFA.setClave(lineaPartida.nextToken());
						datClasificacionParticipante.setRegion(lineaPartida.nextToken());//Estos nuevos cambios se dan con el nuevo Layout
						datClasificacionParticipante.setSucursal(lineaPartida.nextToken());
						datClasificacionParticipante.setTipoNomina(Integer.parseInt(lineaPartida.nextToken()));
						datClasificacionParticipante.setTipoContrato(Integer.parseInt(lineaPartida.nextToken()));
						datClasificacionParticipante.setTipoParticipante(Integer.parseInt(lineaPartida.nextToken()));
						datClasificacionParticipante.setTipoPuesto(Integer.parseInt(lineaPartida.nextToken()));
						datAportacionFA.setFechaAlta(lineaPartida.nextToken());
						datAportacionFA.setSalarioBruto(Double.parseDouble(lineaPartida.nextToken()));
						datAportacionFA.setSalarioNeto(Double.parseDouble(lineaPartida.nextToken()));
						datAportacionFA.setEmpresa(Double.parseDouble(lineaPartida.nextToken()));
						datAportacionFA.setEmpleado(Double.parseDouble(lineaPartida.nextToken()));
						datAportacionFA.setAdicional(Double.parseDouble(lineaPartida.nextToken()));
						datosArchivo.add(datAportacionFA);
						datosClasificacion.add(datClasificacionParticipante);
					}
				}else if(tipo.equals("2")){//Monex
					while ( (linea = in.readLine()) != null) {
						DatAportacionFA datAportacionFA = new DatAportacionFA();
						datClasificacionParticipante = new DatClasificacionParticipante();
						StringTokenizer lineaPartida = new StringTokenizer(linea, ",");
						datAportacionFA.setRFC(lineaPartida.nextToken());
						datAportacionFA.setNombre(lineaPartida.nextToken());
						datAportacionFA.setClave(lineaPartida.nextToken());
						datClasificacionParticipante.setRegion(lineaPartida.nextToken());//Estos nuevos cambios se dan con el nuevo Layout
						datClasificacionParticipante.setSucursal(lineaPartida.nextToken());
						datClasificacionParticipante.setTipoNomina(Integer.parseInt(lineaPartida.nextToken()));
						datClasificacionParticipante.setTipoContrato(Integer.parseInt(lineaPartida.nextToken()));
						datClasificacionParticipante.setTipoParticipante(Integer.parseInt(lineaPartida.nextToken()));
						datClasificacionParticipante.setTipoPuesto(Integer.parseInt(lineaPartida.nextToken()));
						datAportacionFA.setFechaAlta(lineaPartida.nextToken());
						lineaPartida.nextToken();
						lineaPartida.nextToken();
						lineaPartida.nextToken();
						lineaPartida.nextToken();
						lineaPartida.nextToken();
						lineaPartida.nextToken();
						lineaPartida.nextToken();
						lineaPartida.nextToken();
						lineaPartida.nextToken();
						datAportacionFA.setEmpresa(Double.parseDouble(lineaPartida.nextToken()));
						datAportacionFA.setEmpleado(Double.parseDouble(lineaPartida.nextToken()));
						datAportacionFA.setPrepago(Double.parseDouble(lineaPartida.nextToken())); //Selene 09-05-07
						datAportacionFA.setAdicional(Double.parseDouble(lineaPartida.nextToken()));
						lineaPartida.nextToken();
						lineaPartida.nextToken();
						lineaPartida.nextToken();
						lineaPartida.nextToken();
						datosArchivo.add(datAportacionFA);
						datosClasificacion.add(datClasificacionParticipante);
					}}
					else if(tipo.equals("3")){//Monex Multiplan
										while ( (linea = in.readLine()) != null) {
											DatAportacionFA datAportacionFA = new DatAportacionFA();
											datClasificacionParticipante = new DatClasificacionParticipante();
											StringTokenizer lineaPartida = new StringTokenizer(linea, ",");
											datAportacionFA.setClave(lineaPartida.nextToken());
											datAportacionFA.setNombre(lineaPartida.nextToken());
											datAportacionFA.setRFC(lineaPartida.nextToken());
											datAportacionFA.setCurp(lineaPartida.nextToken());
											datClasificacionParticipante.setRegion(lineaPartida.nextToken());//Estos nuevos cambios se dan con el nuevo Layout
											datClasificacionParticipante.setSucursal(lineaPartida.nextToken());
											datClasificacionParticipante.setTipoNomina(Integer.parseInt(lineaPartida.nextToken()));
											datClasificacionParticipante.setTipoContrato(Integer.parseInt(lineaPartida.nextToken()));
											datClasificacionParticipante.setTipoParticipante(Integer.parseInt(lineaPartida.nextToken()));
											datClasificacionParticipante.setTipoPuesto(Integer.parseInt(lineaPartida.nextToken()));
											datAportacionFA.setNumeroDeCuenta(lineaPartida.nextToken());
											datAportacionFA.setClaveSpei(lineaPartida.nextToken());
											datAportacionFA.setSueldo(lineaPartida.nextToken());
											datAportacionFA.setEmpresa(Double.parseDouble(lineaPartida.nextToken()));
											datAportacionFA.setEmpleado(Double.parseDouble(lineaPartida.nextToken()));
											datAportacionFA.setAdicional(Double.parseDouble(lineaPartida.nextToken()));
                                                                                        datAportacionFA.setExtraordinaria(Double.parseDouble(lineaPartida.nextToken()));
// <editor-fold defaultstate="collapsed" desc="Beneficiarios">
//											Vector vecSeguroBeneficiario = new Vector();
//											while(lineaPartida.hasMoreTokens()){
//												ObjSeguroBeneficiario objSeguroBeneficiario = new ObjSeguroBeneficiario();
//												int tipoA = Integer.parseInt(lineaPartida.nextToken());
//												objSeguroBeneficiario.setTipoDeRegistro(tipoA);
//												int tipoB = Integer.parseInt(lineaPartida.nextToken());
//												objSeguroBeneficiario.setTipo(tipoB);
//
//												if(tipoA == 1 & tipoB == 1){
//													objSeguroBeneficiario.setAseguradora(lineaPartida.nextToken());
//													objSeguroBeneficiario.setDescripcion(lineaPartida.nextToken());
//													objSeguroBeneficiario.setEdad(Integer.parseInt(lineaPartida.nextToken()));
//													objSeguroBeneficiario.setPoliza(lineaPartida.nextToken());
//													objSeguroBeneficiario.setMonto(Double.parseDouble(lineaPartida.nextToken()));
//												}else if(tipoA == 1 & tipoB == 2){
//													objSeguroBeneficiario.setAseguradora(lineaPartida.nextToken());
//													objSeguroBeneficiario.setDescripcion(lineaPartida.nextToken());
//													objSeguroBeneficiario.setMonto(Double.parseDouble(lineaPartida.nextToken()));
//												}else if(tipoA == 1 & tipoB == 3){
//													objSeguroBeneficiario.setAseguradora(lineaPartida.nextToken());
//													objSeguroBeneficiario.setDescripcion(lineaPartida.nextToken());
//													objSeguroBeneficiario.setMonto(Double.parseDouble(lineaPartida.nextToken()));
//													objSeguroBeneficiario.setEdad(Integer.parseInt(lineaPartida.nextToken()));
//												}else if(tipoA == 2 & tipoB == 1){
//													objSeguroBeneficiario.setAseguradora(lineaPartida.nextToken());
//													objSeguroBeneficiario.setPoliza(lineaPartida.nextToken());
//													objSeguroBeneficiario.setDescripcion(lineaPartida.nextToken());
//													objSeguroBeneficiario.setMonto(Double.parseDouble(lineaPartida.nextToken()));
//													objSeguroBeneficiario.setFormaDePago(lineaPartida.nextToken());
//													objSeguroBeneficiario.setInicioVigencia(HerramientasFecha.convierteCadenaCortaALongReal(lineaPartida.nextToken()));
//													objSeguroBeneficiario.setFinVigencia(HerramientasFecha.convierteCadenaCortaALongReal(lineaPartida.nextToken()));
//												}
//
//												vecSeguroBeneficiario.addElement(objSeguroBeneficiario);
//											}
// </editor-fold>
											datAportacionFA.setVecSeguroBeneficiario(null);
											datosArchivo.add(datAportacionFA);
											datosClasificacion.add(datClasificacionParticipante);
					}
				}else if(tipo.equals("4")){//Fonac
					while ( (linea = in.readLine()) != null) {
						DatAportacionFA datAportacionFA = new DatAportacionFA();
						datClasificacionParticipante = new DatClasificacionParticipante();
						StringTokenizer lineaPartida = new StringTokenizer(linea, ",");
						datAportacionFA.setRFC(lineaPartida.nextToken());
						datAportacionFA.setNombre(lineaPartida.nextToken());
						datAportacionFA.setClave(lineaPartida.nextToken());
						datClasificacionParticipante.setRegion(lineaPartida.nextToken());//Estos nuevos cambios se dan con el nuevo Layout
						datClasificacionParticipante.setSucursal(lineaPartida.nextToken());
						datClasificacionParticipante.setTipoNomina(Integer.parseInt(lineaPartida.nextToken()));
						datClasificacionParticipante.setTipoContrato(Integer.parseInt(lineaPartida.nextToken()));
						datClasificacionParticipante.setTipoParticipante(Integer.parseInt(lineaPartida.nextToken()));
						datClasificacionParticipante.setTipoPuesto(Integer.parseInt(lineaPartida.nextToken()));
						datAportacionFA.setTipo(lineaPartida.nextToken());
						datAportacionFA.setInicial(Double.parseDouble(lineaPartida.nextToken()));
						datAportacionFA.setEmpresa(Double.parseDouble(lineaPartida.nextToken()));
						datAportacionFA.setEmpleado(Double.parseDouble(lineaPartida.nextToken()));
						datAportacionFA.setAdicional(Double.parseDouble(lineaPartida.nextToken()));
						datosArchivo.add(datAportacionFA);
						datosClasificacion.add(datClasificacionParticipante);
					}
				}else if(tipo.equals("6")){//Educacional
					while ( (linea = in.readLine()) != null) {
						DatAportacionFA datAportacionFA = new DatAportacionFA();
						datClasificacionParticipante = new DatClasificacionParticipante();
						StringTokenizer lineaPartida = new StringTokenizer(linea, ",");
						datAportacionFA.setRFC(lineaPartida.nextToken());
						datAportacionFA.setNombre(lineaPartida.nextToken());
						datAportacionFA.setClave(lineaPartida.nextToken());
						datClasificacionParticipante.setRegion(lineaPartida.nextToken());//Estos nuevos cambios se dan con el nuevo Layout
						datClasificacionParticipante.setSucursal(lineaPartida.nextToken());
						datClasificacionParticipante.setTipoNomina(Integer.parseInt(lineaPartida.nextToken()));
						datClasificacionParticipante.setTipoContrato(Integer.parseInt(lineaPartida.nextToken()));
						datClasificacionParticipante.setTipoParticipante(Integer.parseInt(lineaPartida.nextToken()));
						datClasificacionParticipante.setTipoPuesto(Integer.parseInt(lineaPartida.nextToken()));
                                                datAportacionFA.setNumeroDeCuenta(lineaPartida.nextToken());
                                                datAportacionFA.setClaveSpei(lineaPartida.nextToken());
						datAportacionFA.setEmpresa(Double.parseDouble(lineaPartida.nextToken()));
						datAportacionFA.setEmpleado(Double.parseDouble(lineaPartida.nextToken()));
						datAportacionFA.setAdicional(Double.parseDouble(lineaPartida.nextToken()));
						datosArchivo.add(datAportacionFA);
						datosClasificacion.add(datClasificacionParticipante);
					}
				}else if(tipo.equals("7")){//Jabil
					while ( (linea = in.readLine()) != null) {
						DatAportacionFA datAportacionFA = new DatAportacionFA();
						datClasificacionParticipante = new DatClasificacionParticipante();
						StringTokenizer lineaPartida = new StringTokenizer(linea, ",");
						datAportacionFA.setRFC(lineaPartida.nextToken());
						datAportacionFA.setNombre(lineaPartida.nextToken());
						datAportacionFA.setClave(lineaPartida.nextToken());
						datClasificacionParticipante.setRegion(lineaPartida.nextToken());//Estos nuevos cambios se dan con el nuevo Layout
						datClasificacionParticipante.setSucursal(lineaPartida.nextToken());
						datClasificacionParticipante.setTipoNomina(Integer.parseInt(lineaPartida.nextToken()));
						datClasificacionParticipante.setTipoContrato(Integer.parseInt(lineaPartida.nextToken()));
						datClasificacionParticipante.setTipoParticipante(Integer.parseInt(lineaPartida.nextToken()));
						datClasificacionParticipante.setTipoPuesto(Integer.parseInt(lineaPartida.nextToken()));
                                                datAportacionFA.setFechaNacimiento(lineaPartida.nextToken());
						datAportacionFA.setEmpresa(Double.parseDouble(lineaPartida.nextToken()));
						datAportacionFA.setEmpleado(Double.parseDouble(lineaPartida.nextToken()));
						datAportacionFA.setAdicional(Double.parseDouble(lineaPartida.nextToken()));
						datosArchivo.add(datAportacionFA);
						datosClasificacion.add(datClasificacionParticipante);
					}
				}
				in.close(); // Cierra archivo
				openFile.close();

			} catch (Exception e) {
				e.printStackTrace();
			}
			ArrayList aEnviar = new ArrayList();
			aEnviar.add(datosArchivo);
			aEnviar.add(datosClasificacion);
			return aEnviar;
	}

	public static Vector obtenElementosArchivoInfonavit(String path) {
		Vector datosArchivo = new Vector();

		try {
			File file = new File(path);
			FileReader openFile = new FileReader(file);
			BufferedReader in = new BufferedReader(openFile);
			String linea = null;
			while ( (linea = in.readLine()) != null) {
				DatAportacionInfonavit datAportacionInfonavit = new DatAportacionInfonavit();
				StringTokenizer lineaPartida = new StringTokenizer(linea, ",");

				datAportacionInfonavit.setNumeroDePrestamo(lineaPartida.nextToken());
                                datAportacionInfonavit.setNumeroSeguridadSocial(lineaPartida.nextToken());
                                datAportacionInfonavit.setNombre(lineaPartida.nextToken());
                                datAportacionInfonavit.setApellidoPaterno(lineaPartida.nextToken());
                                datAportacionInfonavit.setApellidoMaterno(lineaPartida.nextToken());
                                datAportacionInfonavit.setEdad(lineaPartida.nextToken());
                                datAportacionInfonavit.setRfc(lineaPartida.nextToken());
                                datAportacionInfonavit.setIdentificacion(lineaPartida.nextToken());
                                datAportacionInfonavit.setNumeroIdentificacion(lineaPartida.nextToken());
                                datAportacionInfonavit.setFechaValidezIdentificacion(lineaPartida.nextToken());
                                datAportacionInfonavit.setSexo(lineaPartida.nextToken());
                                datAportacionInfonavit.setEstadoCivil(lineaPartida.nextToken());
                                datAportacionInfonavit.setDireccion(lineaPartida.nextToken());
                                datAportacionInfonavit.setNumeroExterior(lineaPartida.nextToken());
                                datAportacionInfonavit.setNumeroInterior(lineaPartida.nextToken());
                                datAportacionInfonavit.setColoniaOFraccionamiento(lineaPartida.nextToken());
                                datAportacionInfonavit.setMunicipioODelegacion(lineaPartida.nextToken());
                                datAportacionInfonavit.setClaveEstado(lineaPartida.nextToken());
                                datAportacionInfonavit.setCodigoPostal(lineaPartida.nextToken());
                                datAportacionInfonavit.setPrefijoTelefono1(lineaPartida.nextToken());
                                datAportacionInfonavit.setNumeroTelefonico1(lineaPartida.nextToken());
                                datAportacionInfonavit.setNumeroCelular(lineaPartida.nextToken());
                                datAportacionInfonavit.setEmail(lineaPartida.nextToken());
                                datAportacionInfonavit.setFechaOtorgamientoCreditoInfonavit(lineaPartida.nextToken());
                                datAportacionInfonavit.setFechaOtorgamientoCreditoMonex(lineaPartida.nextToken());
                                datAportacionInfonavit.setNumeroCreditoInfonavit(lineaPartida.nextToken());
                                datAportacionInfonavit.setPlazoCreditoMeses(lineaPartida.nextToken());
                                datAportacionInfonavit.setMontoTotalCredito(lineaPartida.nextToken());
                                datAportacionInfonavit.setMontoDisponibleEfectivo(lineaPartida.nextToken());
                                datAportacionInfonavit.setPagoMensual(lineaPartida.nextToken());
                                datAportacionInfonavit.setNumeroTarjetaSiVale(lineaPartida.nextToken());
                                datAportacionInfonavit.setTasaDeInteres(lineaPartida.nextToken());
                                datAportacionInfonavit.setCat(lineaPartida.nextToken());
                                datAportacionInfonavit.setSaldoSubcuentaVivienda97(lineaPartida.nextToken());
                                datAportacionInfonavit.setFolioBuro(lineaPartida.nextToken());
                                datAportacionInfonavit.setCodigoOcupacion(lineaPartida.nextToken());
                                datAportacionInfonavit.setFechaDePago(lineaPartida.nextToken());
                                datAportacionInfonavit.setFechaDeCorte(lineaPartida.nextToken());

				datosArchivo.addElement(datAportacionInfonavit);
			}
			in.close();
			openFile.close();
		} catch (Exception e) {
			e.printStackTrace();
		}
		return datosArchivo;
	}
        
    public static Vector obtenElementosArchivoCajaFlexible(String path, int idGrupo, String opcion)
    {
        Vector datosArchivo = new Vector();
        Vector datosAnteriores = new Vector();
        Vector datosNuevos = new Vector();
        try
        {
            File file = new File(path);
            FileReader openFile = new FileReader(file);
            BufferedReader in = new BufferedReader(openFile);
            String linea = null;
            
            if (opcion.equals("1-1")) //Personas Designadas - AGREGAR
            {
                while ((linea = in.readLine()) != null)
                {
                    ObjBeneficiario beneficiario = new ObjBeneficiario();
                    StringTokenizer lineaPartida = new StringTokenizer(linea, ",");
                    ObjParticipante participante = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().buscaIdParticipanteYCuentaPorClave(lineaPartida.nextToken().trim(), idGrupo);
                    beneficiario.setIdCuenta(participante.getIdCuenta());
                    beneficiario.setIdParticipante(participante.getIdParticipante());
                    beneficiario.setDescripcion(lineaPartida.nextToken().trim());
                    long fechaNac = HerramientasFecha.convierteCadenaCortaALong(lineaPartida.nextToken().trim());
                    beneficiario.setFechaNacimiento(fechaNac);
                    long fechaAlta = HerramientasFecha.convierteCadenaCortaALong(lineaPartida.nextToken().trim());
                    beneficiario.setFechaAlta(fechaAlta);
                    beneficiario.setObjetivo(lineaPartida.nextToken().trim());
                    beneficiario.setNombre(lineaPartida.nextToken().trim());
                    beneficiario.setPorcentaje(Double.parseDouble(lineaPartida.nextToken().trim()));
                    datosArchivo.addElement(beneficiario);
                }
            }
            else if (opcion.equals("1-2")) //Personas Designadas - MODIFICAR
            {
                while ((linea = in.readLine()) != null)
                {
                    StringTokenizer lineaPartida = new StringTokenizer(linea, ",");
                    ObjParticipante participante = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().buscaIdParticipanteYCuentaPorClave(lineaPartida.nextToken().trim(), idGrupo);
                    
                    //El registro a actualizar (anterior)
                    ObjBeneficiario beneficiarioAnt = new ObjBeneficiario();
                    beneficiarioAnt.setIdCuenta(participante.getIdCuenta());
                    beneficiarioAnt.setIdParticipante(participante.getIdParticipante());
                    beneficiarioAnt.setDescripcion(lineaPartida.nextToken().trim());
                    long fechaNac = HerramientasFecha.convierteCadenaCortaALong(lineaPartida.nextToken().trim());
                    beneficiarioAnt.setFechaNacimiento(fechaNac);
                    beneficiarioAnt.setNombre(lineaPartida.nextToken().trim());
                    datosAnteriores.addElement(beneficiarioAnt);
                    
                    //El registro con los nuevos valores 
                    ObjBeneficiario beneficiarioNew = new ObjBeneficiario();
                    beneficiarioNew.setIdCuenta(participante.getIdCuenta());
                    beneficiarioNew.setIdParticipante(participante.getIdParticipante());
                    beneficiarioNew.setDescripcion(lineaPartida.nextToken().trim());
                    long fechaNacNew = HerramientasFecha.convierteCadenaCortaALong(lineaPartida.nextToken().trim());
                    beneficiarioNew.setFechaNacimiento(fechaNacNew);
                    long fechaAlta = HerramientasFecha.convierteCadenaCortaALong(lineaPartida.nextToken().trim());
                    beneficiarioNew.setFechaAlta(fechaAlta);
                    beneficiarioNew.setObjetivo(lineaPartida.nextToken().trim());
                    beneficiarioNew.setNombre(lineaPartida.nextToken());
                    beneficiarioNew.setPorcentaje(Double.parseDouble(lineaPartida.nextToken()));
                    
                    datosNuevos.addElement(beneficiarioNew);
                }
            }
            else if (opcion.equals("1-3")) //Personas Designadas - ELIMINAR
            {
                while ((linea = in.readLine()) != null)
                {
                    ObjBeneficiario beneficiario = new ObjBeneficiario();
                    StringTokenizer lineaPartida = new StringTokenizer(linea, ",");
                    ObjParticipante participante = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().buscaIdParticipanteYCuentaPorClave(lineaPartida.nextToken().trim(), idGrupo);
                    beneficiario.setIdCuenta(participante.getIdCuenta());
                    beneficiario.setIdParticipante(participante.getIdParticipante());
                    beneficiario.setDescripcion(lineaPartida.nextToken().trim());
                    long fechaNac = HerramientasFecha.convierteCadenaCortaALong(lineaPartida.nextToken().trim());
                    beneficiario.setFechaNacimiento(fechaNac);
                    beneficiario.setNombre(lineaPartida.nextToken().trim());
                    
                    Vector listaObjPC = new sis.ejb.AccesoEJB().inicializaEjbParametrosCuentas().traerParametrosDeCuenta(beneficiario.getIdParticipante(), "3", "Beneficiario");
                    for (int i = 0; i < listaObjPC.size(); i++) 
                    {
                        int idBeneficiario = Integer.parseInt(((ObjParametroCuenta) listaObjPC.get(i)).getValor());
                        ObjBeneficiario objBeneficiario = new sis.ejb.AccesoEJB().inicializaEjbBeneficiarios().traerBeneficiario(idBeneficiario);
                        if((beneficiario.getDescripcion().equals(objBeneficiario.getDescripcion())) && (beneficiario.getFechaNacimiento() == objBeneficiario.getFechaNacimiento()) && (beneficiario.getNombre().equals(objBeneficiario.getNombre())))
                        {
                            beneficiario.setIdBeneficiario(idBeneficiario);
                        }
                    }
                    
                    datosArchivo.addElement(beneficiario);
                }
            }
            else if (opcion.equals("2-1")) //Beneficiarios Seguros - AGREGAR
            {
                while ((linea = in.readLine()) != null)
                {
                    ObjBeneficiario beneficiario = new ObjBeneficiario();
                    StringTokenizer lineaPartida = new StringTokenizer(linea, ",");
                    ObjParticipante participante = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().buscaIdParticipanteYCuentaPorClave(lineaPartida.nextToken().trim(), idGrupo);
                    beneficiario.setIdCuenta(participante.getIdCuenta());
                    beneficiario.setIdParticipante(participante.getIdParticipante());
                    beneficiario.setDescripcion(lineaPartida.nextToken().trim());
                    beneficiario.setNombre(lineaPartida.nextToken().trim());
                    beneficiario.setPorcentaje(Double.parseDouble(lineaPartida.nextToken().trim()));
                    datosArchivo.addElement(beneficiario);
                }
            }
            else if (opcion.equals("2-2")) //Beneficiarios Seguros - MODIFICAR
            {
                while ((linea = in.readLine()) != null)
                {                    
                    StringTokenizer lineaPartida = new StringTokenizer(linea, ",");
                    ObjParticipante participante = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().buscaIdParticipanteYCuentaPorClave(lineaPartida.nextToken().trim(), idGrupo);
                    
                    //El registro a actualizar (anterior)
                    ObjBeneficiario beneficiarioAnt = new ObjBeneficiario();
                    beneficiarioAnt.setIdCuenta(participante.getIdCuenta());
                    beneficiarioAnt.setIdParticipante(participante.getIdParticipante());
                    beneficiarioAnt.setDescripcion(lineaPartida.nextToken().trim());
                    beneficiarioAnt.setNombre(lineaPartida.nextToken().trim());
                    
                    datosAnteriores.addElement(beneficiarioAnt);
                    
                    //El registro con los nuevos valores 
                    ObjBeneficiario beneficiarioNew = new ObjBeneficiario();
                    beneficiarioNew.setIdCuenta(participante.getIdCuenta());
                    beneficiarioNew.setIdParticipante(participante.getIdParticipante());
                    beneficiarioNew.setPorcentaje(Double.parseDouble(lineaPartida.nextToken().trim()));
                    beneficiarioNew.setDescripcion(lineaPartida.nextToken().trim());
                    beneficiarioNew.setNombre(lineaPartida.nextToken().trim());
                    
                    datosNuevos.addElement(beneficiarioNew);
                }
            }
            else if (opcion.equals("2-3")) //Beneficiarios Seguros - ELIMINAR
            {
                while ((linea = in.readLine()) != null)
                {                    
                    StringTokenizer lineaPartida = new StringTokenizer(linea, ",");
                    ObjParticipante participante = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().buscaIdParticipanteYCuentaPorClave(lineaPartida.nextToken().trim(), idGrupo);
                    
                    ObjBeneficiario beneficiario = new ObjBeneficiario();
                    beneficiario.setIdCuenta(participante.getIdCuenta());
                    beneficiario.setIdParticipante(participante.getIdParticipante());
                    beneficiario.setDescripcion(lineaPartida.nextToken().trim());
                    beneficiario.setNombre(lineaPartida.nextToken().trim());
                    
                    Vector listaObjPC = new sis.ejb.AccesoEJB().inicializaEjbParametrosCuentas().traerParametrosDeCuenta(beneficiario.getIdParticipante(), "3", "Seguro");
                    for (int i = 0; i < listaObjPC.size(); i++) 
                    {
                        int idBeneficiario = Integer.parseInt(((ObjParametroCuenta) listaObjPC.get(i)).getValor());
                        ObjBeneficiario objBeneficiario = new sis.ejb.AccesoEJB().inicializaEjbBeneficiarios().traerBeneficiario(idBeneficiario);
                        if((beneficiario.getDescripcion().equals(objBeneficiario.getDescripcion())) && (beneficiario.getNombre().equals(objBeneficiario.getNombre())))
                        {
                            beneficiario.setIdBeneficiario(idBeneficiario);
                        }
                    }
                    
                    datosArchivo.addElement(beneficiario);
                }
            }
            else if (opcion.equals("3-1")) //Beneficiarios Por Tipo de Aportación - AGREGAR
            {
                while ((linea = in.readLine()) != null)
                {
                    ObjAportacionesBeneficiario oab = new ObjAportacionesBeneficiario();
                    StringTokenizer lineaPartida = new StringTokenizer(linea, ",");
                    ObjParticipante participante = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().buscaIdParticipanteYCuentaPorClave(lineaPartida.nextToken().trim(), idGrupo);
                    oab.setIdCuenta(participante.getIdCuenta());
                    oab.setIdParticipante(participante.getIdParticipante());
                    oab.setDescripcion(lineaPartida.nextToken().trim());
                    oab.setNombre(lineaPartida.nextToken().trim());
                    oab.setPatrimonial(Double.parseDouble(lineaPartida.nextToken().trim()));
                    oab.setOrdinaria(Double.parseDouble(lineaPartida.nextToken().trim()));
                    oab.setUniversitaria(Double.parseDouble(lineaPartida.nextToken().trim()));
                    oab.setExtraordinaria(Double.parseDouble(lineaPartida.nextToken().trim()));
                    datosArchivo.addElement(oab);
                }
            }
            else if (opcion.equals("3-2")) //Beneficiarios Por Tipo de Aportación - MODIFICAR
            {
                while ((linea = in.readLine()) != null)
                {
                    StringTokenizer lineaPartida = new StringTokenizer(linea, ",");
                    ObjParticipante participante = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().buscaIdParticipanteYCuentaPorClave(lineaPartida.nextToken().trim(), idGrupo);
                    
                    //El registro a actualizar (anterior)
                    ObjAportacionesBeneficiario oabAnterior = new ObjAportacionesBeneficiario();
                    oabAnterior.setIdCuenta(participante.getIdCuenta());
                    oabAnterior.setIdParticipante(participante.getIdParticipante());
                    oabAnterior.setDescripcion(lineaPartida.nextToken().trim());
                    oabAnterior.setNombre(lineaPartida.nextToken().trim());
                    
                    datosAnteriores.addElement(oabAnterior);
                    
                    //El registro con los nuevos valores 
                    ObjAportacionesBeneficiario oabNew = new ObjAportacionesBeneficiario();
                    oabNew.setIdCuenta(participante.getIdCuenta());
                    oabNew.setIdParticipante(participante.getIdParticipante());
                    oabNew.setDescripcion(lineaPartida.nextToken().trim());
                    oabNew.setNombre(lineaPartida.nextToken().trim());
                    oabNew.setPatrimonial(Double.parseDouble(lineaPartida.nextToken().trim()));
                    oabNew.setOrdinaria(Double.parseDouble(lineaPartida.nextToken().trim()));
                    oabNew.setUniversitaria(Double.parseDouble(lineaPartida.nextToken().trim()));
                    oabNew.setExtraordinaria(Double.parseDouble(lineaPartida.nextToken().trim()));
                    
                    datosNuevos.addElement(oabNew);
                }
            }
            else if (opcion.equals("3-3")) //Beneficiarios Por Tipo de Aportación - ELIMINAR
            {
                while ((linea = in.readLine()) != null)
                {
                    ObjAportacionesBeneficiario oab = new ObjAportacionesBeneficiario();
                    StringTokenizer lineaPartida = new StringTokenizer(linea, ",");
                    ObjParticipante participante = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().buscaIdParticipanteYCuentaPorClave(lineaPartida.nextToken().trim(), idGrupo);
                    oab.setIdCuenta(participante.getIdCuenta());
                    oab.setIdParticipante(participante.getIdParticipante());
                    oab.setDescripcion(lineaPartida.nextToken().trim());
                    oab.setNombre(lineaPartida.nextToken().trim());
                    
                    datosArchivo.addElement(oab);
                }
            }
            else if (opcion.equals("4-1")) //Seguros - AGREGAR
            {
                while ((linea = in.readLine()) != null)
                {
                    ObjSeguro objSeguro = new ObjSeguro();
                    StringTokenizer lineaPartida = new StringTokenizer(linea, ",");
                    ObjParticipante participante = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().buscaIdParticipanteYCuentaPorClave(lineaPartida.nextToken().trim(), idGrupo);
                    objSeguro.setIdCuenta(participante.getIdCuenta());
                    objSeguro.setIdParticipante(participante.getIdParticipante());
                    objSeguro.setMecanica(lineaPartida.nextToken().trim());
                    String formaDePago = lineaPartida.nextToken().trim();
                    if((formaDePago.trim().toLowerCase().equals("mensual"))){
                            formaDePago = "1";
                    }else if((formaDePago.trim().toLowerCase().equals("anual"))){
                            formaDePago = "2";
                    }
                    objSeguro.setFormaPago(formaDePago);
                    objSeguro.setMonto(Double.parseDouble(lineaPartida.nextToken().trim()));
                    objSeguro.setNumeroPoliza(lineaPartida.nextToken().trim());
                    objSeguro.setAseguradora(lineaPartida.nextToken().trim());
                    objSeguro.setInicioVigencia((sis.neg.HerramientasFecha.convierteCadenaADate(lineaPartida.nextToken().trim())).getTime());
                    objSeguro.setFinVigemcia((sis.neg.HerramientasFecha.convierteCadenaADate(lineaPartida.nextToken().trim())).getTime());
                    datosArchivo.addElement(objSeguro);
                }
            }
            else if (opcion.equals("4-2")) //Seguros - MODIFICAR
            {
                while ((linea = in.readLine()) != null)
                {
                    StringTokenizer lineaPartida = new StringTokenizer(linea, ",");
                    ObjParticipante participante = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().buscaIdParticipanteYCuentaPorClave(lineaPartida.nextToken().trim(), idGrupo);
                    
                    //El registro a actualizar (anterior)
                    ObjSeguro objSeguroAnt = new ObjSeguro();
                    objSeguroAnt.setIdCuenta(participante.getIdCuenta());
                    objSeguroAnt.setIdParticipante(participante.getIdParticipante());
                    
                    //El registro con los nuevos valores
                    ObjSeguro objSeguroNew = new ObjSeguro();
                    objSeguroNew.setIdCuenta(participante.getIdCuenta());
                    objSeguroNew.setIdParticipante(participante.getIdParticipante());
                    objSeguroNew.setMecanica(lineaPartida.nextToken().trim());
                    String formaDePago = lineaPartida.nextToken().trim();
                    if((formaDePago.trim().toLowerCase().equals("mensual"))){
                            formaDePago = "1";
                    }else if((formaDePago.trim().toLowerCase().equals("anual"))){
                            formaDePago = "2";
                    }
                    objSeguroNew.setFormaPago(formaDePago);
                    objSeguroNew.setMonto(Double.parseDouble(lineaPartida.nextToken().trim()));
                    
                    objSeguroAnt.setNumeroPoliza(lineaPartida.nextToken().trim());
                    objSeguroAnt.setAseguradora(lineaPartida.nextToken().trim());
                    
                    objSeguroNew.setInicioVigencia((sis.neg.HerramientasFecha.convierteCadenaADate(lineaPartida.nextToken().trim())).getTime());
                    objSeguroNew.setFinVigemcia((sis.neg.HerramientasFecha.convierteCadenaADate(lineaPartida.nextToken().trim())).getTime());
                    objSeguroNew.setNumeroPoliza(lineaPartida.nextToken().trim());
                    objSeguroNew.setAseguradora(lineaPartida.nextToken().trim());
                    
                    datosAnteriores.addElement(objSeguroAnt);
                    datosNuevos.addElement(objSeguroNew);
                }
            }
            else if (opcion.equals("4-3")) //Seguros - ELIMINAR
            {
                while ((linea = in.readLine()) != null)
                {
                    ObjSeguro objSeguro = new ObjSeguro();
                    StringTokenizer lineaPartida = new StringTokenizer(linea, ",");
                    ObjParticipante participante = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().buscaIdParticipanteYCuentaPorClave(lineaPartida.nextToken().trim(), idGrupo);
                    objSeguro.setIdCuenta(participante.getIdCuenta());
                    objSeguro.setIdParticipante(participante.getIdParticipante());
                    objSeguro.setNumeroPoliza(lineaPartida.nextToken().trim());
                    objSeguro.setAseguradora(lineaPartida.nextToken().trim());
                    
                    datosArchivo.addElement(objSeguro);
                }
            }
            in.close();
            openFile.close();
        }
        catch (Exception e)
        {
            e.printStackTrace();
        }
        //Ordenamos el Vector utilizando el idCuenta
        if (opcion.equals("3-2"))
        {
            Collections.sort(datosAnteriores, new sis.neg.OrdenarAportacionesBeneficiariosPorIdCuentaDelParticipante());
            Collections.sort(datosNuevos, new sis.neg.OrdenarAportacionesBeneficiariosPorIdCuentaDelParticipante());
            datosArchivo.add(datosAnteriores);
            datosArchivo.add(datosNuevos);
        } 
        else if (opcion.equals("3-1") || opcion.equals("3-3"))
        {
            Collections.sort(datosArchivo, new sis.neg.OrdenarAportacionesBeneficiariosPorIdCuentaDelParticipante());
        }
        else if (opcion.equals("4-2"))
        {
            Collections.sort(datosAnteriores, new sis.neg.OrdenarSegurosPorIdCuentaDelParticipante());
            Collections.sort(datosNuevos, new sis.neg.OrdenarSegurosPorIdCuentaDelParticipante());
            datosArchivo.add(datosAnteriores);
            datosArchivo.add(datosNuevos);
        }
        else if (opcion.equals("4-1") || opcion.equals("4-3"))
        {
            Collections.sort(datosArchivo, new sis.neg.OrdenarSegurosPorIdCuentaDelParticipante());
        }
        else if (opcion.equals("1-2") || opcion.equals("2-2"))
        {
            Collections.sort(datosAnteriores, new sis.neg.OrdenarBeneficiariosPorIdCuentaDelParticipante());
            Collections.sort(datosNuevos, new sis.neg.OrdenarBeneficiariosPorIdCuentaDelParticipante());
            datosArchivo.add(datosAnteriores);
            datosArchivo.add(datosNuevos);
        }
        else if (opcion.equals("1-1") || opcion.equals("1-3") || opcion.equals("2-1") || opcion.equals("2-3"))
        {
            Collections.sort(datosArchivo, new sis.neg.OrdenarBeneficiariosPorIdCuentaDelParticipante());
        }
        return datosArchivo;
    }

	public static Vector obtenElementosArchivoPrestamo(String path) {
		Vector datosArchivo = new Vector();

		try {
			File file = new File(path); // Abrimos archivo
			FileReader openFile = new FileReader(file);
			BufferedReader in = new BufferedReader(openFile);
			String linea = null;
			while ( (linea = in.readLine()) != null) {
				DatPrestamo datPrestamo = new DatPrestamo();
				StringTokenizer lineaPartida = new StringTokenizer(linea, ",");

				datPrestamo.setIdParticipante(lineaPartida.nextToken());
				datPrestamo.setFecha(lineaPartida.nextToken());
				datPrestamo.setMonto(Double.parseDouble(lineaPartida.nextToken()));
				datPrestamo.setNumeroPagos(lineaPartida.nextToken());
				datPrestamo.setFormaPago(lineaPartida.nextToken());
				datPrestamo.setTasa(lineaPartida.nextToken());

				datosArchivo.addElement(datPrestamo);
			}
			in.close(); // Cierra archivo
			openFile.close();
		} catch (Exception e) {
			e.printStackTrace();
		}
		return datosArchivo;
	}
        
	public static Vector obtenElementosArchivoPrestamo2(String path) {
		Vector datosArchivo = new Vector();

		try {
			File file = new File(path); // Abrimos archivo
			FileReader openFile = new FileReader(file);
			BufferedReader in = new BufferedReader(openFile);
			String linea = null;
			while ( (linea = in.readLine()) != null) {
				DatPrestamo datPrestamo = new DatPrestamo();
				StringTokenizer lineaPartida = new StringTokenizer(linea, ",");

				datPrestamo.setIdParticipante(lineaPartida.nextToken());
				datPrestamo.setFecha(lineaPartida.nextToken());
				datPrestamo.setMonto(Double.parseDouble(lineaPartida.nextToken()));
				datPrestamo.setNumeroPagos(lineaPartida.nextToken());
				datPrestamo.setFormaPago(lineaPartida.nextToken());
				datPrestamo.setTasa(lineaPartida.nextToken());
                                datPrestamo.setIdDescripcion(lineaPartida.nextToken());

				datosArchivo.addElement(datPrestamo);
			}
			in.close(); // Cierra archivo
			openFile.close();
		} catch (Exception e) {
			e.printStackTrace();
		}
		return datosArchivo;
	}
        
    public static Vector obtenElementosArchivoPrestamoEY(String path, int idGrupo, String plan) {
	Vector datosArchivo = new Vector();

	try{
	
            File file = new File(path);
            FileReader openFile = new FileReader(file);
            BufferedReader in = new BufferedReader(openFile);
            String linea = null;
            String claveParticipante = "";
            long fechaPrestamo = 0l;
            
            Hashtable infoParticipantes = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().traerTodosLosParticipantesDeUnGrupo(idGrupo, plan, sis.neg.NegConstantes.EstatusParticipantes.idsParticipantesActivos);
	
            sis.ejb.EjbPrestamosRemote ejbPrestamosRemote = new sis.ejb.AccesoEJB().inicializaEjbPrestamos();
            
            while( (linea = in.readLine()) != null){
		ObjInformacionPrestamo objInformacionPrestamo = new ObjInformacionPrestamo();

		
                ObjPrestamo objPrestamo = new ObjPrestamo();
                ObjPrestamoComplemento objPrestamoComplemento = new ObjPrestamoComplemento();
                
                StringTokenizer lineaPartida = new StringTokenizer(linea, ",");

                claveParticipante = lineaPartida.nextToken();
                
                ObjParticipante objParticipante = (ObjParticipante)infoParticipantes.get(claveParticipante);
                                
		objPrestamoComplemento.setId(Integer.parseInt(lineaPartida.nextToken()));
                
                ObjInformacionPrestamo objPrestamoOriginal = (ObjInformacionPrestamo)ejbPrestamosRemote.obtenerInfPrestamoParticipantePorId(idGrupo,objParticipante.getIdParticipante(),objPrestamoComplemento.getId());

                objPrestamoComplemento.setIdCuenta(objParticipante.getIdCuenta());
                objPrestamoComplemento.setFecha(objPrestamoOriginal.getFecha());
                objPrestamoComplemento.setPorLiquidacion(Double.parseDouble(lineaPartida.nextToken()));
                objPrestamoComplemento.setPorNomina(Double.parseDouble(lineaPartida.nextToken()));
                objPrestamoComplemento.setNumPagosNomina(Integer.parseInt(lineaPartida.nextToken()));
                
                objInformacionPrestamo.setObjPrestamoComplemento(objPrestamoComplemento);

		datosArchivo.addElement(objInformacionPrestamo);
            }
            in.close(); // Cierra archivo
            openFile.close();
	}catch (Exception e){
            e.printStackTrace();
	}
	return datosArchivo;
    }
    
    public static Vector obtenElementosArchivoPrestamoEYModificar(String path, int idGrupo, String plan) {
	Vector datosArchivo = new Vector();

	try{
	
            File file = new File(path);
            FileReader openFile = new FileReader(file);
            BufferedReader in = new BufferedReader(openFile);
            String linea = null;
            String claveParticipante = "";            	
            
            while( (linea = in.readLine()) != null){
		ObjInformacionPrestamo objInformacionPrestamo = new ObjInformacionPrestamo();

		ObjPrestamoComplemento objPrestamoComplemento = new ObjPrestamoComplemento();
                
                StringTokenizer lineaPartida = new StringTokenizer(linea, ",");

                claveParticipante = lineaPartida.nextToken();
                                                
		objPrestamoComplemento.setId(Integer.parseInt(lineaPartida.nextToken()));
                objPrestamoComplemento.setNumPagosNomina(Integer.parseInt(lineaPartida.nextToken()));
                
                objInformacionPrestamo.setObjPrestamoComplemento(objPrestamoComplemento);

		datosArchivo.addElement(objInformacionPrestamo);
            }
            in.close(); // Cierra archivo
            openFile.close();
	}catch (Exception e){
            e.printStackTrace();
	}
	return datosArchivo;
    }

        public static Vector obtenElementosArchivoRetiro(String path) {
                Vector datosArchivo = new Vector();

                try {
                        File file = new File(path); // Abrimos archivo
                        FileReader openFile = new FileReader(file);
                        BufferedReader in = new BufferedReader(openFile);
                        String linea = null;
                        while ( (linea = in.readLine()) != null) {
                                DatRetiro datRetiro = new DatRetiro();
                                StringTokenizer lineaPartida = new StringTokenizer(linea, ",");
                                datRetiro.setIdParticipante(lineaPartida.nextToken());
                                datRetiro.setFecha(lineaPartida.nextToken());
                                datRetiro.setMontoEmpresa(Double.parseDouble(lineaPartida.nextToken()));
                                datRetiro.setMontoParticipante(Double.parseDouble(lineaPartida.nextToken()));
                                datRetiro.setMontoParticipanteVoluntaria(Double.parseDouble(lineaPartida.nextToken()));
				datRetiro.setMontoPagoExcedido(Double.parseDouble(lineaPartida.nextToken()));
				datRetiro.setMontoExtraordinaria(Double.parseDouble(lineaPartida.nextToken()));
                                
                                datRetiro.setMontoIntEmpresa(Double.parseDouble(lineaPartida.nextToken()));
                                datRetiro.setMontoIntEmpleado(Double.parseDouble(lineaPartida.nextToken()));
                                datRetiro.setMontoIntEmpleadoVol(Double.parseDouble(lineaPartida.nextToken()));
                                datRetiro.setMontoIntPagoExcedido(Double.parseDouble(lineaPartida.nextToken()));
                                datRetiro.setMontoIntRecXPres(Double.parseDouble(lineaPartida.nextToken()));
                                datRetiro.setMontoIntRecXLiq(Double.parseDouble(lineaPartida.nextToken()));
                                datRetiro.setMontoPremioAlAhorro(Double.parseDouble(lineaPartida.nextToken()));
                                
                                datosArchivo.addElement(datRetiro);
                        }
                        in.close(); // Cierra archivo
                        openFile.close();
                } catch (Exception e) {
                        e.printStackTrace();
                }
                return datosArchivo;
        }

        public static Vector obtenElementosArchivoLiquidacion(String path) {
                Vector datosArchivo = new Vector();

                try {
                        File file = new File(path); // Abrimos archivo
                        FileReader openFile = new FileReader(file);
                        BufferedReader in = new BufferedReader(openFile);
                        String linea = null;
                        while ( (linea = in.readLine()) != null) {
                                DatLiquidacion datLiquidacion = new DatLiquidacion();
                                StringTokenizer lineaPartida = new StringTokenizer(linea, ",");
                                datLiquidacion.setTipo(lineaPartida.nextToken());
                                datLiquidacion.setIdParticipante(lineaPartida.nextToken());
                                datLiquidacion.setFecha(lineaPartida.nextToken());
                                datLiquidacion.setMonto(Double.parseDouble(lineaPartida.nextToken()));
								datLiquidacion.setTipoLiquidacion(Integer.parseInt(lineaPartida.nextToken()));
								datLiquidacion.setCobrarComision(lineaPartida.nextToken());
                                datosArchivo.addElement(datLiquidacion);
                        }
                        in.close(); // Cierra archivo
                        openFile.close();
                } catch (Exception e) {
                        e.printStackTrace();
                }
                return datosArchivo;
        }

        public static Vector obtenElementosArchivoLiquidacionPP(String path) {
                Vector datosArchivo = new Vector();

                try {
                        File file = new File(path); // Abrimos archivo
                        FileReader openFile = new FileReader(file);
                        BufferedReader in = new BufferedReader(openFile);
                        String linea = null;
                        while ( (linea = in.readLine()) != null) {
                                DatLiquidacion datLiquidacion = new DatLiquidacion();
                                StringTokenizer lineaPartida = new StringTokenizer(linea, ",");
                                datLiquidacion.setTipo("1");
                                datLiquidacion.setIdParticipante(lineaPartida.nextToken());
                                datLiquidacion.setFecha("00/00/0000");
                                datLiquidacion.setMonto(0);
								datLiquidacion.setTipoLiquidacion(Integer.parseInt(lineaPartida.nextToken()));
								datLiquidacion.setCobrarComision(lineaPartida.nextToken());
                                datosArchivo.addElement(datLiquidacion);
                        }
                        in.close(); // Cierra archivo
                        openFile.close();
                } catch (Exception e) {
                        e.printStackTrace();
                }
                return datosArchivo;
        }

	public static Vector obtenElementosArchivoPrepago(String path) {
		Vector datosArchivo = new Vector();

		try {
			File file = new File(path); // Abrimos archivo
			FileReader openFile = new FileReader(file);
			BufferedReader in = new BufferedReader(openFile);
			String linea = null;
			while ( (linea = in.readLine()) != null) {
				DatPrepago datPrepago = new DatPrepago();
				StringTokenizer lineaPartida = new StringTokenizer(linea, ",");

				datPrepago.setIdParticipante(lineaPartida.nextToken());
				datPrepago.setFecha(lineaPartida.nextToken());
				datPrepago.setMontoCapital(Double.parseDouble(lineaPartida.nextToken()));
				datPrepago.setMontoIntereses(Double.parseDouble(lineaPartida.nextToken()));

				datosArchivo.addElement(datPrepago);
			}
			in.close(); // Cierra archivo
			openFile.close();
		} catch (Exception e) {
			e.printStackTrace();
		}
		return datosArchivo;
	}

    public static Vector obtenElementosArchivoPrepagoRetroactivos(String path){
        Vector datosArchivo = new Vector();

        try{
            File file = new File(path);
            FileReader openFile = new FileReader(file);
            BufferedReader in = new BufferedReader(openFile);
            String linea = null;

            while((linea = in.readLine()) != null){
                DatPrepago datPrepago = new DatPrepago();
                StringTokenizer lineaPartida = new StringTokenizer(linea, ",");

                datPrepago.setIdParticipante(lineaPartida.nextToken());
                datPrepago.setFecha(lineaPartida.nextToken());
                datPrepago.setMontoCapital(Double.parseDouble(lineaPartida.nextToken()));
                datPrepago.setMontoIntereses(Double.parseDouble(lineaPartida.nextToken()));
                datPrepago.setFechaNueva(lineaPartida.nextToken());
                datosArchivo.addElement(datPrepago);
            }
            in.close(); // Cierra archivo
            openFile.close();
        }catch (Exception e){
            e.printStackTrace();
        }
        return datosArchivo;
    }

	public static Vector obtenElementosArchivoPrepagoConIDRef(String path) {
		Vector datosArchivo = new Vector();

		try {
			File file = new File(path); // Abrimos archivo
			FileReader openFile = new FileReader(file);
			BufferedReader in = new BufferedReader(openFile);
			String linea = null;
			while ( (linea = in.readLine()) != null) {
				DatPrepago datPrepago = new DatPrepago();
				StringTokenizer lineaPartida = new StringTokenizer(linea, ",");

				datPrepago.setIdParticipante(lineaPartida.nextToken());
				datPrepago.setFecha(lineaPartida.nextToken());
				datPrepago.setMontoCapital(Double.parseDouble(lineaPartida.nextToken()));
				datPrepago.setMontoIntereses(Double.parseDouble(lineaPartida.nextToken()));
                                datPrepago.setIdReferencia(Integer.parseInt(lineaPartida.nextToken()));

				datosArchivo.addElement(datPrepago);
			}
			in.close(); // Cierra archivo
			openFile.close();
		} catch (Exception e) {
			e.printStackTrace();
		}
		return datosArchivo;
	}

        public static Vector obtenElementosArchivoMovimientosInformativos(String path,int idGrupo, String plan) {
		Vector datosArchivo = new Vector();

		try {
			File file = new File(path);
			FileReader openFile = new FileReader(file);
			BufferedReader in = new BufferedReader(openFile);
			String linea = null;

                        Hashtable cuentas = new sis.ejb.AccesoEJB().inicializaEjbCuentas().traerIdCuentasActivas(idGrupo, plan);

			while ( (linea = in.readLine()) != null) {
				ObjSaldosMovimientosFA osmfa = new ObjSaldosMovimientosFA();
				StringTokenizer lineaPartida = new StringTokenizer(linea, ",");

				osmfa.idCuenta = Integer.parseInt((String)cuentas.get(lineaPartida.nextToken()));

                                osmfa.apoEmpresa = Double.parseDouble(lineaPartida.nextToken());
                                osmfa.apoEmpleado = Double.parseDouble(lineaPartida.nextToken());
                                osmfa.apoVoluntaria = Double.parseDouble(lineaPartida.nextToken());
                                osmfa.aportacionExtraordinaria = Double.parseDouble(lineaPartida.nextToken());

                                osmfa.intApoEmpresa = Double.parseDouble(lineaPartida.nextToken());
                                osmfa.intApoEmpleado = Double.parseDouble(lineaPartida.nextToken());
                                osmfa.intApoVoluntaria = Double.parseDouble(lineaPartida.nextToken());
                                osmfa.intAportacionExtraordinaria = Double.parseDouble(lineaPartida.nextToken());

                                osmfa.prestamo = Double.parseDouble(lineaPartida.nextToken());
                                osmfa.intPrestamo = Double.parseDouble(lineaPartida.nextToken());
                                osmfa.intRecibidosPorPrestamo = Double.parseDouble(lineaPartida.nextToken());
                                osmfa.comision = Double.parseDouble(lineaPartida.nextToken());

                                osmfa.prepagoCapital = Double.parseDouble(lineaPartida.nextToken());
                                osmfa.prepagoIntereses = Double.parseDouble(lineaPartida.nextToken());

                                osmfa.retiroEmpresa = Double.parseDouble(lineaPartida.nextToken());
                                osmfa.retiroParticipante = Double.parseDouble(lineaPartida.nextToken());
                                osmfa.retiroParticipanteVol = Double.parseDouble(lineaPartida.nextToken());
                                osmfa.retiroExtraordinarias = Double.parseDouble(lineaPartida.nextToken());

                                osmfa.pagoExcedido = Double.parseDouble(lineaPartida.nextToken());
                                osmfa.intPagoExcedido = Double.parseDouble(lineaPartida.nextToken());

                                osmfa.comisionDepositosExtr = Double.parseDouble(lineaPartida.nextToken());
                                osmfa.comisionAdministracion = Double.parseDouble(lineaPartida.nextToken());

				datosArchivo.addElement(osmfa);
			}
			in.close(); // Cierra archivo
			openFile.close();
		} catch (Exception e) {
			e.printStackTrace();
		}
		return datosArchivo;
	}

	public static Vector obtenElementosArchivoIntereses(String path) {
		Vector datosArchivo = new Vector();

		try {
			File file = new File(path); // Abrimos archivo
			FileReader openFile = new FileReader(file);
			BufferedReader in = new BufferedReader(openFile);
			String linea = null;
			while ( (linea = in.readLine()) != null) {
				DatIntereses datIntereses = new DatIntereses();
				StringTokenizer lineaPartida = new StringTokenizer(linea, ",");

				datIntereses.setIdParticipante(lineaPartida.nextToken());
				datIntereses.setMontoEmpresa(Double.parseDouble(lineaPartida.nextToken()));
				datIntereses.setMontoParticipante(Double.parseDouble(lineaPartida.nextToken()));
				datIntereses.setMontoParticipanteVoluntaria(Double.parseDouble(lineaPartida.nextToken()));
				datIntereses.setMontoPrestamos(Double.parseDouble(lineaPartida.nextToken()));
				datIntereses.setMontoIntRepartidosPrestamos(Double.parseDouble(lineaPartida.nextToken()));
				datIntereses.setMontoPrestamosSinRepartir(Double.parseDouble(lineaPartida.nextToken()));
                                datIntereses.setIdPrestamo(Integer.parseInt(lineaPartida.nextToken()));
				datosArchivo.addElement(datIntereses);
			}
			in.close(); // Cierra archivo
			openFile.close();
		} catch (Exception e) {
			e.printStackTrace();
		}
		return datosArchivo;
	}

    public static Vector obtenElementosArchivoInfoAdicional(String path,String plan, int idGrupo) {

        Vector datosArchivo = new Vector();

	try{
            File file = new File(path);
            FileReader openFile = new FileReader(file);
            BufferedReader in = new BufferedReader(openFile);
            String linea = null;
            
            Hashtable infoParticipantes = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().buscaObjParticipantesPorClave(idGrupo, plan);

            while((linea = in.readLine()) != null){
                DatInformacionParticipante datInformacionParticipante = new DatInformacionParticipante();
		StringTokenizer lineaPartida = new StringTokenizer(linea, ",");

		datInformacionParticipante.setIdParticipante(((ObjParticipante)infoParticipantes.get(lineaPartida.nextToken())).getIdParticipante());
		datInformacionParticipante.setContrato(lineaPartida.nextToken());
                datInformacionParticipante.setUnidades(lineaPartida.nextToken());
                datInformacionParticipante.setMontoContratado(lineaPartida.nextToken());
                datInformacionParticipante.setAnioDeMaduracion(lineaPartida.nextToken());
                datInformacionParticipante.setBeneficiario(lineaPartida.nextToken());
                datInformacionParticipante.setTipoDePlan(lineaPartida.nextToken());
                datInformacionParticipante.setFechaDeNacimiento(lineaPartida.nextToken());
		
		datosArchivo.addElement(datInformacionParticipante);
            }
	
            in.close();
            openFile.close();
	}catch (Exception e){
            e.printStackTrace();
	}
	return datosArchivo;
    }
    
    public static Vector obtenElementosArchivoInfoAdicionalEliminar(String path,String plan, int idGrupo) {

        Vector datosArchivo = new Vector();

	try{
            File file = new File(path);
            FileReader openFile = new FileReader(file);
            BufferedReader in = new BufferedReader(openFile);
            String linea = null;
            
            Hashtable infoParticipantes = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().buscaObjParticipantesPorClave(idGrupo, plan);

            while((linea = in.readLine()) != null){
                DatInformacionParticipante datInformacionParticipante = new DatInformacionParticipante();
		StringTokenizer lineaPartida = new StringTokenizer(linea, ",");

		datInformacionParticipante.setIdParticipante(((ObjParticipante)infoParticipantes.get(lineaPartida.nextToken())).getIdParticipante());
		datosArchivo.addElement(datInformacionParticipante);
            }
	
            in.close();
            openFile.close();
	}catch (Exception e){
            e.printStackTrace();
	}
	return datosArchivo;
    }    
        
	public static Vector obtenElementosArchivoPagoExcedido(String path) {
		Vector datosArchivo = new Vector();

		try {
			File file = new File(path); // Abrimos archivo
			FileReader openFile = new FileReader(file);
			BufferedReader in = new BufferedReader(openFile);
			String linea = null;
			while ( (linea = in.readLine()) != null) {
				DatPagoExcedido datPagoExcedido = new DatPagoExcedido();
				StringTokenizer lineaPartida = new StringTokenizer(linea, ",");

				datPagoExcedido.setIdParticipante(lineaPartida.nextToken());
				datPagoExcedido.setCapital(Double.parseDouble(lineaPartida.nextToken()));
				datPagoExcedido.setInteres(Double.parseDouble(lineaPartida.nextToken()));
				datosArchivo.addElement(datPagoExcedido);
			}
			in.close();
			openFile.close();
		} catch (Exception e) {
			e.printStackTrace();
		}
		return datosArchivo;
	}

	public static Vector obtenElementosArchivoComisiones(String path, String com) { //com: el tipo de comisión
		Vector datosArchivo = new Vector();

		try {
			File file = new File(path); // Abrimos archivo
			FileReader openFile = new FileReader(file);
			BufferedReader in = new BufferedReader(openFile);
			String linea = null;
			while ( (linea = in.readLine()) != null) {
				DatComisiones datComisiones = new DatComisiones();
				StringTokenizer lineaPartida = new StringTokenizer(linea, ",");

				datComisiones.setIdParticipante(lineaPartida.nextToken());
                                double comision = Double.parseDouble(lineaPartida.nextToken());
                                if(com.equals("") || com.equals("1")) {
                                    datComisiones.setMontoComisionAdministracion(comision);
                                } else if(com.equals("2")) {
                                    datComisiones.setMontoComision2(comision);
                                } else if(com.equals("3")) {
                                    datComisiones.setMontoComision3(comision);
                                } else if(com.equals("4")) {
                                    datComisiones.setMontoComision4(comision);
                                } else if(com.equals("5")) {
                                    datComisiones.setMontoComision5(comision);
                                }
				datosArchivo.addElement(datComisiones);
			}
			in.close(); // Cierra archivo
			openFile.close();
		} catch (Exception e) {
			e.printStackTrace();
		}
		return datosArchivo;
	}

    public static Hashtable obtenElementosArchivoDispersionLiq(String path) {
		Hashtable datosArchivo = new Hashtable();

		try {
			File file = new File(path); // Abrimos archivo
			FileReader openFile = new FileReader(file);
			BufferedReader in = new BufferedReader(openFile);
			String linea = null;
			while ( (linea = in.readLine()) != null) {
				DatDispersionLiq datDispersionLiq = new DatDispersionLiq();
				StringTokenizer lineaPartida = new StringTokenizer(linea, ",");

				datDispersionLiq.setClaveParticipante(lineaPartida.nextToken());
				datosArchivo.put(datDispersionLiq.getClaveParticipante(),datDispersionLiq);
			}
			in.close(); // Cierra archivo
			openFile.close();
		} catch (Exception e) {
			e.printStackTrace();
		}
		return datosArchivo;
	}

    public static Hashtable obtenElementosArchivoDispersionPres(String path) {
		Hashtable datosArchivo = new Hashtable();

		try {
			File file = new File(path); // Abrimos archivo
			FileReader openFile = new FileReader(file);
			BufferedReader in = new BufferedReader(openFile);
			String linea = null;
			while ( (linea = in.readLine()) != null) {
				DatDispersionPres datDispersioPres = new DatDispersionPres();
				StringTokenizer lineaPartida = new StringTokenizer(linea, ",");

				datDispersioPres.setClaveParticipante(lineaPartida.nextToken());
                                datDispersioPres.setMonto(Double.parseDouble(lineaPartida.nextToken()));
				datosArchivo.put(datDispersioPres.getClaveParticipante(),datDispersioPres);
			}
			in.close(); // Cierra archivo
			openFile.close();
		} catch (Exception e) {
			e.printStackTrace();
		}
		return datosArchivo;
	}

	public static Vector obtenElementosValCalculadoraUniversal (String path) {
		Vector datosArchivo = new Vector();

		try {
			File file = new File(path);
			FileReader openFile = new FileReader(file);
			BufferedReader in = new BufferedReader(openFile);
			String linea = null;
			while ( (linea = in.readLine()) != null) {
				DatValCalculadoraUniversal datValCalculadoraUniversal = new DatValCalculadoraUniversal();
				StringTokenizer lineaPartida = new StringTokenizer(linea, ",");

				datValCalculadoraUniversal.setClave(lineaPartida.nextToken());
				datValCalculadoraUniversal.setPeriodicidad(lineaPartida.nextToken());
                                datValCalculadoraUniversal.setTopeMaximoPrestar(Double.parseDouble(lineaPartida.nextToken()));
                                datValCalculadoraUniversal.setAguinaldo(Double.parseDouble(lineaPartida.nextToken()));
                                datValCalculadoraUniversal.setFondoDeAhorro(Double.parseDouble(lineaPartida.nextToken()));
				datosArchivo.addElement(datValCalculadoraUniversal);
			}
			in.close();
			openFile.close();
		} catch (Exception e) {
			e.printStackTrace();
		}
		return datosArchivo;
	}

    public static Vector obtenElementosArchivoMaxAPrestar(String path) {
        Vector datosArchivo = new Vector();

	try{
            File file = new File(path);
            FileReader openFile = new FileReader(file);
            BufferedReader in = new BufferedReader(openFile);
            String linea = null;

            while((linea = in.readLine()) != null){
				DatMaximoAPrestar datMaximoAPrestar = new DatMaximoAPrestar();
				StringTokenizer lineaPartida = new StringTokenizer(linea, ",");

				datMaximoAPrestar.setClave(lineaPartida.nextToken());
				datMaximoAPrestar.setMonto(Double.parseDouble(lineaPartida.nextToken()));
				datosArchivo.addElement(datMaximoAPrestar);
			}
			in.close(); // Cierra archivo
			openFile.close();
		} catch (Exception e) {
			e.printStackTrace();
		}
		return datosArchivo;
	}

    public String seleccionarArchivoCompletoConDialog(String titulo,
		JDialog dialog, String rutaInicial) {
		String archivo = null;
		try {
			JFileChooser chooser = new JFileChooser(rutaInicial);
			chooser.setBounds(50, 50, 50, 50);
			chooser.setBackground(new Color(130, 180, 255));
			int returnVal = chooser.showDialog(dialog, titulo);
			if (returnVal == JFileChooser.APPROVE_OPTION) {
				archivo = chooser.getSelectedFile().getName();
			}
		} catch (Exception e) {}
		if (archivo == null) {
			return null;
		} else {
			return archivo;
		}
	}

	public String[] seleccionarArchivoCompletoConDialog(String titulo,
		JDialog dialog, String rutaInicial, Filtro filtro) {
		String archivo[] = new String[2];
		try {
			JFileChooser chooser = new JFileChooser(rutaInicial);
			chooser.addChoosableFileFilter(new Filtro());
			chooser.setBounds(50, 50, 50, 50);
			chooser.setBackground(new Color(130, 180, 255));
			int returnVal = chooser.showDialog(dialog, titulo);
			if (returnVal == JFileChooser.APPROVE_OPTION) {
				archivo[0] = chooser.getSelectedFile().getName();
				archivo[1] = chooser.getSelectedFile().getAbsolutePath();
			}
		} catch (Exception e) {
			e.printStackTrace();
			return null;
		}
		return archivo;
	}

	/***************************************************************************************************/
	/* Metodo para abrir archivos regresando un vector con el contenido del archivo por lineas */
	/***************************************************************************************************/
	public Vector abrirArchivo(String archivo) {
		Vector cadenas = new Vector();
		try {
			File file = new File(archivo); // Abrimos archivo
			if (!file.exists()) {
				System.out.println("El archivo no existe");
				return null;
			} else {
				FileReader openFile = new FileReader(file);
				BufferedReader in = new BufferedReader(openFile);
				String aux = in.readLine(); // Leemos la primer linea
				while (aux != null) { // Mientras no haya terminado
					cadenas.addElement(aux); // Adiciona la cadena al vector
					aux = in.readLine();
				}
				in.close(); // Cierra archivo
				openFile.close();
				return cadenas;
			}
		} catch (Exception h) {
			h.printStackTrace();
			System.out.println(
				"HerramientasArchivo(): abrirArchivo() Error al abrir archivo");
			return null;
		}
	}

	/***********************************************************************************************/
	/* Obtiene los elementos particulares de un archivo separado por un caracter particular */
	/***********************************************************************************************/
	public Vector obtenElementosArchivo(String archivo, String caracter) {
		Vector vec = abrirArchivo(archivo);
		if (vec == null) {
			return null;
		} else {
			Vector vec1;
			Vector vec2 = new Vector();
			StringTokenizer lineaPartida;
			String linea;
			for (int i = 0; i < vec.size(); i++) {
				vec1 = new Vector(1, 1);
				linea = (String) (vec.elementAt(i));
				lineaPartida = new StringTokenizer(linea, caracter);
				for (int j = 0; lineaPartida.hasMoreTokens(); j++) {
					vec1.addElement(lineaPartida.nextToken());
				}
				vec2.addElement(vec1);
			}
			return vec2;
		}
	}

	/******************************************************/
	/* Metodo para guardar una cadena en un archivo */
	/******************************************************/
	public static void guardarArchivo(String archivo, String cadena) {
		try {
			File file = new File(archivo); // Abrimos archivo
			FileWriter openFile1 = new FileWriter(file);
			BufferedWriter out = new BufferedWriter(openFile1);
			out.write(cadena, 0, cadena.length()); // Escribimos el numero de bytes deseado (todo el archivo)
			out.close();
			openFile1.close(); // Cerramos archivo
		} catch (Exception h) {
			h.printStackTrace();
			System.out.println("Error creando Archivo");
		}
	}

	/***********************************************************************************************/
	/** Obtiene los elementos particulares de un archivo separado por un caracter particular 	   */
	/***********************************************************************************************/
	public String[] obtenCadenasElementosArchivo(String cadena, String caracter) {
		String[] cad = null;
		StringTokenizer lineaPartida;
		lineaPartida = new StringTokenizer(cadena, caracter);
		cad = new String[lineaPartida.countTokens()];
		for (int j = 0; lineaPartida.hasMoreTokens(); j++) {
			cad[j] = lineaPartida.nextToken();
		}
		return cad;
	}

	/*******************************************************/
	/* Metodo para adicionar una cadena a un archivo */
	/*******************************************************/
	public void adicionarAArchivo(String archivo, String cadena) {
		BufferedWriter bw = null;
		try {
			bw = new BufferedWriter(new FileWriter(archivo, true)); // Abre un archivo y le permite adicionar una cadena
			bw.write(cadena); // Escribe la cadena en el stream
			bw.flush();
		} catch (IOException ioe) {
			ioe.printStackTrace();
		} finally {
			if (bw != null) {
				try {
					bw.close(); // Cierra el stream
				} catch (IOException ioe2) {}
			}
		}
	}


        public boolean existe(String archivo) {
            File file = new File(archivo); // Abrimos archivo
            return file.exists();
        }

        public boolean borrar(String archivo) {
            File file = new File(archivo); // Abrimos archivo
            return file.delete();
        }

        /******************************************************************************************/
        /* Metodo para abrir archivos regresando una cadena con el contenido del archivo */
        /******************************************************************************************/
        public String abrirArchivo2(String archivo) {
            String cadena = "";
            try {
                File file = new File(archivo); // Abrimos archivo
                if (!file.exists()) {
                    return null;
                }
                FileReader openFile = new FileReader(file);
                BufferedReader in = new BufferedReader(openFile);
                String aux = in.readLine(); // Leemos la primer linea
                while (aux != null) { // Mientras no haya terminado
                    cadena += aux; // Adiciona la cadena al vector
                    cadena += "\n";
                    aux = in.readLine();
                }
                in.close(); // Cierra archivo
                openFile.close();
            } catch (Exception h) {
                h.printStackTrace();
                System.out.println("Error al abrir archivo empresas");
            } finally {
                return cadena;
            }
        }

	// Regresa el contenido de un File en un Byte Array.

	public static byte[] getBytesFromFile(File file) throws IOException {
		InputStream is = new FileInputStream(file);

		// Obtiene el tamanio del archivo
		long length = file.length();

		// No se puede crear un array usando un tipo long, sino con un tipo int.
		// Antes de convertir al tipo int type, asegurarse de que el tipo File no es mayor que Integer.MAX_VALUE.
				if (length > Integer.MAX_VALUE) {
					System.out.println("El archivo es demasiado grande.");
				}

				// Crea el array para almacenar los datos.
				byte[] bytes = new byte[(int)length];

				// Lee los bytes
				int offset = 0;
				int numRead = 0;

				while (offset < bytes.length && (numRead=is.read(bytes, offset, bytes.length-offset)) >= 0) {
					offset += numRead;
				}

				// Se asegura que todos los bytes sean leidos
				if (offset < bytes.length) {
					throw new IOException("No se pudo leer completo el archivo: "+file.getName());
				}

				// Cierra el stream y regresa los datos
				is.close();
				return bytes;
			}

	public void guardaZIP(String nombre, String[] filenames, String cadena) throws Exception {

	File dir = new File("D:\\proyectos\\PlurioneCVS\\mnetFinanzas\\archivosReportes\\");
	File workDir = new File("D:\\proyectos\\PlurioneCVS\\mnetFinanzas\\");
	dir.mkdirs();
	workDir.mkdirs();
	guardarArchivo(dir+"\\"+nombre+".html", cadena);
	// Create a buffer for reading the files
	byte[] buf = new byte[1024];

	try {
		// Create the ZIP file
		String outFilename = nombre + ".zip";
		File theOutputFile = new File(dir, outFilename);
		ZipOutputStream out = new ZipOutputStream(new FileOutputStream(theOutputFile));

		// Compress the files
		for (int i=0; i<filenames.length; i++) {
			File theInputFile = new File(workDir, filenames[i]);
			FileInputStream in = new FileInputStream(theInputFile);
			out.putNextEntry(new ZipEntry(filenames[i]));            // Add ZIP entry to output stream.
			int len;
			while ((len = in.read(buf)) > 0) {            // Transfer bytes from the file to the ZIP file
				out.write(buf, 0, len);
			}
			out.closeEntry();            // Complete the entry
			in.close();
		}
		File theInputFile = new File(dir, nombre + ".html");
		FileInputStream in = new FileInputStream(theInputFile);
		out.putNextEntry(new ZipEntry(nombre + ".html"));            // Add ZIP entry to output stream.
		int len;
		while ((len = in.read(buf)) > 0) {            // Transfer bytes from the file to the ZIP file
			out.write(buf, 0, len);
		}
		out.closeEntry();            // Complete the entry
		in.close();
		borrar(dir+"\\"+nombre+".html");
		out.close();        // Complete the ZIP file
	} catch (IOException e) {
		e.printStackTrace();
	}
	}
        
        
    public static boolean guardarArchivo(String FilePath, String FileContent, boolean CleanFileContent){

        FileWriter file;
        BufferedWriter writer;

        try{
            file = new FileWriter(FilePath, !CleanFileContent);
            writer = new BufferedWriter(file);
            writer.write(FileContent, 0, FileContent.length());

            writer.close();
            file.close();

            return true;
        }catch (IOException ex){
            ex.printStackTrace();
            return false;
        }
    }
    public static Vector obtenElementosArchivoSobretasa(String path) {
        Vector datosArchivo = new Vector();

	try{
            File file = new File(path);
            FileReader openFile = new FileReader(file);
            BufferedReader in = new BufferedReader(openFile);
            String linea = null;

            while((linea = in.readLine()) != null){
				DatInformacionTasa datInformacionTasa = new DatInformacionTasa();
				StringTokenizer lineaPartida = new StringTokenizer(linea, ",");

                                datInformacionTasa.setIdPrestamo(Integer.parseInt(lineaPartida.nextToken()));
                                datInformacionTasa.setTasa(Double.parseDouble(lineaPartida.nextToken()));
				datosArchivo.addElement(datInformacionTasa);
			}
			in.close(); // Cierra archivo
			openFile.close();
		} catch (Exception e) {
			e.printStackTrace();
		}
		return datosArchivo;
	}

    public static Vector obtenElementosArchivoPagos(String path) {
        Vector datosArchivo = new Vector();

	try{
            File file = new File(path);
            FileReader openFile = new FileReader(file);
            BufferedReader in = new BufferedReader(openFile);
            String linea = null;

            while((linea = in.readLine()) != null){
				DatInformacionPagos datInformacionPagos = new DatInformacionPagos();
				StringTokenizer lineaPartida = new StringTokenizer(linea, ",");

                                datInformacionPagos.setIdPrestamo(Integer.parseInt(lineaPartida.nextToken()));
                                datInformacionPagos.setPagos(Integer.parseInt(lineaPartida.nextToken()));
				datosArchivo.addElement(datInformacionPagos);
			}
			in.close(); // Cierra archivo
			openFile.close();
		} catch (Exception e) {
			e.printStackTrace();
		}
		return datosArchivo;
	}
    
}