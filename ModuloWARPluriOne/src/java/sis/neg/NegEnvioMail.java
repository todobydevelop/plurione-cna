package sis.neg;

import java.io.UnsupportedEncodingException;
import java.util.*;
import javax.mail.*;
import javax.mail.internet.*;
import javax.activation.*;
import javax.naming.*;

public class NegEnvioMail {
	public NegEnvioMail() {
	}

	public void enviarMail(String host, String from, String to, String subject, String message) throws Exception {

		Vector vector;

		InitialContext ic = new InitialContext();
		Session session = (Session) ic.lookup("mailPluriOne");

		//Properties props = new Properties();
		//props.put("mail.transport.protocol", "smtp");
		//props.put("mail.smtp.host", from);
		// use mail address from HTML form for from address
		//props.put("mail.from", from);
		//Session session2 = session.getInstance(props);

		Message msg = new MimeMessage(session);
		msg.setFrom();

	//TO
		vector = separaDirecciones(to);
		for (int i = 0; i < vector.size(); i++) {
			msg.setRecipients(Message.RecipientType.TO,InternetAddress.parse((String) vector.elementAt(i), false));
		}

		msg.setSubject(subject);
		msg.setSentDate(new Date());
		// Content is stored in a MIME multi-part message
		// with one body part
		MimeBodyPart mbp = new MimeBodyPart();
		mbp.setText(message);
		Multipart mp = new MimeMultipart();
		mp.addBodyPart(mbp);
		msg.setContent(mp);

		Transport.send(msg);
	}

	/************************************************/
	/* Separa las direcciones de envio de un correo */
	/* y nombres de archivos                        */
	/************************************************/
	public Vector separaDirecciones(String s) {
		Vector vector = new Vector();
		boolean flag = false;
		for (int i = s.indexOf(";"); i > 0; i = s.indexOf(";")) {
			if (s.substring(0, i).length() > 0) {
				vector.addElement(s.substring(0, i));
			}
			s = s.substring(i + 1, s.length());
		}
		if (s.length() > 0) {
			vector.addElement(s);
		}
		return vector;
	}

    public static void send(String smtpHost, String smtpPort, String fromTo, String username, String password, String nombreOrigen, String nombreDestino, String asunto, String mensaje, String cco, String cc, String nombreCC, String correosDeParametro) throws AddressException, MessagingException, UnsupportedEncodingException {

        java.util.Properties props = new java.util.Properties();
        props.put("mail.smtp.host", smtpHost);
        props.put("mail.smtp.port", smtpPort);
        props.put("mail.smtp.auth", "true"); //En caso de que el servidor requiera autenticacion Ej 7i.
        //props.setProperty("mail.smtp.starttls.enable", "true"); // Em casp de que el servidor requiera ttl Ej. hotmail

        Session session = Session.getInstance(props, null);
        MimeMessage message = new MimeMessage(session);
        message.setContent(mensaje, "text/html");
        //message.setText(mensaje);
        message.setSubject(asunto);
        
        //Agregamos direcciones de origen
        Address toAddress = new InternetAddress(fromTo, nombreDestino);
        Address[] fromAddress = new Address[1];
        fromAddress[0] = toAddress;
        
        //Agregamos direcciones de cc
        Address toAddressCC = new InternetAddress(cc, nombreCC);
        fromAddress[0] = toAddressCC;
        
        //Agregamos direcciones de cco
        //Address toAddressCCO = new InternetAddress(cco, nombreCC); //Descomentar para agregar una copia oculta
        //fromAddress[0] = toAddressCCO;

        Address origen = new InternetAddress(username, nombreOrigen);
        message.setFrom(origen);
        message.setReplyTo(fromAddress);
        message.addRecipient(Message.RecipientType.TO, toAddress);
        message.addRecipient(Message.RecipientType.CC, toAddressCC);

        String [] correosCC = correosDeParametro.split(",");
        for(int i=0; i<correosCC.length; i++){
            //Agregamos direcciones de cc
            if(NegValidacion.isEmail(correosCC[i])){
                Address masCC = new InternetAddress(correosCC[i], correosCC[i]);
                message.addRecipient(Message.RecipientType.CC, masCC);
            }
        }

        //message.addRecipient(Message.RecipientType.BCC, toAddressCCO);

        Transport tr = session.getTransport("smtp");
        tr.connect(smtpHost, username, password);
        message.saveChanges();
        tr.sendMessage(message, message.getAllRecipients());
        tr.close();
    }        
        
}
