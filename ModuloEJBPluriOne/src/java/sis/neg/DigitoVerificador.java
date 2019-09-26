package sis.neg;

public class DigitoVerificador {
	public DigitoVerificador() {
	}

	/*public static void main(String[] args) {
		DigitoVerificador digitoverificador = new DigitoVerificador();
		String a = digitoverificador.obtenReferenciaConDigito(args[0]);
		System.out.println(a);
	}*/

	public int obtenDigito(String referencia) {
            
              //  if(esNumero(referencia)){//Si es digito la referencia
                
		String referenciaCompleta = completaReferencia(referencia);
		int[] arr = aplicaBasePorReferencia(referenciaCompleta);
		arr = sumaEntreSiMayoresDe9(arr);
		int res = sumaEntreSiDigitosResultantes(arr);
		int residuo = res % 10;
		int digitoVerificador = 10 - residuo;
		if(digitoVerificador==10)digitoVerificador = 0;
		return digitoVerificador;	
                
           //     }else {   // sino devuelve un 0             
            //    return 0;
            //    }
                
        }

	public String obtenReferenciaConDigito(String referencia) {
		String referenciaCompleta = completaReferencia(referencia);
		int digito = obtenDigito(referencia);
		return referenciaCompleta + digito;
	}
        
        private static boolean esNumero(String cadena){
            try {
                Integer.parseInt(cadena);
                return true;
            } catch (NumberFormatException nfe){
                return false;
            }
        }

	public String obtenReferenciaConDigitoYContrato(String referencia, String contrato) {
		String referenciaCompleta = completaReferencia(referencia);
		int digito = obtenDigito(referencia);
		referenciaCompleta += digito;
		contrato =  "0" + completaReferencia(contrato);
		return contrato + " " + referenciaCompleta;
	}

	public String completaReferencia(String referencia) {
		String referenciaCompleta = "";
		for (int i = referencia.trim().length(); i < 10; i++) {
			referenciaCompleta += "0";
		}
		referenciaCompleta += referencia.trim();
		return referenciaCompleta;
	}

	public int[] aplicaBasePorReferencia(String referenciaCompleta) {
		int[] aux = new int[referenciaCompleta.length()];
		for (int i = 0; i < referenciaCompleta.length(); i++) {
			aux[i] = Integer.parseInt("" + referenciaCompleta.charAt(i)) *
					 (i % 2 + 1);
		}
		return aux;
	}

	public int[] sumaEntreSiMayoresDe9(int[] arr) {
		for (int i = 0; i < arr.length; i++) {
			if (arr[i] >= 10) {
				arr[i] = arr[i] / 10 + arr[i] % 10;
			}
		}
		return arr;
	}

	public int sumaEntreSiDigitosResultantes(int[] arr) {
		int res = 0;
		for (int i = 0; i < arr.length; i++) {
			res += arr[i];
		}
		return res;
	}
}
