package sis.mbd;

import java.sql.*;
import java.util.*;
import sis.obj.*;
import sis.mbd.*;
import javax.naming.NamingException;

public class MbdResumenDeControlEmpresas extends Mbd{
    public MbdResumenDeControlEmpresas() {
    }

    public Vector obtieneInformacionGruposConMovimientos(int plan) throws SQLException, NamingException, SQLException {
		getConexion();

		 stmt = conn.createStatement();

                Vector resultados = new Vector();
                Vector grupos = new Vector();
                try {
                    rst = stmt.executeQuery("SELECT DISTINCT(participantes.idGrupo), grupos.nombre, grupos.estatus" +
                                      " FROM grupos, participantes, movimientos, cuentas "+
                                      " WHERE movimientos.idCuenta = cuentas.idCuenta" +
									  " AND movimientos.estadoDeRegistro = 1" +
									  " AND cuentas.idParticipante = participantes.idParticipante" +
									  " AND cuentas.estadoDeRegistro = 1" +
									  " AND participantes.idGrupo = grupos.idGrupo" +
									  " AND participantes.estadoDeRegistro = 1" +
									  " AND grupos.estadoDeRegistro = 1" +
                                      " AND cuentas.plan = " + plan);

                        while (rst.next()) {
                                ObjGrupo objGrupo = new ObjGrupo();
                                objGrupo.setIdGrupo(rst.getInt(1));
                                objGrupo.setNombre(rst.getString(2));
                                objGrupo.setEstatus(rst.getInt(3));
                                grupos.addElement(objGrupo);
                        }
                        String[] analista = new String[grupos.size()];
                        String[] promotor = new String[grupos.size()];
                        String[] sucursal = new String[grupos.size()];
                        String[] nombreDeEmpresa = new String[grupos.size()];
                        String[] observaciones = new String[grupos.size()];
                        String[] contactoDeEmpresa = new String[grupos.size()];
                        String[] correoElectronico = new String[grupos.size()];
                        String[] telefono = new String[grupos.size()];
                        String[] cartaCompromiso = new String[grupos.size()];
                        String[] cartaRecursos = new String[grupos.size()];
                        String[] cartaISR = new String[grupos.size()];
                        String[] estatutos = new String[grupos.size()];
                        String[] layout = new String[grupos.size()];
                        String[] logo = new String[grupos.size()];
                        String[] liquidado = new String[grupos.size()];
                        String[] renovado = new String[grupos.size()];
                        long[] fechaInicioFondo = new long[grupos.size()];
                        long[] fechaFinFondo = new long[grupos.size()];
                        int[] contratoMonex = new int[grupos.size()];

                        for (int i = 0; i < grupos.size(); i++) {
                                ObjGrupo objGrupo = (ObjGrupo) grupos.elementAt(i);
                                Hashtable obtenerParametrosDeGrupo = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());

                                promotor[i] = (String)obtenerParametrosDeGrupo.get("12");
                                sucursal[i] = (String)obtenerParametrosDeGrupo.get("13");
                                nombreDeEmpresa[i] = objGrupo.getNombre();
                                observaciones[i] = (String)obtenerParametrosDeGrupo.get("14");
                                rst = stmt.executeQuery("SELECT usuarios.nombre, usuarios.direccionCorreo, usuarios.telefono" +
                                                   " FROM permisosGrupos, usuarios" +
												   " WHERE permisosGrupos.idUsuario = usuarios.idUsuario" + 
												   " AND permisosGrupos.estadoDeRegistro = 1" +
												   " AND usuarios.tipo=3" +
												   " AND usuarios.estadoDeRegistro = 1" +
												   " AND permisosGrupos.idGrupo ="+objGrupo.getIdGrupo() +
                                                   " AND permisosGrupos.plan =" + plan);
                                while (rst.next()){
                                    contactoDeEmpresa[i] = rst.getString(1);
                                    correoElectronico[i] = rst.getString(2);
                                    telefono[i] = rst.getString(3);
                                }
                                analista[i] = contactoDeEmpresa[i];
                                cartaCompromiso[i] = (String)obtenerParametrosDeGrupo.get("15");
                                cartaRecursos[i] = (String)obtenerParametrosDeGrupo.get("16");
                                cartaISR[i] = (String)obtenerParametrosDeGrupo.get("17");
                                estatutos[i] = (String)obtenerParametrosDeGrupo.get("18");
                                layout[i] = (String)obtenerParametrosDeGrupo.get("19");
                                logo[i] = (String)obtenerParametrosDeGrupo.get("20");
                                liquidado[i] = (String)obtenerParametrosDeGrupo.get("21");
                                renovado[i] = (String)obtenerParametrosDeGrupo.get("22");
                                fechaInicioFondo[i] = Long.parseLong( (String) obtenerParametrosDeGrupo.get("3"));
                                fechaFinFondo[i] = Long.parseLong( (String) obtenerParametrosDeGrupo.get("4"));
                                contratoMonex[i] = Integer.parseInt((String) obtenerParametrosDeGrupo.get("23"));
                            }

                        for (int i = 0; i < grupos.size(); i++) {
                                ObjResumenControlEmpresas objResumenControlEmpresas = new ObjResumenControlEmpresas();

                                objResumenControlEmpresas.setAnalista(analista[i]);
                                objResumenControlEmpresas.setPromotor(promotor[i]);
                                objResumenControlEmpresas.setSucursal(sucursal[i]);
                                objResumenControlEmpresas.setContratoMonex(contratoMonex[i]);
                                objResumenControlEmpresas.setNombreEmpresa(nombreDeEmpresa[i]);
                                objResumenControlEmpresas.setObservaciones(observaciones[i]);
                                objResumenControlEmpresas.setContactoDeEmpresa(contactoDeEmpresa[i]);
                                objResumenControlEmpresas.setCorreoElectronico(correoElectronico[i]);
                                objResumenControlEmpresas.setTelefono(telefono[i]);
                                objResumenControlEmpresas.setCartaCompromiso(cartaCompromiso[i]);
                                objResumenControlEmpresas.setCartaRecursos(cartaRecursos[i]);
                                objResumenControlEmpresas.setCartaISR(cartaISR[i]);
                                objResumenControlEmpresas.setEstatutos(estatutos[i]);
                                objResumenControlEmpresas.setLayout(layout[i]);
                                objResumenControlEmpresas.setLogo(logo[i]);
                                objResumenControlEmpresas.setLiquidado(liquidado[i]);
                                objResumenControlEmpresas.setRenovado(renovado[i]);
                                objResumenControlEmpresas.setFechaInicioFondo(fechaInicioFondo[i]);
                                objResumenControlEmpresas.setFechaFinFondo(fechaFinFondo[i]);
                                resultados.addElement(objResumenControlEmpresas);
                        }

                } catch (SQLException e) {
                        System.out.println("Error en sql: " );
                        throw e;
                } catch (Exception e2) {
                        e2.printStackTrace();
                }

