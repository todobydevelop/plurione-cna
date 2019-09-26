package sis.neg;

public class HerramientasStrings {

    public HerramientasStrings() {
    }

    public static boolean contains(String full, String searched) {
        if (full.indexOf(searched) != -1) {
            return true;
        } else {
            return false;
        }
    }

    public static String eliminaCaracteresInseguros(String cadena) {
        cadena = cadena.replaceAll(" ", "");
        cadena = cadena.replaceAll("\'", "");
        cadena = cadena.replaceAll("\"", "");
        cadena = cadena.replaceAll(";", "");
        cadena = cadena.replaceAll("-", "");
        cadena = cadena.replaceAll("=", "");
        return cadena;
    }

    public static String eliminaCaracteresFecha(String cadena) {
        cadena = cadena.replaceAll(" ", "");
        cadena = cadena.replaceAll("/", "");
        cadena = cadena.replaceAll("-", "");
        return cadena;
    }

    public static String agregarCaracteresFecha(String cadena) {
        String nuevaCadena = "";
        try{
            nuevaCadena = cadena.substring(0,2)+"/"+cadena.substring(2,4)+"/"+cadena.substring(4,8);
        }catch(Exception e){
            return cadena;
        }
            return nuevaCadena;
    }

    /**
     *
     * @param a Cadena a procesar
     * @param n Numero de caracteres a Ajustar
     * @param c Caracter a utilizar
     * @param r Ajustar a la derecha (true)
     * @return
     */
    public static String ajustaANCaracteresTruncando(String a, int n, char c, boolean r) {
        if (a.length() == n) {
            return a;
        }
        if (a.length() > n) {
            return a.substring(0, n);
        }
        if (r) {
            for (int i = a.length(); i < n; i++) {
                a = a + c;
            }
        } else {
            for (int i = a.length(); i < n; i++) {
                a = c + a;
            }
        }
        return a;
    }
    
}
