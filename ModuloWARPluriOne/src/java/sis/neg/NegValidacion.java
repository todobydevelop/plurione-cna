package sis.neg;

import java.util.regex.*;
import sis.dat.DatAportacionInfonavit;
import sis.neg.NegVerificadorAportacion.*;
import sis.obj.ObjParticipante;

public class NegValidacion {

	public NegValidacion() {
	}

	public static String validaCamposDatosBeneficiarios(String nombre,
		String descripcion, double porcentaje) {
		String cadenaNoValida = "";

		cadenaNoValida = cadenaNoValida.concat(pruebaCadenaNoVacia(nombre));
		cadenaNoValida = cadenaNoValida.concat(pruebaCadenaNoVacia(descripcion));

		return cadenaNoValida;
	}

	public static String validaCadenaNoVacia(String cadena) {
		return pruebaCadenaNoVacia(cadena);
	}

	public static String validoTotalPorcentajeVeneficiarios(double total) {
		String cadenaNoValida = "";

		cadenaNoValida = cadenaNoValida.concat(validaPorcentaje(total));

		return cadenaNoValida;

	}

	public String validaCamposSuperUsuario(String nombre, String login,
										   String password, String correo,
										   String telefono, String idUsuario) {
		String cadenaNoValida = "";
		cadenaNoValida = cadenaNoValida.concat(validaNombre(nombre));
		cadenaNoValida = cadenaNoValida.concat(validaLogin(login, idUsuario));
		cadenaNoValida = cadenaNoValida.concat(validaPassword(password));
		cadenaNoValida = cadenaNoValida.concat(validaCorreoElectronico(correo));
		cadenaNoValida = cadenaNoValida.concat(validaTelefono(telefono));
		return cadenaNoValida;
	}

	public String validaCamposUsuario(String nombre, String login, String password, String correo, String telefono, String idUsuario) {
		String cadenaNoValida = "";
		cadenaNoValida = cadenaNoValida.concat(validaNombre(nombre));
		cadenaNoValida = cadenaNoValida.concat(validaLogin(login, idUsuario));
		cadenaNoValida = cadenaNoValida.concat(validaPassword(password));
		cadenaNoValida = cadenaNoValida.concat(validaCorreoElectronico(correo));
		cadenaNoValida = cadenaNoValida.concat(validaTelefono(telefono));
		return cadenaNoValida;
	}

	public String validaCamposEjecutivoDeCuenta(String nombre, String login,
												String password, String correo,
												String telefono,
												String idUsuario) {
		String cadenaNoValida = "";
		cadenaNoValida = cadenaNoValida.concat(validaNombre(nombre));
		cadenaNoValida = cadenaNoValida.concat(validaLogin(login, idUsuario));
		cadenaNoValida = cadenaNoValida.concat(validaPassword(password));
		cadenaNoValida = cadenaNoValida.concat(validaCorreoElectronico(correo));
		cadenaNoValida = cadenaNoValida.concat(validaTelefono(telefono));
		return cadenaNoValida;
	}

	public String validaCamposDatosParticipante(String login, String password,
												String idParticipante) {
		String cadenaNoValida = "";
		cadenaNoValida = cadenaNoValida.concat(validaLoginParticipante(login,
			idParticipante));
		cadenaNoValida = cadenaNoValida.concat(validaPassword(password));
		return cadenaNoValida;
	}


	public static String validaCamposDatosParticipante(String nombre,
		String clave,
		String rfc,
		String fechaIngreso,
		String login,
		String password,
		String idParticipante) {
		String cadenaNoValida = "";
		cadenaNoValida += validaNombre(nombre);
		cadenaNoValida += validaClave(clave);
		cadenaNoValida += validaRfc(rfc);
		cadenaNoValida +=
			verificaSiPuedeCambiarLoginParticipante(login, idParticipante);
		cadenaNoValida += validaPassword(password);
		return cadenaNoValida;
	}