                finally {
                        returnConexion(conn,ps,rst,stmt);
                }
                return resultados;

            }
            public Vector obtieneInformacionGruposSinMovimientos(int plan) throws SQLException, NamingException, SQLException {
				getConexion();

				 stmt = conn.createStatement();

                Vector resultados = new Vector();
                Vector grupos = new Vector();
                Vector gruposConMovimientos = new Vector();
                try {
                    rst = stmt.executeQuery("SELECT idGrupo, nombre, estatus FROM grupos WHERE estadoDeRegistro = 1 ORDER BY idGrupo");
                    while (rst.next()) {
                            ObjGrupo objGrupo = new ObjGrupo();
                            objGrupo.setIdGrupo(rst.getInt(1));
                            objGrupo.setNombre(rst.getString(2));
                            objGrupo.setEstatus(rst.getInt(3));
                            grupos.addElement(objGrupo);
                    }
                    rst = stmt.executeQuery("SELECT DISTINCT(participantes.idGrupo), grupos.nombre, grupos.estatus" +
                                      " FROM grupos, participantes, movimientos, cuentas " +
                                      "WHERE movimientos.idCuenta = cuentas.idCuenta" +
									  " AND movimientos.estadoDeRegistro = 1" +
									  " AND cuentas.idParticipante = participantes.idParticipante" +
									  " AND cuentas.estadoDeRegistro = 1" +
                                      " AND participantes.idGrupo = grupos.idGrupo" +
									  " AND participantes.estadoDeRegistro = 1" +
									  " AND grupos.estadoDeRegistro = 1" +
                                      " AND cuentas.plan = " + plan);

                    while (rst.next()) {
                            ObjGrupo objGrupo = new ObjGrupo();
                            objGrupo.setIdGrupo(rst.getInt(1));
                            objGrupo.setNombre(rst.getString(2));
                            objGrupo.setEstatus(rst.getInt(3));
                            gruposConMovimientos.addElement(objGrupo);
                    }
                    for(int j = 0; j < gruposConMovimientos.size(); j++){
                        ObjGrupo objGrupo = (ObjGrupo)gruposConMovimientos.elementAt(j);
                        grupos.removeElementAt((objGrupo.getIdGrupo() - 1));
                    }
                    String[] analista = new String[grupos.size()];
                    String[] promotor = new String[grupos.size()];
                    String[] sucursal = new String[grupos.size()];
                    String[] nombreDeEmpresa = new String[grupos.size()];
                    String[] observaciones = new String[grupos.size()];
                    String[] contactoDeEmpresa = new String[grupos.size()];
                    String[] correoElectronico = new String[grupos.size()];
                    String[] telefono = new String[grupos.size()];
                    String[] cartaCompromiso = new String[grupos.size()];
                    String[] cartaRecursos = new String[grupos.size()];
                    String[] cartaISR = new String[grupos.size()];
                    String[] estatutos = new String[grupos.size()];
                    String[] layout = new String[grupos.size()];
                    String[] logo = new String[grupos.size()];
                    String[] liquidado = new String[grupos.size()];
                    String[] renovado = new String[grupos.size()];
                    long[] fechaInicioFondo = new long[grupos.size()];
                    long[] fechaFinFondo = new long[grupos.size()];
                    int[] contratoMonex = new int[grupos.size()];

                    for (int i = 0; i < grupos.size(); i++) {
                            ObjGrupo objGrupo = (ObjGrupo) grupos.elementAt(i);
                            Hashtable obtenerParametrosDeGrupo = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());

                            promotor[i] = (String)obtenerParametrosDeGrupo.get("12");
                            sucursal[i] = (String)obtenerParametrosDeGrupo.get("13");
                            nombreDeEmpresa[i] = objGrupo.getNombre();
                            observaciones[i] = (String)obtenerParametrosDeGrupo.get("14");
                            rst = stmt.executeQuery("SELECT usuarios.nombre, usuarios.direccionCorreo, usuarios.telefono" +
                                               " FROM permisosGrupos, usuarios" +
											   " WHERE permisosGrupos.idUsuario = usuarios.idUsuario" +
                                               " AND usuarios.tipo=3 " +
											   " AND usuarios.estadoDeRegistro = 1" +
											   " AND permisosGrupos.idGrupo ="+objGrupo.getIdGrupo() +
											   " AND permisosGrupos.estadoDeRegistro = 1" +
                                               " AND permisosGrupos.plan =" + plan);
                            while (rst.next()){
                                contactoDeEmpresa[i] = rst.getString(1);
                                correoElectronico[i] = rst.getString(2);
                                telefono[i] = rst.getString(3);
                            }
                            analista[i] = contactoDeEmpresa[i];
                            cartaCompromiso[i] = (String)obtenerParametrosDeGrupo.get("15");
                            cartaRecursos[i] = (String)obtenerParametrosDeGrupo.get("16");
                            cartaISR[i] = (String)obtenerParametrosDeGrupo.get("17");
                            estatutos[i] = (String)obtenerParametrosDeGrupo.get("18");
                            layout[i] = (String)obtenerParametrosDeGrupo.get("19");
                            logo[i] = (String)obtenerParametrosDeGrupo.get("20");
                            liquidado[i] = (String)obtenerParametrosDeGrupo.get("21");
                            renovado[i] = (String)obtenerParametrosDeGrupo.get("22");
                            fechaInicioFondo[i] = Long.parseLong( (String) obtenerParametrosDeGrupo.get("3"));
                            fechaFinFondo[i] = Long.parseLong( (String) obtenerParametrosDeGrupo.get("4"));
                            contratoMonex[i] = Integer.parseInt((String) obtenerParametrosDeGrupo.get("23"));
                    }

                    for (int i = 0; i < grupos.size(); i++) {
                            ObjResumenControlEmpresas objResumenControlEmpresas = new ObjResumenControlEmpresas();

                            objResumenControlEmpresas.setAnalista(analista[i]);
                            objResumenControlEmpresas.setPromotor(promotor[i]);
                            objResumenControlEmpresas.setSucursal(sucursal[i]);
                            objResumenControlEmpresas.setContratoMonex(contratoMonex[i]);
                            objResumenControlEmpresas.setNombreEmpresa(nombreDeEmpresa[i]);
                            objResumenControlEmpresas.setObservaciones(observaciones[i]);
                            objResumenControlEmpresas.setContactoDeEmpresa(contactoDeEmpresa[i]);
                            objResumenControlEmpresas.setCorreoElectronico(correoElectronico[i]);
                            objResumenControlEmpresas.setTelefono(telefono[i]);
                            objResumenControlEmpresas.setCartaCompromiso(cartaCompromiso[i]);
                            objResumenControlEmpresas.setCartaRecursos(cartaRecursos[i]);
                            objResumenControlEmpresas.setCartaISR(cartaISR[i]);
                            objResumenControlEmpresas.setEstatutos(estatutos[i]);
                            objResumenControlEmpresas.setLayout(layout[i]);
                            objResumenControlEmpresas.setLogo(logo[i]);
                            objResumenControlEmpresas.setLiquidado(liquidado[i]);
                            objResumenControlEmpresas.setRenovado(renovado[i]);
                            objResumenControlEmpresas.setFechaInicioFondo(fechaInicioFondo[i]);
                            objResumenControlEmpresas.setFechaFinFondo(fechaFinFondo[i]);
                            resultados.addElement(objResumenControlEmpresas);
                  }

                  } catch (SQLException e) {
                      System.out.println("Error en sql: " );
                      throw e;
                  } catch (Exception e2) {
                      e2.printStackTrace();
                  }

                  finally {
                      returnConexion(conn,ps,rst,stmt);
                  }
                  return resultados;
              }

}
