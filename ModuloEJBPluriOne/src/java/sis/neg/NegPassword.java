package sis.neg;

public class NegPassword {

    public static String NUMEROS = "0123456789";
 	public static String MAYUSCULAS = "ABCDEFGHIJKLMNOPQRSTUVWXYZ";
 	public static String MINUSCULAS = "abcdefghijklmnopqrstuvwxyz";
 	public static String ESPECIALES = "ñÑ";

  public String generaPasswordEmpresa() {
	long aleat = (long) (Math.random() * 99999999);
	aleat += 100000000;
	return "" + aleat;
  }

  public static String generaPasswordParticipante() {
	long aleat = (long) (Math.random() * 9999999);
	aleat += 10000000;
	return "" + aleat;
  }

  public String generaPasswordAlfaNumerico() {
	String[] car = {
		"0", "1", "2", "3", "4", "5", "6", "7", "8", "9", "A", "B", "C", "D",
		"E", "F", "G", "H", "I", "J", "K", "L", "M", "N", "O", "P", "Q", "R",
		"S", "T", "U", "V", "W", "X", "Y", "Z"};
	String password = "";
	// 10 numeros 48-57
	// 26 letras 65-90
	int aleat;
	for (int i = 0; i < 8; i++) {
	  password += car[ (int) (Math.random() * 36)];
	}
	return password;
  }


	public static String getPassword(int length) {
		return getPassword(NUMEROS + MAYUSCULAS + MINUSCULAS, length);
	}

	public static String getPassword(String key, int length) {
		String pswd = "";

		for (int i = 0; i < length; i++) {
			pswd+=(key.charAt((int)(Math.random() * key.length())));
		}

		return pswd;
	}


  public static void main(String args[]) {
	//System.out.println(new NegPassword().generaPasswordAlfaNumerico());
  }
}