        public static String validaCamposDatosParticipanteInfonavit(ObjParticipante objParticipante, DatAportacionInfonavit datAportacionInfonavit) {
            String cadenaNoValida = "";
            try{
                if (pruebaSoloNumeros(datAportacionInfonavit.getNumeroSeguridadSocial())){
                    cadenaNoValida += "[Número Seguridad Social] Datos Incorrectos, Valor Numérico\n";
                }
                if (!validaNombre(objParticipante.getNombre()).equals("")) {
                    cadenaNoValida += "[Nombre] " + validaNombre(objParticipante.getNombre());
                }
                if (!validaNombre(objParticipante.getApellidoPaterno()).equals("")) {
                    cadenaNoValida += "[Apellido Paterno] " + validaApellido(objParticipante.getApellidoPaterno());
                }
                if (!validaNombre(objParticipante.getApellidoMaterno()).equals("")) {
                    cadenaNoValida += "[Apellido Materno] " + validaApellido(objParticipante.getApellidoMaterno());
                }
                if (!(NegVerificadorAportacion.verificaEdadActual(datAportacionInfonavit.getEdad())).equals("")) {
                    cadenaNoValida += "[Edad] " + NegVerificadorAportacion.verificaEdadActual(datAportacionInfonavit.getEdad());
                }
                if (!validaRfc(objParticipante.getRfc()).equals("")) {
                    cadenaNoValida += "[RFC] " + validaRfc(objParticipante.getRfc());
                }
                if (pruebaDeCadenaConAcentos(datAportacionInfonavit.getIdentificacion())){
                    cadenaNoValida += "[Identificación] Valor con caracteres invalidos\n";
                }
                if (pruebaDeCadenaConAcentos(datAportacionInfonavit.getNumeroIdentificacion())){
                    cadenaNoValida += "[Número de Identificación] Valor con caracteres invalidos\n";
                }
                if (!HerramientasVarias.validaFecha2(datAportacionInfonavit.getFechaValidezIdentificacion().trim())){
                    cadenaNoValida += "[Fecha Validez Identificación] La fecha es inválida\n";
                }
                if (pruebaDeCadenaConAcentos(datAportacionInfonavit.getDireccion())){
                    cadenaNoValida += "[Dirección] Valor con caracteres invalidos\n";
                }
                if (pruebaDeCadenaConAcentos(datAportacionInfonavit.getNumeroExterior())){
                    cadenaNoValida += "[Numero Exterior] Valor con caracteres invalidos\n";
                }
                if (pruebaDeCadenaConAcentos(datAportacionInfonavit.getNumeroInterior())){
                    cadenaNoValida += "[Numero Interior] Valor con caracteres invalidos\n";
                }
                if (pruebaDeCadenaConAcentos(datAportacionInfonavit.getColoniaOFraccionamiento())){
                    cadenaNoValida += "[Colonia o Fraccionamiento] Valor con caracteres invalidos\n";
                }
                if (pruebaDeCadenaConAcentos(datAportacionInfonavit.getMunicipioODelegacion())){
                    cadenaNoValida += "[Municipio o Delegación] Valor con caracteres invalidos\n";
                }
                if (pruebaSoloNumeros(datAportacionInfonavit.getClaveEstado())){
                    cadenaNoValida += "[Clave Estado] Datos Incorrectos, Valor Numérico\n";
                }
                if (pruebaSoloNumeros(datAportacionInfonavit.getCodigoPostal())){
                    cadenaNoValida += "[Código Postal] Datos Incorrectos, Valor Numérico\n";
                }
                if (pruebaDeCadenaConAcentos(datAportacionInfonavit.getPrefijoTelefono1())){
                    cadenaNoValida += "[Clave Lada] Valor con caracteres invalidos\n";
                }
                if (pruebaDeCadenaConAcentos(datAportacionInfonavit.getNumeroTelefonico1())){
                    cadenaNoValida += "[Numero Telefonico] Valor con caracteres invalidos\n";
                }
                if (pruebaDeCadenaConAcentos(datAportacionInfonavit.getNumeroCelular())){
                    cadenaNoValida += "[Numero Celular] Valor con caracteres invalidos\n";
                }
                if (!(validaCorreoElectronico(datAportacionInfonavit.getEmail())).equals("")) {
                    cadenaNoValida += "[Email] " + validaCorreoElectronico(datAportacionInfonavit.getEmail());
                }
                if (!HerramientasVarias.validaFecha2(datAportacionInfonavit.getFechaOtorgamientoCreditoInfonavit().trim())){
                    cadenaNoValida += "[Fecha de otorgamiento crédito Infonavit] La fecha es inválida\n";
                }
                if (!HerramientasVarias.validaFecha2(datAportacionInfonavit.getFechaOtorgamientoCreditoMonex().trim())){
                    cadenaNoValida += "[Fecha de otorgamiento crédito Monex] La fecha es inválida\n";
                }
                if (pruebaDeCadenaAlfaNumerica(datAportacionInfonavit.getNumeroCreditoInfonavit())){
                    cadenaNoValida += "[Número crédito Infonavit] El valor no es Alfanumérico\n";
                }
                if (pruebaSoloNumeros(datAportacionInfonavit.getPlazoCreditoMeses())){
                    cadenaNoValida += "[Plazo de Crédito Meses] Datos Incorrectos, Valor Numérico\n";
                }
                if (!HerramientasVarias.esNumero(datAportacionInfonavit.getMontoTotalCredito())){
                    cadenaNoValida += "[Monto total de Crédito] Formato Incorrecto\n";
                }
                if (!HerramientasVarias.esNumero(datAportacionInfonavit.getMontoDisponibleEfectivo())){
                    cadenaNoValida += "[Monto disponible efectivo] Formato Incorrecto\n";
                }
                if (!HerramientasVarias.esNumero(datAportacionInfonavit.getPagoMensual())){
                    cadenaNoValida += "[Pago mensual] Formato Incorrecto\n";
                }
                if (pruebaSoloNumeros(datAportacionInfonavit.getNumeroTarjetaSiVale())){
                    cadenaNoValida += "[Número tarjeta Sí Vale] Datos Incorrectos, Valor Numérico\n";
                }
                if (!(validaPorcentaje(Double.parseDouble(datAportacionInfonavit.getTasaDeInteres()))).equals("")) {
                    cadenaNoValida += "[Tasa de Interes] " + validaPorcentaje(Double.parseDouble(datAportacionInfonavit.getTasaDeInteres()));
                }
                if (!(validaPorcentaje(Double.parseDouble(datAportacionInfonavit.getCat()))).equals("")) {
                    cadenaNoValida += "[CAT] " + validaPorcentaje(Double.parseDouble(datAportacionInfonavit.getCat()));
                }
                if (!HerramientasVarias.esNumero(datAportacionInfonavit.getSaldoSubcuentaVivienda97())){
                    cadenaNoValida += "[Saldo Subcuenta Vivienda 97] Formato Incorrecto\n";
                }
                if (pruebaSoloNumeros(datAportacionInfonavit.getFolioBuro())){
                    cadenaNoValida += "[Folio Buro] Datos Incorrectos, Valor Numérico\n";
                }
                if (pruebaSoloNumeros(datAportacionInfonavit.getCodigoOcupacion())){
                    cadenaNoValida += "[Codigo ocupación] Datos Incorrectos, Valor Numérico\n";
                }
                if (!HerramientasVarias.validaFecha2(datAportacionInfonavit.getFechaDePago().trim())){
                    cadenaNoValida += "[Fecha de pago] La fecha es inválida\n";
                }
                if (!HerramientasVarias.validaFecha2(datAportacionInfonavit.getFechaDeCorte().trim())){
                    cadenaNoValida += "[Fecha de corto] La fecha es inválida\n";
                }
            }catch(Exception e){
                e.printStackTrace();
            }
            return cadenaNoValida;
    }

