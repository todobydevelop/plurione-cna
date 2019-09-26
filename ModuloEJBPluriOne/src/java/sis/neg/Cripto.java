package sis.neg;


import java.io.*;

import java.security.*;
import javax.crypto.*;
import javax.crypto.spec.*;
/**
 * Toggle read/unread flag of selected messages.
 *
 * @author fdietz
 */
public class Cripto {

	private int BUFFER_SIZE = 8;

	public Cripto() {
	}

	public void encripta(String clave,String arch1, String arch2)
	{
		try
		{
			SecretKey key = null;
			// Create a PBEKeySpec from the pass phrase
			PBEKeySpec keySpec = new PBEKeySpec(clave.toCharArray());
			// Create a SecretKeyFactory
			SecretKeyFactory keyFactory = SecretKeyFactory.getInstance("PBEWithMD5AndDES");
			// Generate a secret key using the keyspec
			key = keyFactory.generateSecret(keySpec);
			// Create the salt using the MD5 digest of the pass phrase
			MessageDigest md = MessageDigest.getInstance("MD5");
			md.update(clave.getBytes());
			byte[] digest = md.digest();
			byte[] salt = new byte[8];
			for(int i=0;i<8;++i) salt[i] = digest[i];
			// Create a PBEParameterSpec using the salt
			PBEParameterSpec paramSpec = new PBEParameterSpec(salt,20);
			// Create an instance of the cipher
			Cipher cipher = Cipher.getInstance("PBEWithMD5AndDES");
			// Initialize it for encryption/decryption with the key and salt
			cipher.init(Cipher.ENCRYPT_MODE,key,paramSpec);
			applyCipher(arch1,arch2,cipher);
		}catch(Exception ex) {
			ex.printStackTrace();
		}
	}

	void applyCipher(String inFile,String outFile,Cipher cipher) throws Exception {
		// Open input file using a CiperInputStream
		CipherInputStream in = new CipherInputStream(new BufferedInputStream(new FileInputStream(inFile)),cipher);
		// Open output file
		BufferedOutputStream out = new BufferedOutputStream(new FileOutputStream(outFile));
		// Encrypt/decrypt file
		byte[] buffer = new byte[BUFFER_SIZE];
		int numRead = 0;
		do {
			numRead = in.read(buffer);
			if(numRead > 0) out.write(buffer,0,numRead);
		} while(numRead == 8);
		in.close();
		out.close();
		// Remove dialog box after a second
		Thread.sleep(1000);
	}

	public void desencripta(String clave,String arch1, String arch2) throws Exception
	{
		try
		{
			SecretKey key = null;
			// Create a PBEKeySpec from the pass phrase
			PBEKeySpec keySpec = new PBEKeySpec(clave.toCharArray());
			// Create a SecretKeyFactory
			SecretKeyFactory keyFactory = SecretKeyFactory.getInstance("PBEWithMD5AndDES");
			// Generate a secret key using the keyspec
			key = keyFactory.generateSecret(keySpec);
			// Create the salt using the MD5 digest of the pass phrase
			MessageDigest md = MessageDigest.getInstance("MD5");
			md.update(clave.getBytes());
			byte[] digest = md.digest();
			byte[] salt = new byte[8];
			for(int i=0;i<8;++i) salt[i] = digest[i];
			// Create a PBEParameterSpec using the salt
			PBEParameterSpec paramSpec = new PBEParameterSpec(salt,20);
			// Create an instance of the cipher
			Cipher cipher = Cipher.getInstance("PBEWithMD5AndDES");
			// Initialize it for encry0ption/decryption with the key and salt
			cipher.init(Cipher.DECRYPT_MODE,key,paramSpec);
			applyCipher(arch1,arch2,cipher);
		}catch(Exception ex) {
			ex.printStackTrace();
		}
	}

}
