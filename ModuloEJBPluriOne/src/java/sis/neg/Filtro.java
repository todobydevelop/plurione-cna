package sis.neg;

import java.io.File;
import javax.swing.filechooser.*;

public class Filtro extends FileFilter {
	final static String csv = "csv";
	final static String txt = "txt";
	final static String xls = "xls";

	public boolean accept(File f) {

		if (f.isDirectory()) {
			return true;
		}

		String s = f.getName();
		int i = s.lastIndexOf('.');

		if (i > 0 && i < s.length() - 1) {
			String extension = s.substring(i + 1).toLowerCase();
			if (xls.equals(extension) ||
				txt.equals(extension) ||
				csv.equals(extension)) {
				return true;
			} else {
				return false;
			}
		}

		return false;
	}

	public String getDescription() {
		return "Archivos con formato csv, txt o xls";
	}
}