    public String validaCamposClasificacion(String codigo, String descripcion) {
        String cadenaNoValida = "";
        cadenaNoValida = cadenaNoValida.concat(validaCodigo(codigo));
        cadenaNoValida = cadenaNoValida.concat(validaDescripcion(descripcion));
        return cadenaNoValida;
    }

    public static String validarNombre(String nombre) {
		return validaNombre(nombre);
	}

	private static String validaNombre(String nombre) {
		String valido = "";
		//System.out.println("nombre "+nombre);
		if (nombre == null || nombre.length() < 1) {
			valido = "EL nombre es requerido <BR> \n";
		} else if (pruebaDeCadenaConAcentos(nombre)) {
			valido = "El nombre tiene caracteres invalidos <BR>\n";
		}
		return valido;
	}

        private static String validaApellido(String apellido) {
		String valido = "";
		//System.out.println("nombre "+nombre);
		if (apellido == null || apellido.length() < 1) {
			valido = "El apellido es requerido\n";
		} else if (pruebaDeCadenaConAcentos(apellido)) {
			valido = "El apellido tiene caracteres invalidos\n";
		}
		return valido;
	}

	private static String validaClave(String clave) {
		String valido = "";
		if (clave == null || clave.length() < 1) {
			valido = "La clave es requerido <BR>";
		} else if (pruebaDeCadenaConAcentos(clave)) {
			valido = "La clave tiene caracteres invalidos <BR>";
		}
		return valido;
	}

    public static String validarRFC(String rfc) {
		return validaRfc(rfc);
	}

	private static String validaRfc(String rfc) {
		String valido = "";
		if (rfc == null || rfc.length() < 1) {
			valido = "El rfc es requerido\n";
		} else if (pruebaDeCadenaConAcentos(rfc)) {
			valido = "El rfc tiene caracteres invalidos\n";
		}
		return valido;
	}

	private static String validaLogin(String login, String idUsuario) {
		String valido = "";
		String traeLogin = "";
		boolean loginRepetido = false;
		try {
			loginRepetido = new sis.ejb.AccesoEJB().inicializaEjbUsuarios().
							buscaUsuario(login);
			if (idUsuario != null) {
				traeLogin = new sis.ejb.AccesoEJB().inicializaEjbUsuarios().
							traeLogin(Integer.parseInt(idUsuario));
			}
		} catch (Exception ex) {
			ex.printStackTrace();
		}
		if (login == null || login.length() < 1) {
			valido = "El login es requerido <BR>";
		} else if (login.length() < 6) {
			valido = "El login debe ser mayor a 6 caracteres <BR>";
		} else if (loginRepetido && !login.equals(traeLogin)) {
			valido = "El login que ingreso ya existe. Pruebe otro <BR>";
		} else if (pruebaDeCadenaAlfaNumerica(login)) {
			valido = "El login tiene caracteres invalidos <BR>";
		}
		return valido;
	}

	private static String verificaSiPuedeCambiarLoginParticipante(String login,
		String idParticipante) {
		String valido = "";
		boolean existeOtro = false;
		try {
			existeOtro = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().
						 existeOtroLoginIgual(login,
											  Integer.parseInt(idParticipante));
		} catch (Exception ex) {
			ex.printStackTrace();
		}
		if (login == null || login.length() < 1) {
			valido = "El login es requerido <BR>";
		}
		if (login.length() < 1) {
			valido = "El login debe ser mayor a 1 caracter.<BR>";
		}
		if (existeOtro) {
			valido = "El login que ingreso ya existe. Pruebe otro <BR>";
		}
		if (pruebaDeCadenaAlfaNumerica(login)) {
			valido = "El login tiene caracteres invalidos <BR>";
		}
		return valido;
	}

	private static String validaLoginParticipante(String login,
												  String idParticipante) {
		String valido = "";
		String traeLogin = "";
		String traeLoginParticipante = "";
		boolean loginRepetido = false;
		boolean loginRepetidoParticipante = false;
		try {
			loginRepetido = new sis.ejb.AccesoEJB().inicializaEjbUsuarios().
							buscaUsuario(login);
			loginRepetidoParticipante = new sis.ejb.AccesoEJB().
										inicializaEjbParticipantes().
										buscaParticipante(login);
			if (idParticipante != null) {
				traeLogin = new sis.ejb.AccesoEJB().inicializaEjbUsuarios().
							traeLogin(Integer.parseInt(idParticipante));
				traeLoginParticipante = new sis.ejb.AccesoEJB().
										inicializaEjbParticipantes().traeLogin(
					Integer.parseInt(idParticipante));
			}
		} catch (Exception ex) {
			ex.printStackTrace();
		}
		if (login == null || login.length() < 1) {
			valido = "El login es requerido <BR>";
		} else if (login.length() < 1) {
			valido = "El login debe ser mayor a 1 caracter <BR>";
		} else if ((loginRepetido && !login.equals(traeLogin)) ||
				   (loginRepetidoParticipante &&
					!login.equals(traeLoginParticipante))) {
			valido = "El login que ingreso ya existe. Pruebe otro <BR>";
		} else if (pruebaDeCadenaAlfaNumerica(login)) {
			valido = "El login tiene caracteres invalidos <BR>";
		}
		return valido;
	}

	private static String validaPassword(String password) {
		String valido = "";
		if (password == null || password.length() < 1) {
			valido = "El password es requerido <BR>";
		} else if (password.length() < 4) {
			valido = "El password debe ser mayor a 3 caracteres <BR>";
		} else if (password.length() > NegConstantes.LongitudesCampos.CONTRASENIA) {
			valido = "El password no puede ser mayor a " + NegConstantes.LongitudesCampos.CONTRASENIA + " caracteres <BR>";
		} else if (pruebaDeCadenaAlfaNumerica(password)) {
			valido = "El password tiene caracteres invalidos <BR>";
		}
		return valido;
	}

        private static String validaCodigo(String codigo) {
		String valido = "";
		//System.out.println("nombre "+nombre);
		if (codigo == null || codigo.length() < 1) {
			valido = "El codigo es requerido <BR>";
		} else if (pruebaDeCadenaConAcentos(codigo)) {
			valido = "El codigo tiene caracteres invalidos <BR>";
		}
		return valido;
	}

        private static String validaDescripcion(String descripcion) {
		String valido = "";
		//System.out.println("nombre "+nombre);
		if (descripcion == null || descripcion.length() < 1) {
			valido = "La descripcion es requerida <BR>";
		} 
//                else if (pruebaDeCadenaConAcentos(descripcion)) {
//			valido = "La descripcion tiene caracteres invalidos <BR>";
//		}
		return valido;
	}

	public static String validaTelefono(String telefono) {
		String valido = "";
		if (telefono == null || telefono.length() < 1) {
			valido = "El telefono es requerido <BR>";
		} else if (pruebaDeCadenaNumerica(telefono)) {
			valido = "El telefono tiene caracteres invalidos <BR>";
		}
		return valido;
	}

	public static String validaCorreoElectronico(String correo) {
		String valido = "";
		if (correo == null || correo.length() < 1) {
			valido = "El correo es requerido <BR>";
		} else {
			// comprueba que no empieze por punto o @
			Pattern p = Pattern.compile("^\\.|^\\@");
			Matcher m = p.matcher(correo);
			if (m.find()) {
				valido = "Las direcciones email no empiezan por punto o @ <BR>";
			}

			// comprueba que no empieze por www.
			p = Pattern.compile("^www\\.");
			m = p.matcher(correo);
			if (m.find()) {
				valido = "Los emails no empiezan por www <BR>";
			}

			// comprueba que contenga @
			p = Pattern.compile("\\@");
			m = p.matcher(correo);
			if (!m.find()) {
				valido = "El email no tiene arroba <BR>";
			}

			// comprueba que no contenga caracteres prohibidos
			p = Pattern.compile("[^A-Za-z0-9\\.\\@_\\-~#]+");
			m = p.matcher(correo);
			StringBuffer sb = new StringBuffer();
			boolean resultado = m.find();
			boolean caracteresIlegales = false;

			while (resultado) {
				caracteresIlegales = true;
				m.appendReplacement(sb, "");
				resultado = m.find();
			}

			// Anade el ultimo segmento de la entrada a la cadena
			m.appendTail(sb);
			String email = correo;
			email = sb.toString();

			if (caracteresIlegales) {
				valido = "El email contiene caracteres ilegales <BR>";
			}
		}
		return valido;
	}

        public static boolean isEmail(String correo) {
        Pattern pat = null;
        Matcher mat = null;
        pat = Pattern.compile("^([0-9a-zA-Z]([_.w]*[0-9a-zA-Z])*@([0-9a-zA-Z][-w]*[0-9a-zA-Z].)+([a-zA-Z]{2,9}.)+[a-zA-Z]{2,3})$");
        mat = pat.matcher(correo);
        if (mat.find()) {
            return true;
        }else{
            return false;
        }
    }

	public static boolean pruebaDeCadenaAlfaNumerica(String cadena) {
		Pattern p;
		Matcher m;

		p = Pattern.compile("[^A-Za-z0-9\\.\\ \\-~#]+");
		m = p.matcher(cadena);
		StringBuffer sb = new StringBuffer();
		boolean resultado = m.find();
		boolean caracteresIlegales = false;

		while (resultado) {
			caracteresIlegales = true;
			m.appendReplacement(sb, "");
			resultado = m.find();
		}
		m.appendTail(sb);
		cadena = sb.toString();
		return caracteresIlegales;
	}

	public static boolean pruebaDeCadenaNumerica(String cadena) {
		Pattern p;
		Matcher m;
		// comprueba que no contenga caracteres prohibidos
		p = Pattern.compile("[^A-Za-z0-9\\(\\)\\ \\-\\-~#]+");
		m = p.matcher(cadena);
		StringBuffer sb = new StringBuffer();
		boolean resultado = m.find();
		boolean caracteresIlegales = false;

		while (resultado) {
			caracteresIlegales = true;
			m.appendReplacement(sb, "");
			resultado = m.find();
		}

		// Anade el ultimo segmento de la entrada a la cadena
		m.appendTail(sb);

		cadena = sb.toString();

		return caracteresIlegales;
	}
        
        public static boolean pruebaMonto(String monto) {
            try
            {
                double cantidad = Double.parseDouble(monto);
                return true;
            }
            catch (Exception e)
            {
                return false;
            }
        }
        
        public static String pruebaMontoLimite(String monto, double limiteMinimo) {
            String resultado = "Correcto";
            try
            {
                double cantidad = Double.parseDouble(monto);
                
                if(cantidad<limiteMinimo){
                    resultado = "El descuento debe ser mayor a : " + limiteMinimo + ", se está especificando: " + monto;
                }
            }
            catch (Exception e)
            {
                return "No es una cantidad numérica: " + monto;
            }
            return resultado;
        }

	public static boolean pruebaDeCadenaConAcentos(String cadena) {
		Pattern p;
		Matcher m;
		// comprueba que no contenga caracteres prohibidos
		p = Pattern.compile("[^A-Za-z0-9\\.\\á\\é\\í\\ó\\ú\\ñ\\Ñ\\Á\\É\\Í\\Ó\\Ú\\ \\-~#]+");
		m = p.matcher(cadena);
		StringBuffer sb = new StringBuffer();
		boolean resultado = m.find();
		boolean caracteresIlegales = false;

		while (resultado) {
			caracteresIlegales = true;
			m.appendReplacement(sb, "");
			resultado = m.find();
		}

		// Anade el ultimo segmento de la entrada a la cadena
		m.appendTail(sb);

		cadena = sb.toString();

		return caracteresIlegales;
	}

	public static String pruebaCadenaNoVacia(String cadena) {
		String valido = "";

		if (cadena == null || cadena.length() < 1) {
			valido = "El nombre es requerido <BR>";
		}
		return valido;
	}

	public static String validaPorcentaje(double porcentaje) {
		String valido = "";

		if (porcentaje < 0.0 || porcentaje > 100.0) {
			valido = "El valor porcentaje es incorrecto.\n";
		}
		return valido;
	}

	public static boolean validaFecha(String fecha) {

		boolean valido = false;
                String patronFecha = "\\d{1,2}/\\d{1,2}/\\d{4}";
                valido = fecha.matches(patronFecha);
    
                return valido;
	}

	public static boolean pruebaSoloNumeros(String cadena) {
		Pattern p;
		Matcher m;
		// comprueba que no contenga caracteres prohibidos
		p = Pattern.compile("[^0-9\\(\\)\\ \\-\\-~#]+");
		m = p.matcher(cadena);
		StringBuffer sb = new StringBuffer();
		boolean resultado = m.find();
		boolean caracteresIlegales = false;

		while (resultado) {
			caracteresIlegales = true;
			m.appendReplacement(sb, "");
			resultado = m.find();
		}

		// Anade el ultimo segmento de la entrada a la cadena
		m.appendTail(sb);

		cadena = sb.toString();

		return caracteresIlegales;
	}

	public static String validaClabe(String clabe, String banco) {
		String valido = "";
		if (clabe == null || clabe.length() < 1) {
			valido = "La CLABE es requerida.";
		} else if (pruebaSoloNumeros(clabe)) {
			valido = "La CLABE solo debe de contener numeros.";
		} else if (banco.equals("40002")){ // En caso de ser Banamex
                if(clabe.length() != NegConstantes.NUM_CARACTERES_CLABE && clabe.length() != NegConstantes.NUM_CARACTERES_CLABE_MAX) {
                    valido = "La CLABE debe de ser de "+NegConstantes.NUM_CARACTERES_CLABE+" o de "+NegConstantes.NUM_CARACTERES_CLABE_MAX+" digitos.";
                }
            }else{
                if(clabe.length() != NegConstantes.NUM_CARACTERES_CLABE_MAX) {
                    valido = "La CLABE debe de ser de "+NegConstantes.NUM_CARACTERES_CLABE_MAX+" digitos.";
                }
            }
                

		return valido;
	}

    public static String validaBanco(String banco) {
        String valido = "";
        try {
            if (banco == null || banco.length() < 1) {
                valido = "El Banco es requerido.";
            } else if (pruebaSoloNumeros(banco)) {
                valido = "El Banco debe ser un identificador numerico.";
            } else if (!banco.equals("0")&&!new sis.ejb.AccesoEJB().inicializaEjbParticipantes().existeBanco(banco)) {
                valido = "El Banco con clave " + banco + " no existe.";
            }
        } catch (Exception ex) {
            ex.printStackTrace();
        }
        return valido;
    }

    public static boolean cadenaContieneAcentos(String cadena) {
        char acentos[] = {'á', 'é', 'í', 'ó', 'ú', 'Á', 'É', 'Í', 'Ó', 'Ú', 'ñ', 'Ñ'};
        char[] arrChar = cadena.toCharArray();
        for (int i = 0; i < arrChar.length; i++) {
            char caracter = arrChar[i];
            for (int j = 0; j < acentos.length; j++) {
                char acento = acentos[j];
                if (acento==caracter) {
                    return true;
                }
            }
        }
        return false;
    }

    public static void main(String args []){
//        System.out.println(pruebaSoloNumeros("banco"));
//        System.out.println(pruebaSoloNumeros("banco 3"));
//        System.out.println(pruebaSoloNumeros("304"));
        System.out.println(cadenaContieneAcentos("SegmentaciónSoriana.csv"));
        System.out.println(cadenaContieneAcentos("SegmentacionSoriana.csv"));
    }

}
