<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*,java.text.*" session="true" %>
<%@ include file="../operacion/validaSession.jsp" %>
<%String nombre = request.getParameter("nombre");
String expediente = request.getParameter("expediente");
%>
<title>Expediente</title>
<o:SmartTagType namespaceuri="urn:schemas-microsoft-com:office:smarttags"
 name="place"/>
<!--[if gte mso 9]><xml>
 <o:DocumentProperties>
  <o:Author>aramos</o:Author>
  <o:LastAuthor>aramos</o:LastAuthor>
  <o:Revision>9</o:Revision>
  <o:TotalTime>75</o:TotalTime>
  <o:Created>2007-07-17T23:00:00Z</o:Created>
  <o:LastSaved>2007-07-17T23:02:00Z</o:LastSaved>
  <o:Pages>1</o:Pages>
  <o:Words>306</o:Words>
  <o:Characters>1687</o:Characters>
  <o:Company>None</o:Company>
  <o:Lines>14</o:Lines>
  <o:Paragraphs>3</o:Paragraphs>
  <o:CharactersWithSpaces>1990</o:CharactersWithSpaces>
  <o:Version>11.6360</o:Version>
 </o:DocumentProperties>
</xml><![endif]--><!--[if gte mso 9]><xml>
 <w:WordDocument>
  <w:View>Print</w:View>
  <w:Zoom>120</w:Zoom>
  <w:SpellingState>Clean</w:SpellingState>
  <w:GrammarState>Clean</w:GrammarState>
  <w:FormsDesign/>
  <w:HyphenationZone>21</w:HyphenationZone>
  <w:PunctuationKerning/>
  <w:ValidateAgainstSchemas/>
  <w:SaveIfXMLInvalid>false</w:SaveIfXMLInvalid>
  <w:IgnoreMixedContent>false</w:IgnoreMixedContent>
  <w:AlwaysShowPlaceholderText>false</w:AlwaysShowPlaceholderText>
  <w:Compatibility>
   <w:BreakWrappedTables/>
   <w:SnapToGridInCell/>
   <w:WrapTextWithPunct/>
   <w:UseAsianBreakRules/>
   <w:DontGrowAutofit/>
  </w:Compatibility>
  <w:BrowserLevel>MicrosoftInternetExplorer4</w:BrowserLevel>
 </w:WordDocument>
</xml><![endif]--><!--[if gte mso 9]><xml>
 <w:LatentStyles DefLockedState="false" LatentStyleCount="156">
 </w:LatentStyles>
</xml><![endif]--><!--[if !mso]><object
 classid="clsid:38481807-CA0E-42D2-BF39-B33AF135CC4D" id=ieooui></object>
<style>
st1\:*{behavior:url(#ieooui) }
</style>
<![endif]-->
<style type="text/css">
<!--
.Estilo1 {color: #FFFFFF}
.Estilo2 {color: #0089CF}
.Estilo3 {font-size: 18px}
.Estilo4 {color: #FFFFFF; font-weight: bold; }
-->
</style>
</head>

<body lang=ES style='tab-interval:35.4pt'>

<div class=Section1>

<div align=center>

<table class=MsoTableGrid border=1 cellspacing=0 cellpadding=0 width=1400 BORDERCOLOR="#0089CF">
 <tr style='mso-yfti-irow:0;mso-yfti-firstrow:yes;height:19.85pt'>
  <td width=1284 height="54" valign=top bgcolor="#0089CF" style='width:72.0pt;border-top:solid windowtext 1.0pt;
  border-left:solid windowtext 1.0pt;border-bottom:none;border-right:none;
  mso-border-top-alt:solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;
  padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal Estilo1>&nbsp;</p>  </td>
  <td width=36 valign=top bgcolor="#0089CF" style='width:27.0pt;border:none;border-top:solid windowtext 1.0pt;
  mso-border-top-alt:solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;
  height:19.85pt'>
  <p class=MsoNormal><o:p>&nbsp;</o:p></p>  </td>
  <td colspan="8" align="center"  bgcolor="#0089CF" style=';border:none;border-top:solid windowtext 1.0pt;
  mso-border-top-alt:solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;
  height:19.85pt'>
  <o:p></o:p>
  <div align="center"><span class="Estilo1"><strong><span class="Estilo2"></span><span class="Estilo3">Reporte de Incidencias</span> </strong></span></div></td>
  <td width=360 colspan=2 rowspan=4 valign=top bgcolor="#0089CF" style='width:270.0pt;border-top:
  solid windowtext 1.0pt;border-left:none;border-bottom:none;border-right:solid windowtext 1.0pt;
  mso-border-top-alt:solid windowtext .5pt;mso-border-right-alt:solid windowtext .5pt;
  padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal align=center style='text-align:center'><o:p>&nbsp;</o:p></p>
  <p align=center class=MsoNormal Estilo1 style='text-align:center' Estilo1>
  <span class="Estilo1"><b>Base</b></span>
  </p>
  <p class=MsoNormal align=center style='text-align:center'><span
  style='font-size:8.0pt'><o:p>&nbsp;</o:p></span></p>
  <p align=center class=MsoNormal Estilo1 style='text-align:center' Estilo1>
  <span class="Estilo1"><b>Confianza</b></span>
  </p>
  <p class=MsoNormal align=center style='text-align:center'><o:p>&nbsp;</o:p></p>  </td>
 </tr>
 <tr style='mso-yfti-irow:1;height:19.85pt'>
   <td valign=top bgcolor="#0089CF" style='width:72.0pt;border:none;border-left:solid windowtext 1.0pt;
  mso-border-left-alt:solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;
  height:19.85pt'><span class="Estilo1"><b>Expediente</b></span></td>
   <td valign=top bgcolor="#0089CF" style='width:27.0pt;border:none;padding:0cm 5.4pt 0cm 5.4pt;
  height:19.85pt'>&nbsp;</td>
   <td valign=top bgcolor="#0089CF" style='width:45.0pt;border:none;padding:0cm 5.4pt 0cm 5.4pt;
  height:19.85pt'>&nbsp;</td>
   <td valign=top bgcolor="#0089CF" style='width:63.0pt;border:none;padding:0cm 5.4pt 0cm 5.4pt;
  height:19.85pt'><span class="Estilo1"><b>Nombre</b></span></td>
   <td valign=top bgcolor="#0089CF" style='width:45.0pt;border:none;padding:0cm 5.4pt 0cm 5.4pt;
  height:19.85pt'>&nbsp;</td>
   <td valign=top bgcolor="#0089CF" style='width:243.0pt;border:none;padding:0cm 5.4pt 0cm 5.4pt;
  height:19.85pt'>&nbsp;</td>
   <td valign=top bgcolor="#0089CF" style='width:63.0pt;border:none;padding:0cm 5.4pt 0cm 5.4pt;
  height:19.85pt'>&nbsp;</td>
   <td valign=top bgcolor="#0089CF" style='width:27.0pt;border:none;padding:0cm 5.4pt 0cm 5.4pt;
  height:19.85pt'>&nbsp;</td>
   <td valign=top bgcolor="#0089CF" style='width:45.0pt;border:none;padding:0cm 5.4pt 0cm 5.4pt;
  height:19.85pt'>&nbsp;</td>
   <td valign=top bgcolor="#0089CF" style='width:63.0pt;border:none;padding:0cm 5.4pt 0cm 5.4pt;
  height:19.85pt'>&nbsp;</td>
 </tr>
 <tr style='mso-yfti-irow:1;height:19.85pt'>
  <td width=1284 valign=top bgcolor="#0089CF" style='width:72.0pt;border:none;border-left:solid windowtext 1.0pt;
  mso-border-left-alt:solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;
  height:19.85pt'>
    <p class=MsoNormal><span class="Estilo1">
      <o:p><b><%=expediente%></b></o:p>
    </span></p></td>
  <td width=36 valign=top bgcolor="#0089CF" style='width:27.0pt;border:none;padding:0cm 5.4pt 0cm 5.4pt;
  height:19.85pt'>
  <p class=MsoNormal Estilo1><o:p>&nbsp;</o:p></p>  </td>
  <td width=204 valign=top bgcolor="#0089CF" style='width:45.0pt;border:none;padding:0cm 5.4pt 0cm 5.4pt;
  height:19.85pt'>
  <p class=MsoNormal Estilo1><o:p>&nbsp;</o:p></p>  </td>
  <td colspan="3" valign=top bgcolor="#0089CF" >
  <p class=Estilo4 Estilo1><%=nombre%> </p>
  <p class=MsoNormal Estilo1><span class="Estilo1">
    <o:p></o:p>
  </span></p>
  <p class=MsoNormal Estilo1><span class="Estilo1">
    <o:p></o:p>
  </span></p></td>
  <td width=84 valign=top bgcolor="#0089CF" style='width:63.0pt;border:none;padding:0cm 5.4pt 0cm 5.4pt;
  height:19.85pt'>
  <p class=MsoNormal Estilo1><o:p>&nbsp;</o:p></p>  </td>
  <td width=36 valign=top bgcolor="#0089CF" style='width:27.0pt;border:none;padding:0cm 5.4pt 0cm 5.4pt;
  height:19.85pt'>
  <p class=MsoNormal Estilo1><o:p>&nbsp;</o:p></p>  </td>
  <td width=192 valign=top bgcolor="#0089CF" style='width:45.0pt;border:none;padding:0cm 5.4pt 0cm 5.4pt;
  height:19.85pt'>
  <p class=MsoNormal Estilo1><o:p>&nbsp;</o:p></p>  </td>
  <td width=84 valign=top bgcolor="#0089CF" style='width:63.0pt;border:none;padding:0cm 5.4pt 0cm 5.4pt;
  height:19.85pt'>
  <p class=MsoNormal Estilo1><o:p>&nbsp;</o:p></p>  </td>
 </tr>
 <tr style='mso-yfti-irow:2;height:19.85pt'>
  <td width=1284 valign=top bgcolor="#0089CF" style='width:72.0pt;border:none;border-left:solid windowtext 1.0pt;
  mso-border-left-alt:solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;
  height:19.85pt'>
  <p class=MsoNormal><o:p>&nbsp;</o:p></p>  </td>
  <td width=36 valign=top bgcolor="#0089CF" style='width:27.0pt;border:none;padding:0cm 5.4pt 0cm 5.4pt;
  height:19.85pt'>
  <p class=MsoNormal Estilo1><o:p>&nbsp;</o:p></p>  </td>
  <td width=204 valign=top bgcolor="#0089CF" style='width:45.0pt;border:none;padding:0cm 5.4pt 0cm 5.4pt;
  height:19.85pt'>
  <p class=MsoNormal Estilo1><o:p>&nbsp;</o:p></p>  </td>
  <td width=84 valign=top bgcolor="#0089CF" style='width:63.0pt;border:none;padding:0cm 5.4pt 0cm 5.4pt;
  height:19.85pt'>
  <p class=MsoNormal Estilo1><o:p>&nbsp;</o:p></p>  </td>
  <td width=60 valign=top bgcolor="#0089CF" style='width:45.0pt;border:none;padding:0cm 5.4pt 0cm 5.4pt;
  height:19.85pt'>
  <p class=MsoNormal Estilo1><o:p>&nbsp;</o:p></p>  </td>
  <td width=324 valign=top bgcolor="#0089CF" style='width:243.0pt;border:none;padding:0cm 5.4pt 0cm 5.4pt;
  height:19.85pt'>
  <p class=MsoNormal Estilo1><o:p>&nbsp;</o:p></p>  </td>
  <td width=84 valign=top bgcolor="#0089CF" style='width:63.0pt;border:none;padding:0cm 5.4pt 0cm 5.4pt;
  height:19.85pt'>
  <p class=MsoNormal Estilo1><o:p>&nbsp;</o:p></p>  </td>
  <td width=36 valign=top bgcolor="#0089CF" style='width:27.0pt;border:none;padding:0cm 5.4pt 0cm 5.4pt;
  height:19.85pt'>
  <p class=MsoNormal Estilo1><o:p>&nbsp;</o:p></p>  </td>
  <td width=192 valign=top bgcolor="#0089CF" style='width:45.0pt;border:none;padding:0cm 5.4pt 0cm 5.4pt;
  height:19.85pt'>
  <p class=MsoNormal Estilo1><o:p>&nbsp;</o:p></p>  </td>
  <td width=84 valign=top bgcolor="#0089CF" style='width:63.0pt;border:none;padding:0cm 5.4pt 0cm 5.4pt;
  height:19.85pt'>
  <p class=MsoNormal Estilo1><o:p>&nbsp;</o:p></p>  </td>
 </tr>
 <tr style='mso-yfti-irow:3;height:19.85pt'>
  <td width=1284 valign=top bgcolor="#0089CF" style='width:72.0pt;border-top:none;border-left:solid windowtext 1.0pt;
  border-bottom:solid windowtext 1.0pt;border-right:none;mso-border-left-alt:
  solid windowtext .5pt;mso-border-bottom-alt:solid windowtext .5pt;padding:
  0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal><o:p>&nbsp;</o:p></p>  </td>
  <td width=36 valign=top bgcolor="#0089CF" style='width:27.0pt;border:none;border-bottom:solid windowtext 1.0pt;
  mso-border-bottom-alt:solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;
  height:19.85pt'>
  <p class=MsoNormal Estilo1><o:p>&nbsp;</o:p></p>  </td>
  <td width=204 valign=top bgcolor="#0089CF" style='width:45.0pt;border:none;border-bottom:solid windowtext 1.0pt;
  mso-border-bottom-alt:solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;
  height:19.85pt'>
  <p class=MsoNormal Estilo1 Estilo1><span class=Estilo1><b>Trab</b></span>.</p>  </td>
  <td width=84 valign=top bgcolor="#0089CF" style='width:63.0pt;border:none;border-bottom:solid windowtext 1.0pt;
  mso-border-bottom-alt:solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;
  height:19.85pt'>
  <p class=MsoNormal Estilo1><span lang=EN-US style='mso-ansi-language:EN-US'><span class="Estilo1"><b>Gob. Fed.</b></span>
    <o:p></o:p></span></p>  </td>
  <td width=60 valign=top bgcolor="#0089CF" style='width:45.0pt;border:none;border-bottom:solid windowtext 1.0pt;
  mso-border-bottom-alt:solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;
  height:19.85pt'>
  <p class=MsoNormal Estilo1><st1:place w:st="on"><span class=SpellE Estilo1><b><span class="Estilo1"><strong>Sind</strong></span></span></st1:place>
    <span
  lang=EN-US style='mso-ansi-language:EN-US'></b>
    <o:p></o:p></span></p>  </td>
  <td width=324 valign=top bgcolor="#0089CF" style='width:243.0pt;border:none;border-bottom:solid windowtext 1.0pt;
  mso-border-bottom-alt:solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;
  height:19.85pt'>
  <p class=MsoNormal Estilo1><span lang=EN-US style='mso-ansi-language:EN-US'><o:p>&nbsp;</o:p></span></p>  </td>
  <td width=84 valign=top bgcolor="#0089CF" style='width:63.0pt;border:none;border-bottom:solid windowtext 1.0pt;
  mso-border-bottom-alt:solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;
  height:19.85pt'>
  <p class=MsoNormal Estilo1><span lang=EN-US style='mso-ansi-language:EN-US'><o:p>&nbsp;</o:p></span></p>  </td>
  <td width=36 valign=top bgcolor="#0089CF" style='width:27.0pt;border:none;border-bottom:solid windowtext 1.0pt;
  mso-border-bottom-alt:solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;
  height:19.85pt'>
  <p class=MsoNormal Estilo1><span lang=EN-US style='mso-ansi-language:EN-US'><o:p>&nbsp;</o:p></span></p>  </td>
  <td width=192 valign=top bgcolor="#0089CF" style='width:45.0pt;border:none;border-bottom:solid windowtext 1.0pt;
  mso-border-bottom-alt:solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;
  height:19.85pt'>
  <p class=MsoNormal Estilo1><span class=Estilo1 Estilo1><b>Trab</b></span><span class="Estilo1" style='mso-ansi-language:EN-US' lang=EN-US>.</span><span lang=EN-US style='mso-ansi-language:EN-US'>
    <o:p></o:p></span></p>  </td>
  <td width=84 valign=top bgcolor="#0089CF" style='width:63.0pt;border:none;border-bottom:solid windowtext 1.0pt;
  mso-border-bottom-alt:solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;
  height:19.85pt'>
  <p class=MsoNormal Estilo1><span lang=EN-US style='mso-ansi-language:EN-US'><span class="Estilo1"><b>Gob. Fed.</b></span>
    <o:p></o:p></span></p>  </td>
  <td width=360 valign=top bgcolor="#0089CF" style='width:36.0pt;border:none;border-bottom:solid windowtext 1.0pt;
  mso-border-bottom-alt:solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;
  height:19.85pt'>
  <p class=MsoNormal Estilo1><st1:place w:st="on"><span class=SpellE><span lang=EN-US
   style='mso-ansi-language:EN-US'><b><span class="Estilo1">Sind</span></span></span></st1:place>
  <span
  lang=EN-US style='mso-ansi-language:EN-US'></b>
  <o:p></o:p></span></p>  </td>
  <td width=312 valign=top bgcolor="#0089CF" style='width:234.0pt;border-top:none;border-left:
  none;border-bottom:solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;
  mso-border-bottom-alt:solid windowtext .5pt;mso-border-right-alt:solid windowtext .5pt;
  padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal Estilo1><span lang=EN-US style='mso-ansi-language:EN-US'><o:p>&nbsp;</o:p></span></p>  </td>
 </tr>
 <tr style='mso-yfti-irow:4;height:19.85pt'>
  <td width=1284 BORDERCOLOR="#0089CF" bgcolor="#C9E0ED" style='width:72.0pt;border:solid windowtext 1.0pt;border-top:
  none;mso-border-top-alt:solid windowtext .5pt;mso-border-alt:solid windowtext .5pt;
  padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal><strong><span lang=EN-US style='mso-ansi-language:EN-US'>2a Jul/06<o:p></o:p>
  </span></strong></p>  </td>
  <td width=36 bordercolor="#0089CF" bgcolor="#C9E0ED" style='width:27.0pt;border-top:none;border-left:none;border-bottom:
  solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;mso-border-top-alt:
  solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;mso-border-alt:
  solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p align=right class=MsoNormal style='text-align:right'><strong><span lang=EN-US
  style='mso-ansi-language:EN-US'>1<o:p></o:p>
  </span></strong></p>  </td>
  <td width=204 style='width:45.0pt;border-top:none;border-left:none;border-bottom:
  solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;mso-border-top-alt:
  solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;mso-border-alt:
  solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal align=center style='text-align:center'><span lang=EN-US
  style='mso-ansi-language:EN-US'><input type="text" name="textfield" size="3"><o:p></o:p></span></p>  </td>
  <td width=84 style='width:63.0pt;border-top:none;border-left:none;border-bottom:
  solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;mso-border-top-alt:
  solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;mso-border-alt:
  solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal align=center style='text-align:center'><span style="mso-ansi-language:EN-US">
    <input type="text" name="textfield2" size="3">
  </span></p>  </td>
  <td width=60 style='width:45.0pt;border-top:none;border-left:none;border-bottom:
  solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;mso-border-top-alt:
  solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;mso-border-alt:
  solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal align=center style='text-align:center'><span lang=EN-US
  style='mso-ansi-language:EN-US'>
    <input type="text" name="textfield3" size="3">
    <o:p></o:p></span></p>  </td>
  <td width=324 style='width:243.0pt;border-top:none;border-left:none;
  border-bottom:solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;
  mso-border-top-alt:solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;
  mso-border-alt:solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal align=center style='text-align:center'><span class=SpellE><SELECT size="1" name="opcion">
										<OPTION>Baja</OPTION>
										<OPTION>Licencia</OPTION>
										<OPTION>Cambio categoría</OPTION>
										<OPTION>Alta</OPTION>
										<OPTION>Incapacidad Médica</OPTION>
										<OPTION>Reanudación</OPTION>
										<OPTION>Detencion de pago por sanción administrativa</OPTION>
										<OPTION>Otros</OPTION>
									</SELECT></p>  </td>
  <td width=84 bgcolor="#C9E0ED" style='width:63.0pt;border-top:none;border-left:none;border-bottom:
  solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;mso-border-top-alt:
  solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;mso-border-alt:
  solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal><strong><span lang=EN-US style='mso-ansi-language:EN-US'>2a Ene/07<o:p></o:p>
  </span></strong></p>  </td>
  <td width=36 bgcolor="#C9E0ED" style='width:27.0pt;border-top:none;border-left:none;border-bottom:
  solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;mso-border-top-alt:
  solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;mso-border-alt:
  solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p align=right class=MsoNormal style='text-align:right'><strong><span lang=EN-US
  style='mso-ansi-language:EN-US'>13<o:p></o:p>
  </span></strong></p>  </td>
  <td width=192 style='width:45.0pt;border-top:none;border-left:none;border-bottom:
  solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;mso-border-top-alt:
  solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;mso-border-alt:
  solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal align=center style='text-align:center'><span style="mso-ansi-language:EN-US">
    <input type="text" name="textfield37" size="3">
  </span></p>  </td>
  <td width=84 style='width:63.0pt;border-top:none;border-left:none;border-bottom:
  solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;mso-border-top-alt:
  solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;mso-border-alt:
  solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal align=center style='text-align:center'><span style="mso-ansi-language:EN-US">
    <input type="text" name="textfield38" size="3">
  </span></p>  </td>
  <td width=360 style='width:36.0pt;border-top:none;border-left:none;border-bottom:
  solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;mso-border-top-alt:
  solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;mso-border-alt:
  solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal align=center style='text-align:center'><span style="mso-ansi-language:EN-US">
    <input type="text" name="textfield39" size="3">
  </span></p>  </td>
  <td width=312 style='width:234.0pt;border-top:none;border-left:none;
  border-bottom:solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;
  mso-border-top-alt:solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;
  mso-border-alt:solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal align=center style='text-align:center'><span class=SpellE><SELECT size="1" name="opcion">
										<OPTION>Baja</OPTION>
										<OPTION>Licencia</OPTION>
										<OPTION>Cambio categoría</OPTION>
										<OPTION>Alta</OPTION>
										<OPTION>Incapacidad Médica</OPTION>
										<OPTION>Reanudación</OPTION>
										<OPTION>Detencion de pago por sanción administrativa</OPTION>
										<OPTION>Otros</OPTION>
									</SELECT></p>  </td>
 </tr>
 <tr style='mso-yfti-irow:5;height:19.85pt'>
  <td width=1284 bordercolor="#0089CF" bgcolor="#C9E0ED" style='width:72.0pt;border:solid windowtext 1.0pt;border-top:
  none;mso-border-top-alt:solid windowtext .5pt;mso-border-alt:solid windowtext .5pt;
  padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal><strong><span lang=EN-US style='mso-ansi-language:EN-US'>1a Ago/06<o:p></o:p>
  </span></strong></p>  </td>
  <td width=36 bordercolor="#0089CF" bgcolor="#C9E0ED" style='width:27.0pt;border-top:none;border-left:none;border-bottom:
  solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;mso-border-top-alt:
  solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;mso-border-alt:
  solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p align=right class=MsoNormal style='text-align:right'><strong><span lang=EN-US
  style='mso-ansi-language:EN-US'>2<o:p></o:p>
  </span></strong></p>  </td>
  <td width=204 style='width:45.0pt;border-top:none;border-left:none;border-bottom:
  solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;mso-border-top-alt:
  solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;mso-border-alt:
  solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal align=center style='text-align:center'><span style="mso-ansi-language:EN-US">
    <input type="text" name="textfield5" size="3">
  </span></p>  </td>
  <td width=84 style='width:63.0pt;border-top:none;border-left:none;border-bottom:
  solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;mso-border-top-alt:
  solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;mso-border-alt:
  solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal align=center style='text-align:center'><span style="mso-ansi-language:EN-US">
    <input type="text" name="textfield6" size="3">
  </span></p>  </td>
  <td width=60 style='width:45.0pt;border-top:none;border-left:none;border-bottom:
  solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;mso-border-top-alt:
  solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;mso-border-alt:
  solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal align=center style='text-align:center'><span lang=EN-US
  style='mso-ansi-language:EN-US'>
    <input type="text" name="textfield4" size="3">
    <o:p></o:p></span></p>  </td>
  <td width=324 style='width:243.0pt;border-top:none;border-left:none;
  border-bottom:solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;
  mso-border-top-alt:solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;
  mso-border-alt:solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal align=center style='text-align:center'><span class=SpellE><SELECT size="1" name="opcion">
										<OPTION>Baja</OPTION>
										<OPTION>Licencia</OPTION>
										<OPTION>Cambio categoría</OPTION>
										<OPTION>Alta</OPTION>
										<OPTION>Incapacidad Médica</OPTION>
										<OPTION>Reanudación</OPTION>
										<OPTION>Detencion de pago por sanción administrativa</OPTION>
										<OPTION>Otros</OPTION>
									</SELECT></p>  </td>
  <td width=84 bgcolor="#C9E0ED" style='width:63.0pt;border-top:none;border-left:none;border-bottom:
  solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;mso-border-top-alt:
  solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;mso-border-alt:
  solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal><strong><span lang=EN-US style='mso-ansi-language:EN-US'>1a Feb/07<o:p></o:p>
  </span></strong></p>  </td>
  <td width=36 bgcolor="#C9E0ED" style='width:27.0pt;border-top:none;border-left:none;border-bottom:
  solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;mso-border-top-alt:
  solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;mso-border-alt:
  solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p align=right class=MsoNormal style='text-align:right'><strong><span lang=EN-US
  style='mso-ansi-language:EN-US'>14<o:p></o:p>
  </span></strong></p>  </td>
  <td width=192 style='width:45.0pt;border-top:none;border-left:none;border-bottom:
  solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;mso-border-top-alt:
  solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;mso-border-alt:
  solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal align=center style='text-align:center'><span lang=EN-US
  style='mso-ansi-language:EN-US'>
    <input type="text" name="textfield40" size="3">
    <o:p></o:p></span></p>  </td>
  <td width=84 style='width:63.0pt;border-top:none;border-left:none;border-bottom:
  solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;mso-border-top-alt:
  solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;mso-border-alt:
  solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal align=center style='text-align:center'><span lang=EN-US
  style='mso-ansi-language:EN-US'>
    <input type="text" name="textfield41" size="3">
    <o:p></o:p></span></p>  </td>
  <td width=360 style='width:36.0pt;border-top:none;border-left:none;border-bottom:
  solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;mso-border-top-alt:
  solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;mso-border-alt:
  solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal align=center style='text-align:center'><span style="mso-ansi-language:EN-US">
    <input type="text" name="textfield412" size="3">
  </span></p>  </td>
  <td width=312 style='width:234.0pt;border-top:none;border-left:none;
  border-bottom:solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;
  mso-border-top-alt:solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;
  mso-border-alt:solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal align=center style='text-align:center'><span class=SpellE><SELECT size="1" name="opcion">
										<OPTION>Baja</OPTION>
										<OPTION>Licencia</OPTION>
										<OPTION>Cambio categoría</OPTION>
										<OPTION>Alta</OPTION>
										<OPTION>Incapacidad Médica</OPTION>
										<OPTION>Reanudación</OPTION>
										<OPTION>Detencion de pago por sanción administrativa</OPTION>
										<OPTION>Otros</OPTION>
									</SELECT></p>  </td>
 </tr>
 <tr style='mso-yfti-irow:6;height:19.85pt'>
  <td width=1284 bordercolor="#0089CF" bgcolor="#C9E0ED" style='width:72.0pt;border:solid windowtext 1.0pt;border-top:
  none;mso-border-top-alt:solid windowtext .5pt;mso-border-alt:solid windowtext .5pt;
  padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal><strong><span lang=EN-US style='mso-ansi-language:EN-US'>2a Ago/06<o:p></o:p>
  </span></strong></p>  </td>
  <td width=36 bordercolor="#0089CF" bgcolor="#C9E0ED" style='width:27.0pt;border-top:none;border-left:none;border-bottom:
  solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;mso-border-top-alt:
  solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;mso-border-alt:
  solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p align=right class=MsoNormal style='text-align:right'><strong><span lang=EN-US
  style='mso-ansi-language:EN-US'>3<o:p></o:p>
  </span></strong></p>  </td>
  <td width=204 style='width:45.0pt;border-top:none;border-left:none;border-bottom:
  solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;mso-border-top-alt:
  solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;mso-border-alt:
  solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal align=center style='text-align:center'><span style="mso-ansi-language:EN-US">
    <input type="text" name="textfield7" size="3">
  </span></p>  </td>
  <td width=84 style='width:63.0pt;border-top:none;border-left:none;border-bottom:
  solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;mso-border-top-alt:
  solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;mso-border-alt:
  solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal align=center style='text-align:center'><span style="mso-ansi-language:EN-US">
    <input type="text" name="textfield8" size="3">
  </span></p>  </td>
  <td width=60 style='width:45.0pt;border-top:none;border-left:none;border-bottom:
  solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;mso-border-top-alt:
  solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;mso-border-alt:
  solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal align=center style='text-align:center'><span style="mso-ansi-language:EN-US">
    <input type="text" name="textfield9" size="3">
  </span></p>  </td>
  <td width=324 style='width:243.0pt;border-top:none;border-left:none;
  border-bottom:solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;
  mso-border-top-alt:solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;
  mso-border-alt:solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal align=center style='text-align:center'><span class=SpellE><SELECT size="1" name="opcion">
										<OPTION>Baja</OPTION>
										<OPTION>Licencia</OPTION>
										<OPTION>Cambio categoría</OPTION>
										<OPTION>Alta</OPTION>
										<OPTION>Incapacidad Médica</OPTION>
										<OPTION>Reanudación</OPTION>
										<OPTION>Detencion de pago por sanción administrativa</OPTION>
										<OPTION>Otros</OPTION>
									</SELECT></p>  </td>
  <td width=84 bgcolor="#C9E0ED" style='width:63.0pt;border-top:none;border-left:none;border-bottom:
  solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;mso-border-top-alt:
  solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;mso-border-alt:
  solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal><strong><span lang=EN-US style='mso-ansi-language:EN-US'>2a Feb/07<o:p></o:p>
  </span></strong></p>  </td>
  <td width=36 bgcolor="#C9E0ED" style='width:27.0pt;border-top:none;border-left:none;border-bottom:
  solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;mso-border-top-alt:
  solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;mso-border-alt:
  solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p align=right class=MsoNormal style='text-align:right'><strong><span lang=EN-US
  style='mso-ansi-language:EN-US'>15<o:p></o:p>
  </span></strong></p>  </td>
  <td width=192 style='width:45.0pt;border-top:none;border-left:none;border-bottom:
  solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;mso-border-top-alt:
  solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;mso-border-alt:
  solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal align=center style='text-align:center'><span lang=EN-US
  style='mso-ansi-language:EN-US'>
    <input type="text" name="textfield413" size="3">
    <o:p></o:p></span></p>  </td>
  <td width=84 style='width:63.0pt;border-top:none;border-left:none;border-bottom:
  solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;mso-border-top-alt:
  solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;mso-border-alt:
  solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal align=center style='text-align:center'><span lang=EN-US
  style='mso-ansi-language:EN-US'>
    <input type="text" name="textfield414" size="3">
    <o:p></o:p></span></p>  </td>
  <td width=360 style='width:36.0pt;border-top:none;border-left:none;border-bottom:
  solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;mso-border-top-alt:
  solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;mso-border-alt:
  solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal align=center style='text-align:center'><span style="mso-ansi-language:EN-US">
    <input type="text" name="textfield415" size="3">
  </span></p>  </td>
  <td width=312 style='width:234.0pt;border-top:none;border-left:none;
  border-bottom:solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;
  mso-border-top-alt:solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;
  mso-border-alt:solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal align=center style='text-align:center'><span class=SpellE><SELECT size="1" name="opcion">
										<OPTION>Baja</OPTION>
										<OPTION>Licencia</OPTION>
										<OPTION>Cambio categoría</OPTION>
										<OPTION>Alta</OPTION>
										<OPTION>Incapacidad Médica</OPTION>
										<OPTION>Reanudación</OPTION>
										<OPTION>Detencion de pago por sanción administrativa</OPTION>
										<OPTION>Otros</OPTION>
									</SELECT></p>  </td>
 </tr>
 <tr style='mso-yfti-irow:7;height:19.85pt'>
  <td width=1284 bordercolor="#0089CF" bgcolor="#C9E0ED" style='width:72.0pt;border:solid windowtext 1.0pt;border-top:
  none;mso-border-top-alt:solid windowtext .5pt;mso-border-alt:solid windowtext .5pt;
  padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal><strong><span lang=EN-US style='mso-ansi-language:EN-US'>1a Sep/06<o:p></o:p>
  </span></strong></p>  </td>
  <td width=36 bordercolor="#0089CF" bgcolor="#C9E0ED" style='width:27.0pt;border-top:none;border-left:none;border-bottom:
  solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;mso-border-top-alt:
  solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;mso-border-alt:
  solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p align=right class=MsoNormal style='text-align:right'><strong><span lang=EN-US
  style='mso-ansi-language:EN-US'>4<o:p></o:p>
  </span></strong></p>  </td>
  <td width=204 style='width:45.0pt;border-top:none;border-left:none;border-bottom:
  solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;mso-border-top-alt:
  solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;mso-border-alt:
  solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal align=center style='text-align:center'><span style="mso-ansi-language:EN-US">
    <input type="text" name="textfield10" size="3">
  </span></p>  </td>
  <td width=84 style='width:63.0pt;border-top:none;border-left:none;border-bottom:
  solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;mso-border-top-alt:
  solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;mso-border-alt:
  solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal align=center style='text-align:center'><span style="mso-ansi-language:EN-US">
    <input type="text" name="textfield11" size="3">
  </span></p>  </td>
  <td width=60 style='width:45.0pt;border-top:none;border-left:none;border-bottom:
  solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;mso-border-top-alt:
  solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;mso-border-alt:
  solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal align=center style='text-align:center'><span style="mso-ansi-language:EN-US">
    <input type="text" name="textfield12" size="3">
  </span></p>  </td>
  <td width=324 style='width:243.0pt;border-top:none;border-left:none;
  border-bottom:solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;
  mso-border-top-alt:solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;
  mso-border-alt:solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal align=center style='text-align:center'><span class=SpellE><SELECT size="1" name="opcion">
										<OPTION>Baja</OPTION>
										<OPTION>Licencia</OPTION>
										<OPTION>Cambio categoría</OPTION>
										<OPTION>Alta</OPTION>
										<OPTION>Incapacidad Médica</OPTION>
										<OPTION>Reanudación</OPTION>
										<OPTION>Detencion de pago por sanción administrativa</OPTION>
										<OPTION>Otros</OPTION>
									</SELECT></p>  </td>
  <td width=84 bgcolor="#C9E0ED" style='width:63.0pt;border-top:none;border-left:none;border-bottom:
  solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;mso-border-top-alt:
  solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;mso-border-alt:
  solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal><strong><span lang=EN-US style='mso-ansi-language:EN-US'>1a Mzo/07<o:p></o:p>
  </span></strong></p>  </td>
  <td width=36 bgcolor="#C9E0ED" style='width:27.0pt;border-top:none;border-left:none;border-bottom:
  solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;mso-border-top-alt:
  solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;mso-border-alt:
  solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p align=right class=MsoNormal style='text-align:right'><strong><span lang=EN-US
  style='mso-ansi-language:EN-US'>16<o:p></o:p>
  </span></strong></p>  </td>
  <td width=192 style='width:45.0pt;border-top:none;border-left:none;border-bottom:
  solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;mso-border-top-alt:
  solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;mso-border-alt:
  solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal align=center style='text-align:center'><span style="mso-ansi-language:EN-US">
    <input type="text" name="textfield416" size="3">
  </span></p>  </td>
  <td width=84 style='width:63.0pt;border-top:none;border-left:none;border-bottom:
  solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;mso-border-top-alt:
  solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;mso-border-alt:
  solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal align=center style='text-align:center'><span lang=EN-US
  style='mso-ansi-language:EN-US'>
    <input type="text" name="textfield417" size="3">
    <o:p></o:p></span></p>  </td>
  <td width=360 style='width:36.0pt;border-top:none;border-left:none;border-bottom:
  solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;mso-border-top-alt:
  solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;mso-border-alt:
  solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal align=center style='text-align:center'><span style="mso-ansi-language:EN-US">
    <input type="text" name="textfield418" size="3">
  </span></p>  </td>
  <td width=312 style='width:234.0pt;border-top:none;border-left:none;
  border-bottom:solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;
  mso-border-top-alt:solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;
  mso-border-alt:solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal align=center style='text-align:center'><span class=SpellE><SELECT size="1" name="opcion">
										<OPTION>Baja</OPTION>
										<OPTION>Licencia</OPTION>
										<OPTION>Cambio categoría</OPTION>
										<OPTION>Alta</OPTION>
										<OPTION>Incapacidad Médica</OPTION>
										<OPTION>Reanudación</OPTION>
										<OPTION>Detencion de pago por sanción administrativa</OPTION>
										<OPTION>Otros</OPTION>
									</SELECT></p>  </td>
 </tr>
 <tr style='mso-yfti-irow:8;height:19.85pt'>
  <td width=1284 bordercolor="#0089CF" bgcolor="#C9E0ED" style='width:72.0pt;border:solid windowtext 1.0pt;border-top:
  none;mso-border-top-alt:solid windowtext .5pt;mso-border-alt:solid windowtext .5pt;
  padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal><strong>2a Sep/06</strong></p>  </td>
  <td width=36 bordercolor="#0089CF" bgcolor="#C9E0ED" style='width:27.0pt;border-top:none;border-left:none;border-bottom:
  solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;mso-border-top-alt:
  solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;mso-border-alt:
  solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p align=right class=MsoNormal style='text-align:right'><strong><span lang=EN-US
  style='mso-ansi-language:EN-US'>5<o:p></o:p>
  </span></strong></p>  </td>
  <td width=204 style='width:45.0pt;border-top:none;border-left:none;border-bottom:
  solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;mso-border-top-alt:
  solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;mso-border-alt:
  solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal align=center style='text-align:center'><span style="mso-ansi-language:EN-US">
    <input type="text" name="textfield15" size="3">
  </span></p>  </td>
  <td width=84 style='width:63.0pt;border-top:none;border-left:none;border-bottom:
  solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;mso-border-top-alt:
  solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;mso-border-alt:
  solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal align=center style='text-align:center'><span style="mso-ansi-language:EN-US">
    <input type="text" name="textfield14" size="3">
  </span></p>  </td>
  <td width=60 style='width:45.0pt;border-top:none;border-left:none;border-bottom:
  solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;mso-border-top-alt:
  solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;mso-border-alt:
  solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal align=center style='text-align:center'><span style="mso-ansi-language:EN-US">
    <input type="text" name="textfield13" size="3">
  </span></p>  </td>
  <td width=324 style='width:243.0pt;border-top:none;border-left:none;
  border-bottom:solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;
  mso-border-top-alt:solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;
  mso-border-alt:solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal align=center style='text-align:center'><span class=SpellE><SELECT size="1" name="opcion">
										<OPTION>Baja</OPTION>
										<OPTION>Licencia</OPTION>
										<OPTION>Cambio categoría</OPTION>
										<OPTION>Alta</OPTION>
										<OPTION>Incapacidad Médica</OPTION>
										<OPTION>Reanudación</OPTION>
										<OPTION>Detencion de pago por sanción administrativa</OPTION>
										<OPTION>Otros</OPTION>
									</SELECT></p>  </td>
  <td width=84 bgcolor="#C9E0ED" style='width:63.0pt;border-top:none;border-left:none;border-bottom:
  solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;mso-border-top-alt:
  solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;mso-border-alt:
  solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal><strong><span lang=EN-US style='mso-ansi-language:EN-US'>2a Mzo/07</span></strong></p>  </td>
  <td width=36 bgcolor="#C9E0ED" style='width:27.0pt;border-top:none;border-left:none;border-bottom:
  solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;mso-border-top-alt:
  solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;mso-border-alt:
  solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p align=right class=MsoNormal style='text-align:right'><strong>17</strong></p>  </td>
  <td width=192 valign=top style='width:45.0pt;border-top:none;border-left:none;
  border-bottom:solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;
  mso-border-top-alt:solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;
  mso-border-alt:solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal align=center style='text-align:center'><o:p></o:p>
    <span style="mso-ansi-language:EN-US">
    <input type="text" name="textfield419" size="3">
    </span></p>  </td>
  <td width=84 valign=top style='width:63.0pt;border-top:none;border-left:none;
  border-bottom:solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;
  mso-border-top-alt:solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;
  mso-border-alt:solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal align=center style='text-align:center'><o:p></o:p>
    <span style="mso-ansi-language:EN-US">
    <input type="text" name="textfield4110" size="3">
    </span></p>  </td>
  <td width=360 valign=top style='width:36.0pt;border-top:none;border-left:none;
  border-bottom:solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;
  mso-border-top-alt:solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;
  mso-border-alt:solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal align=center style='text-align:center'><o:p></o:p>
    <span style="mso-ansi-language:EN-US">
    <input type="text" name="textfield4111" size="3">
    </span></p>  </td>
  <td width=312 style='width:234.0pt;border-top:none;border-left:none;
  border-bottom:solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;
  mso-border-top-alt:solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;
  mso-border-alt:solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal align=center style='text-align:center'><span class=SpellE><SELECT size="1" name="opcion">
										<OPTION>Baja</OPTION>
										<OPTION>Licencia</OPTION>
										<OPTION>Cambio categoría</OPTION>
										<OPTION>Alta</OPTION>
										<OPTION>Incapacidad Médica</OPTION>
										<OPTION>Reanudación</OPTION>
										<OPTION>Detencion de pago por sanción administrativa</OPTION>
										<OPTION>Otros</OPTION>
									</SELECT></p>  </td>
 </tr>
 <tr style='mso-yfti-irow:9;height:19.85pt'>
  <td width=1284 bordercolor="#0089CF" bgcolor="#C9E0ED" style='width:72.0pt;border:solid windowtext 1.0pt;border-top:
  none;mso-border-top-alt:solid windowtext .5pt;mso-border-alt:solid windowtext .5pt;
  padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal><strong>3a Sep/06</strong></p>  </td>
  <td width=36 bordercolor="#0089CF" bgcolor="#C9E0ED" style='width:27.0pt;border-top:none;border-left:none;border-bottom:
  solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;mso-border-top-alt:
  solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;mso-border-alt:
  solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p align=right class=MsoNormal style='text-align:right'><strong><span lang=EN-US
  style='mso-ansi-language:EN-US'><o:p>&nbsp;</o:p>
  </span></strong></p>  </td>
  <td width=204 colspan=3 style='width:153.0pt;border-top:none;border-left:
  none;border-bottom:solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;
  mso-border-top-alt:solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;
  mso-border-alt:solid windowtext .5pt;background:#E6E6E6;padding:0cm 5.4pt 0cm 5.4pt;
  height:19.85pt BGCOLOR="#0089CF"'>
  <p align=center class=MsoNormal style='text-align:center'><strong>Sin aportación</strong></p>  </td>
  <td width=324 style='width:243.0pt;border-top:none;border-left:none;
  border-bottom:solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;
  mso-border-top-alt:solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;
  mso-border-alt:solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal align=center style='text-align:center'><span class=SpellE><SELECT size="1" name="opcion">
										<OPTION>Baja</OPTION>
										<OPTION>Licencia</OPTION>
										<OPTION>Cambio categoría</OPTION>
										<OPTION>Alta</OPTION>
										<OPTION>Incapacidad Médica</OPTION>
										<OPTION>Reanudación</OPTION>
										<OPTION>Detencion de pago por sanción administrativa</OPTION>
										<OPTION>Otros</OPTION>
									</SELECT></p>  </td>
  <td width=84 bgcolor="#C9E0ED" style='width:63.0pt;border-top:none;border-left:none;border-bottom:
  solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;mso-border-top-alt:
  solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;mso-border-alt:
  solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal><strong><span lang=EN-US style='mso-ansi-language:EN-US'>3a Mzo/07</span></strong></p>  </td>
  <td width=36 bgcolor="#C9E0ED" style='width:27.0pt;border-top:none;border-left:none;border-bottom:
  solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;mso-border-top-alt:
  solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;mso-border-alt:
  solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p align=right class=MsoNormal style='text-align:right'><strong>
    <o:p>&nbsp;</o:p>
  </strong></p>  </td>
  <td width=192 colspan=3 style='width:144.0pt;border-top:none;border-left:
  none;border-bottom:solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;
  mso-border-top-alt:solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;
  mso-border-alt:solid windowtext .5pt;background:#E6E6E6;padding:0cm 5.4pt 0cm 5.4pt;
  height:19.85pt'>
  <p align=center class=MsoNormal style='text-align:center'><strong>Sin aportación</strong></p>  </td>
  <td width=312 style='width:234.0pt;border-top:none;border-left:none;
  border-bottom:solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;
  mso-border-top-alt:solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;
  mso-border-alt:solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal align=center style='text-align:center'><span class=SpellE><SELECT size="1" name="opcion">
										<OPTION>Baja</OPTION>
										<OPTION>Licencia</OPTION>
										<OPTION>Cambio categoría</OPTION>
										<OPTION>Alta</OPTION>
										<OPTION>Incapacidad Médica</OPTION>
										<OPTION>Reanudación</OPTION>
										<OPTION>Detencion de pago por sanción administrativa</OPTION>
										<OPTION>Otros</OPTION>
									</SELECT></p>  </td>
 </tr>
 <tr style='mso-yfti-irow:10;height:19.85pt'>
  <td width=1284 bordercolor="#0089CF" bgcolor="#C9E0ED" style='width:72.0pt;border:solid windowtext 1.0pt;border-top:
  none;mso-border-top-alt:solid windowtext .5pt;mso-border-alt:solid windowtext .5pt;
  padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal><strong>1a Oct/06</strong></p>  </td>
  <td width=36 bordercolor="#0089CF" bgcolor="#C9E0ED" style='width:27.0pt;border-top:none;border-left:none;border-bottom:
  solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;mso-border-top-alt:
  solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;mso-border-alt:
  solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p align=right class=MsoNormal style='text-align:right'><strong><span lang=EN-US
  style='mso-ansi-language:EN-US'>6<o:p></o:p>
  </span></strong></p>  </td>
  <td width=204 style='width:45.0pt;border-top:none;border-left:none;border-bottom:
  solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;mso-border-top-alt:
  solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;mso-border-alt:
  solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal align=center style='text-align:center'><span style="mso-ansi-language:EN-US">
    <input type="text" name="textfield16" size="3">
  </span></p>  </td>
  <td width=84 style='width:63.0pt;border-top:none;border-left:none;border-bottom:
  solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;mso-border-top-alt:
  solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;mso-border-alt:
  solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal align=center style='text-align:center'><span style="mso-ansi-language:EN-US">
    <input type="text" name="textfield17" size="3">
  </span></p>  </td>
  <td width=60 style='width:45.0pt;border-top:none;border-left:none;border-bottom:
  solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;mso-border-top-alt:
  solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;mso-border-alt:
  solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal align=center style='text-align:center'><span style="mso-ansi-language:EN-US">
    <input type="text" name="textfield18" size="3">
  </span></p>  </td>
  <td width=324 style='width:243.0pt;border-top:none;border-left:none;
  border-bottom:solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;
  mso-border-top-alt:solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;
  mso-border-alt:solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal align=center style='text-align:center'><span class=SpellE><SELECT size="1" name="opcion">
										<OPTION>Baja</OPTION>
										<OPTION>Licencia</OPTION>
										<OPTION>Cambio categoría</OPTION>
										<OPTION>Alta</OPTION>
										<OPTION>Incapacidad Médica</OPTION>
										<OPTION>Reanudación</OPTION>
										<OPTION>Detencion de pago por sanción administrativa</OPTION>
										<OPTION>Otros</OPTION>
									</SELECT></p>  </td>
  <td width=84 bgcolor="#C9E0ED" style='width:63.0pt;border-top:none;border-left:none;border-bottom:
  solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;mso-border-top-alt:
  solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;mso-border-alt:
  solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal><strong><span lang=EN-US style='mso-ansi-language:EN-US'>1a Abr/07</span></strong></p>  </td>
  <td width=36 bgcolor="#C9E0ED" style='width:27.0pt;border-top:none;border-left:none;border-bottom:
  solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;mso-border-top-alt:
  solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;mso-border-alt:
  solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p align=right class=MsoNormal style='text-align:right'><strong>18</strong></p>  </td>
  <td width=192 valign=top style='width:45.0pt;border-top:none;border-left:none;
  border-bottom:solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;
  mso-border-top-alt:solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;
  mso-border-alt:solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal align=center style='text-align:center'><o:p></o:p>
    <span style="mso-ansi-language:EN-US">
    <input type="text" name="textfield4192" size="3">
    </span></p>  </td>
  <td width=84 valign=top style='width:63.0pt;border-top:none;border-left:none;
  border-bottom:solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;
  mso-border-top-alt:solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;
  mso-border-alt:solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal align=center style='text-align:center'><o:p></o:p>
    <span style="mso-ansi-language:EN-US">
    <input type="text" name="textfield4193" size="3">
    </span></p>  </td>
  <td width=360 valign=top style='width:36.0pt;border-top:none;border-left:none;
  border-bottom:solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;
  mso-border-top-alt:solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;
  mso-border-alt:solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal align=center style='text-align:center'><o:p></o:p>
    <span style="mso-ansi-language:EN-US">
    <input type="text" name="textfield4194" size="3">
    </span></p>  </td>
  <td width=312 style='width:234.0pt;border-top:none;border-left:none;
  border-bottom:solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;
  mso-border-top-alt:solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;
  mso-border-alt:solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal align=center style='text-align:center'><span class=SpellE><SELECT size="1" name="opcion">
										<OPTION>Baja</OPTION>
										<OPTION>Licencia</OPTION>
										<OPTION>Cambio categoría</OPTION>
										<OPTION>Alta</OPTION>
										<OPTION>Incapacidad Médica</OPTION>
										<OPTION>Reanudación</OPTION>
										<OPTION>Detencion de pago por sanción administrativa</OPTION>
										<OPTION>Otros</OPTION>
									</SELECT></p>  </td>
 </tr>
 <tr style='mso-yfti-irow:11;height:19.85pt'>
  <td width=1284 bordercolor="#0089CF" bgcolor="#C9E0ED" style='width:72.0pt;border:solid windowtext 1.0pt;border-top:
  none;mso-border-top-alt:solid windowtext .5pt;mso-border-alt:solid windowtext .5pt;
  padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal><strong>2a Oct/06</strong></p>  </td>
  <td width=36 bordercolor="#0089CF" bgcolor="#C9E0ED" style='width:27.0pt;border-top:none;border-left:none;border-bottom:
  solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;mso-border-top-alt:
  solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;mso-border-alt:
  solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p align=right class=MsoNormal style='text-align:right'><strong><span lang=EN-US
  style='mso-ansi-language:EN-US'>7<o:p></o:p>
  </span></strong></p>  </td>
  <td width=204 style='width:45.0pt;border-top:none;border-left:none;border-bottom:
  solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;mso-border-top-alt:
  solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;mso-border-alt:
  solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal align=center style='text-align:center'><span style="mso-ansi-language:EN-US">
    <input type="text" name="textfield21" size="3">
  </span></p>  </td>
  <td width=84 style='width:63.0pt;border-top:none;border-left:none;border-bottom:
  solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;mso-border-top-alt:
  solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;mso-border-alt:
  solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal align=center style='text-align:center'><span style="mso-ansi-language:EN-US">
    <input type="text" name="textfield20" size="3">
  </span></p>  </td>
  <td width=60 style='width:45.0pt;border-top:none;border-left:none;border-bottom:
  solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;mso-border-top-alt:
  solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;mso-border-alt:
  solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal align=center style='text-align:center'><span style="mso-ansi-language:EN-US">
    <input type="text" name="textfield19" size="3">
  </span></p>  </td>
  <td width=324 style='width:243.0pt;border-top:none;border-left:none;
  border-bottom:solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;
  mso-border-top-alt:solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;
  mso-border-alt:solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal align=center style='text-align:center'><span class=SpellE><SELECT size="1" name="opcion">
										<OPTION>Baja</OPTION>
										<OPTION>Licencia</OPTION>
										<OPTION>Cambio categoría</OPTION>
										<OPTION>Alta</OPTION>
										<OPTION>Incapacidad Médica</OPTION>
										<OPTION>Reanudación</OPTION>
										<OPTION>Detencion de pago por sanción administrativa</OPTION>
										<OPTION>Otros</OPTION>
									</SELECT></p>  </td>
  <td width=84 bgcolor="#C9E0ED" style='width:63.0pt;border-top:none;border-left:none;border-bottom:
  solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;mso-border-top-alt:
  solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;mso-border-alt:
  solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal><strong><span lang=EN-US style='mso-ansi-language:EN-US'>2a Abr/07</span></strong></p>  </td>
  <td width=36 bgcolor="#C9E0ED" style='width:27.0pt;border-top:none;border-left:none;border-bottom:
  solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;mso-border-top-alt:
  solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;mso-border-alt:
  solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p align=right class=MsoNormal style='text-align:right'><strong>19</strong></p>  </td>
  <td width=192 valign=top style='width:45.0pt;border-top:none;border-left:none;
  border-bottom:solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;
  mso-border-top-alt:solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;
  mso-border-alt:solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal align=center style='text-align:center'>
    <o:p></o:p>
    <span style="mso-ansi-language:EN-US">
    <input type="text" name="textfield4195" size="3">
    </span></p>  </td>
  <td width=84 valign=top style='width:63.0pt;border-top:none;border-left:none;
  border-bottom:solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;
  mso-border-top-alt:solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;
  mso-border-alt:solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal align=center style='text-align:center'><o:p></o:p>
    <span style="mso-ansi-language:EN-US">
    <input type="text" name="textfield4196" size="3">
    </span></p>  </td>
  <td width=360 valign=top style='width:36.0pt;border-top:none;border-left:none;
  border-bottom:solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;
  mso-border-top-alt:solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;
  mso-border-alt:solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal align=center style='text-align:center'><o:p></o:p>
    <span style="mso-ansi-language:EN-US">
    <input type="text" name="textfield4197" size="3">
    </span></p>  </td>
  <td width=312 style='width:234.0pt;border-top:none;border-left:none;
  border-bottom:solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;
  mso-border-top-alt:solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;
  mso-border-alt:solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal align=center style='text-align:center'><span class=SpellE><SELECT size="1" name="opcion">
										<OPTION>Baja</OPTION>
										<OPTION>Licencia</OPTION>
										<OPTION>Cambio categoría</OPTION>
										<OPTION>Alta</OPTION>
										<OPTION>Incapacidad Médica</OPTION>
										<OPTION>Reanudación</OPTION>
										<OPTION>Detencion de pago por sanción administrativa</OPTION>
										<OPTION>Otros</OPTION>
									</SELECT></p>  </td>
 </tr>
 <tr style='mso-yfti-irow:12;height:19.85pt'>
  <td width=1284 bordercolor="#0089CF" bgcolor="#C9E0ED" style='width:72.0pt;border:solid windowtext 1.0pt;border-top:
  none;mso-border-top-alt:solid windowtext .5pt;mso-border-alt:solid windowtext .5pt;
  padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal><strong>1a Nov/06</strong></p>  </td>
  <td width=36 bordercolor="#0089CF" bgcolor="#C9E0ED" style='width:27.0pt;border-top:none;border-left:none;border-bottom:
  solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;mso-border-top-alt:
  solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;mso-border-alt:
  solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p align=right class=MsoNormal style='text-align:right'><strong><span lang=EN-US
  style='mso-ansi-language:EN-US'>8<o:p></o:p>
  </span></strong></p>  </td>
  <td width=204 style='width:45.0pt;border-top:none;border-left:none;border-bottom:
  solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;mso-border-top-alt:
  solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;mso-border-alt:
  solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal align=center style='text-align:center'><span style="mso-ansi-language:EN-US">
    <input type="text" name="textfield22" size="3">
  </span></p>  </td>
  <td width=84 style='width:63.0pt;border-top:none;border-left:none;border-bottom:
  solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;mso-border-top-alt:
  solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;mso-border-alt:
  solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal align=center style='text-align:center'><span style="mso-ansi-language:EN-US">
    <input type="text" name="textfield23" size="3">
  </span></p>  </td>
  <td width=60 style='width:45.0pt;border-top:none;border-left:none;border-bottom:
  solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;mso-border-top-alt:
  solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;mso-border-alt:
  solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal align=center style='text-align:center'><span style="mso-ansi-language:EN-US">
    <input type="text" name="textfield24" size="3">
  </span></p>  </td>
  <td width=324 style='width:243.0pt;border-top:none;border-left:none;
  border-bottom:solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;
  mso-border-top-alt:solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;
  mso-border-alt:solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal align=center style='text-align:center'><span class=SpellE><SELECT size="1" name="opcion">
										<OPTION>Baja</OPTION>
										<OPTION>Licencia</OPTION>
										<OPTION>Cambio categoría</OPTION>
										<OPTION>Alta</OPTION>
										<OPTION>Incapacidad Médica</OPTION>
										<OPTION>Reanudación</OPTION>
										<OPTION>Detencion de pago por sanción administrativa</OPTION>
										<OPTION>Otros</OPTION>
									</SELECT></p>  </td>
  <td width=84 bgcolor="#C9E0ED" style='width:63.0pt;border-top:none;border-left:none;border-bottom:
  solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;mso-border-top-alt:
  solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;mso-border-alt:
  solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal><strong><span lang=EN-US style='mso-ansi-language:EN-US'>1a May/07</span></strong></p>  </td>
  <td width=36 bgcolor="#C9E0ED" style='width:27.0pt;border-top:none;border-left:none;border-bottom:
  solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;mso-border-top-alt:
  solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;mso-border-alt:
  solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p align=right class=MsoNormal style='text-align:right'><strong>20</strong></p>  </td>
  <td width=192 valign=top style='width:45.0pt;border-top:none;border-left:none;
  border-bottom:solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;
  mso-border-top-alt:solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;
  mso-border-alt:solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal align=center style='text-align:center'><o:p></o:p>
    <span style="mso-ansi-language:EN-US">
    <input type="text" name="textfield4198" size="3">
    </span></p>  </td>
  <td width=84 valign=top style='width:63.0pt;border-top:none;border-left:none;
  border-bottom:solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;
  mso-border-top-alt:solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;
  mso-border-alt:solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal align=center style='text-align:center'><o:p></o:p>
    <span style="mso-ansi-language:EN-US">
    <input type="text" name="textfield4199" size="3">
    </span></p>  </td>
  <td width=360 valign=top style='width:36.0pt;border-top:none;border-left:none;
  border-bottom:solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;
  mso-border-top-alt:solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;
  mso-border-alt:solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal align=center style='text-align:center'><o:p></o:p>
    <span style="mso-ansi-language:EN-US">
    <input type="text" name="textfield41910" size="3">
    </span></p>  </td>
  <td width=312 style='width:234.0pt;border-top:none;border-left:none;
  border-bottom:solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;
  mso-border-top-alt:solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;
  mso-border-alt:solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal align=center style='text-align:center'><span class=SpellE><SELECT size="1" name="opcion">
										<OPTION>Baja</OPTION>
										<OPTION>Licencia</OPTION>
										<OPTION>Cambio categoría</OPTION>
										<OPTION>Alta</OPTION>
										<OPTION>Incapacidad Médica</OPTION>
										<OPTION>Reanudación</OPTION>
										<OPTION>Detencion de pago por sanción administrativa</OPTION>
										<OPTION>Otros</OPTION>
									</SELECT></p>  </td>
 </tr>
 <tr style='mso-yfti-irow:13;height:19.85pt'>
  <td width=1284 bordercolor="#0089CF" bgcolor="#C9E0ED" style='width:72.0pt;border:solid windowtext 1.0pt;border-top:
  none;mso-border-top-alt:solid windowtext .5pt;mso-border-alt:solid windowtext .5pt;
  padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal><strong>2a Nov/06</strong></p>  </td>
  <td width=36 bordercolor="#0089CF" bgcolor="#C9E0ED" style='width:27.0pt;border-top:none;border-left:none;border-bottom:
  solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;mso-border-top-alt:
  solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;mso-border-alt:
  solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p align=right class=MsoNormal style='text-align:right'><strong><span lang=EN-US
  style='mso-ansi-language:EN-US'>9<o:p></o:p>
  </span></strong></p>  </td>
  <td width=204 style='width:45.0pt;border-top:none;border-left:none;border-bottom:
  solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;mso-border-top-alt:
  solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;mso-border-alt:
  solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal align=center style='text-align:center'><span style="mso-ansi-language:EN-US">
    <input type="text" name="textfield27" size="3">
  </span></p>  </td>
  <td width=84 style='width:63.0pt;border-top:none;border-left:none;border-bottom:
  solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;mso-border-top-alt:
  solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;mso-border-alt:
  solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal align=center style='text-align:center'><span style="mso-ansi-language:EN-US">
    <input type="text" name="textfield26" size="3">
  </span></p>  </td>
  <td width=60 style='width:45.0pt;border-top:none;border-left:none;border-bottom:
  solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;mso-border-top-alt:
  solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;mso-border-alt:
  solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal align=center style='text-align:center'><span style="mso-ansi-language:EN-US">
    <input type="text" name="textfield25" size="3">
  </span></p>  </td>
  <td width=324 style='width:243.0pt;border-top:none;border-left:none;
  border-bottom:solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;
  mso-border-top-alt:solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;
  mso-border-alt:solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal align=center style='text-align:center'><span class=SpellE><SELECT size="1" name="opcion">
										<OPTION>Baja</OPTION>
										<OPTION>Licencia</OPTION>
										<OPTION>Cambio categoría</OPTION>
										<OPTION>Alta</OPTION>
										<OPTION>Incapacidad Médica</OPTION>
										<OPTION>Reanudación</OPTION>
										<OPTION>Detencion de pago por sanción administrativa</OPTION>
										<OPTION>Otros</OPTION>
									</SELECT></p>  </td>
  <td width=84 bgcolor="#C9E0ED" style='width:63.0pt;border-top:none;border-left:none;border-bottom:
  solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;mso-border-top-alt:
  solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;mso-border-alt:
  solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal><strong><span lang=EN-US style='mso-ansi-language:EN-US'>2a May/07</span></strong></p>  </td>
  <td width=36 bgcolor="#C9E0ED" style='width:27.0pt;border-top:none;border-left:none;border-bottom:
  solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;mso-border-top-alt:
  solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;mso-border-alt:
  solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p align=right class=MsoNormal style='text-align:right'><strong>21</strong></p>  </td>
  <td width=192 valign=top style='width:45.0pt;border-top:none;border-left:none;
  border-bottom:solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;
  mso-border-top-alt:solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;
  mso-border-alt:solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal align=center style='text-align:center'><o:p></o:p>
    <span style="mso-ansi-language:EN-US">
    <input type="text" name="textfield41913" size="3">
    </span></p>  </td>
  <td width=84 valign=top style='width:63.0pt;border-top:none;border-left:none;
  border-bottom:solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;
  mso-border-top-alt:solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;
  mso-border-alt:solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal align=center style='text-align:center'><o:p></o:p>
    <span style="mso-ansi-language:EN-US">
    <input type="text" name="textfield41912" size="3">
    </span></p>  </td>
  <td width=360 valign=top style='width:36.0pt;border-top:none;border-left:none;
  border-bottom:solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;
  mso-border-top-alt:solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;
  mso-border-alt:solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal align=center style='text-align:center'><o:p></o:p>
    <span style="mso-ansi-language:EN-US">
    <input type="text" name="textfield41911" size="3">
    </span></p>  </td>
  <td width=312 style='width:234.0pt;border-top:none;border-left:none;
  border-bottom:solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;
  mso-border-top-alt:solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;
  mso-border-alt:solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal align=center style='text-align:center'><span class=SpellE><SELECT size="1" name="opcion">
										<OPTION>Baja</OPTION>
										<OPTION>Licencia</OPTION>
										<OPTION>Cambio categoría</OPTION>
										<OPTION>Alta</OPTION>
										<OPTION>Incapacidad Médica</OPTION>
										<OPTION>Reanudación</OPTION>
										<OPTION>Detencion de pago por sanción administrativa</OPTION>
										<OPTION>Otros</OPTION>
									</SELECT></p>  </td>
 </tr>
 <tr style='mso-yfti-irow:14;height:19.85pt'>
  <td width=1284 bordercolor="#0089CF" bgcolor="#C9E0ED" style='width:72.0pt;border:solid windowtext 1.0pt;border-top:
  none;mso-border-top-alt:solid windowtext .5pt;mso-border-alt:solid windowtext .5pt;
  padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal><strong>1a Dic/06</strong></p>  </td>
  <td width=36 bordercolor="#0089CF" bgcolor="#C9E0ED" style='width:27.0pt;border-top:none;border-left:none;border-bottom:
  solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;mso-border-top-alt:
  solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;mso-border-alt:
  solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p align=right class=MsoNormal style='text-align:right'><strong><span lang=EN-US
  style='mso-ansi-language:EN-US'>10<o:p></o:p>
  </span></strong></p>  </td>
  <td width=204 style='width:45.0pt;border-top:none;border-left:none;border-bottom:
  solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;mso-border-top-alt:
  solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;mso-border-alt:
  solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal align=center style='text-align:center'><span style="mso-ansi-language:EN-US">
    <input type="text" name="textfield28" size="3">
  </span></p>  </td>
  <td width=84 style='width:63.0pt;border-top:none;border-left:none;border-bottom:
  solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;mso-border-top-alt:
  solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;mso-border-alt:
  solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal align=center style='text-align:center'><span style="mso-ansi-language:EN-US">
    <input type="text" name="textfield29" size="3">
  </span></p>  </td>
  <td width=60 style='width:45.0pt;border-top:none;border-left:none;border-bottom:
  solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;mso-border-top-alt:
  solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;mso-border-alt:
  solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal align=center style='text-align:center'><span style="mso-ansi-language:EN-US">
    <input type="text" name="textfield30" size="3">
  </span></p>  </td>
  <td width=324 style='width:243.0pt;border-top:none;border-left:none;
  border-bottom:solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;
  mso-border-top-alt:solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;
  mso-border-alt:solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal align=center style='text-align:center'><span class=SpellE><SELECT size="1" name="opcion">
										<OPTION>Baja</OPTION>
										<OPTION>Licencia</OPTION>
										<OPTION>Cambio categoría</OPTION>
										<OPTION>Alta</OPTION>
										<OPTION>Incapacidad Médica</OPTION>
										<OPTION>Reanudación</OPTION>
										<OPTION>Detencion de pago por sanción administrativa</OPTION>
										<OPTION>Otros</OPTION>
									</SELECT></p>  </td>
  <td width=84 bgcolor="#C9E0ED" style='width:63.0pt;border-top:none;border-left:none;border-bottom:
  solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;mso-border-top-alt:
  solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;mso-border-alt:
  solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal><strong><span lang=EN-US style='mso-ansi-language:EN-US'>1a Jun/07</span></strong></p>  </td>
  <td width=36 bgcolor="#C9E0ED" style='width:27.0pt;border-top:none;border-left:none;border-bottom:
  solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;mso-border-top-alt:
  solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;mso-border-alt:
  solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p align=right class=MsoNormal style='text-align:right'><strong>22</strong></p>  </td>
  <td width=192 valign=top style='width:45.0pt;border-top:none;border-left:none;
  border-bottom:solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;
  mso-border-top-alt:solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;
  mso-border-alt:solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal align=center style='text-align:center'><o:p></o:p>
    <span style="mso-ansi-language:EN-US">
    <input type="text" name="textfield41914" size="3">
    </span></p>  </td>
  <td width=84 valign=top style='width:63.0pt;border-top:none;border-left:none;
  border-bottom:solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;
  mso-border-top-alt:solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;
  mso-border-alt:solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal align=center style='text-align:center'><o:p></o:p>
    <span style="mso-ansi-language:EN-US">
    <input type="text" name="textfield41915" size="3">
    </span></p>  </td>
  <td width=360 valign=top style='width:36.0pt;border-top:none;border-left:none;
  border-bottom:solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;
  mso-border-top-alt:solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;
  mso-border-alt:solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal align=center style='text-align:center'><o:p></o:p>
    <span style="mso-ansi-language:EN-US">
    <input type="text" name="textfield41916" size="3">
    </span></p>  </td>
  <td width=312 style='width:234.0pt;border-top:none;border-left:none;
  border-bottom:solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;
  mso-border-top-alt:solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;
  mso-border-alt:solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal align=center style='text-align:center'><span class=SpellE><SELECT size="1" name="opcion">
										<OPTION>Baja</OPTION>
										<OPTION>Licencia</OPTION>
										<OPTION>Cambio categoría</OPTION>
										<OPTION>Alta</OPTION>
										<OPTION>Incapacidad Médica</OPTION>
										<OPTION>Reanudación</OPTION>
										<OPTION>Detencion de pago por sanción administrativa</OPTION>
										<OPTION>Otros</OPTION>
									</SELECT></p>  </td>
 </tr>
 <tr style='mso-yfti-irow:15;height:19.85pt'>
  <td width=1284 bordercolor="#0089CF" bgcolor="#C9E0ED" style='width:72.0pt;border:solid windowtext 1.0pt;border-top:
  none;mso-border-top-alt:solid windowtext .5pt;mso-border-alt:solid windowtext .5pt;
  padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal><strong>2a Dic/06</strong></p>  </td>
  <td width=36 bordercolor="#0089CF" bgcolor="#C9E0ED" style='width:27.0pt;border-top:none;border-left:none;border-bottom:
  solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;mso-border-top-alt:
  solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;mso-border-alt:
  solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p align=right class=MsoNormal style='text-align:right'><strong><span lang=EN-US
  style='mso-ansi-language:EN-US'>11<o:p></o:p>
  </span></strong></p>  </td>
  <td width=204 style='width:45.0pt;border-top:none;border-left:none;border-bottom:
  solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;mso-border-top-alt:
  solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;mso-border-alt:
  solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal align=center style='text-align:center'><span style="mso-ansi-language:EN-US">
    <input type="text" name="textfield33" size="3">
  </span></p>  </td>
  <td width=84 style='width:63.0pt;border-top:none;border-left:none;border-bottom:
  solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;mso-border-top-alt:
  solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;mso-border-alt:
  solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal align=center style='text-align:center'><span style="mso-ansi-language:EN-US">
    <input type="text" name="textfield32" size="3">
  </span></p>  </td>
  <td width=60 style='width:45.0pt;border-top:none;border-left:none;border-bottom:
  solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;mso-border-top-alt:
  solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;mso-border-alt:
  solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal align=center style='text-align:center'><span style="mso-ansi-language:EN-US">
    <input type="text" name="textfield31" size="3">
  </span></p>  </td>
  <td width=324 style='width:243.0pt;border-top:none;border-left:none;
  border-bottom:solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;
  mso-border-top-alt:solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;
  mso-border-alt:solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal align=center style='text-align:center'><span class=SpellE><SELECT size="1" name="opcion">
										<OPTION>Baja</OPTION>
										<OPTION>Licencia</OPTION>
										<OPTION>Cambio categoría</OPTION>
										<OPTION>Alta</OPTION>
										<OPTION>Incapacidad Médica</OPTION>
										<OPTION>Reanudación</OPTION>
										<OPTION>Detencion de pago por sanción administrativa</OPTION>
										<OPTION>Otros</OPTION>
									</SELECT></p>  </td>
  <td width=84 bgcolor="#C9E0ED" style='width:63.0pt;border-top:none;border-left:none;border-bottom:
  solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;mso-border-top-alt:
  solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;mso-border-alt:
  solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal><strong><span lang=EN-US style='mso-ansi-language:EN-US'>2a Jun/07</span></strong></p>  </td>
  <td width=36 bgcolor="#C9E0ED" style='width:27.0pt;border-top:none;border-left:none;border-bottom:
  solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;mso-border-top-alt:
  solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;mso-border-alt:
  solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p align=right class=MsoNormal style='text-align:right'><strong>23</strong></p>  </td>
  <td width=192 valign=top style='width:45.0pt;border-top:none;border-left:none;
  border-bottom:solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;
  mso-border-top-alt:solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;
  mso-border-alt:solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal align=center style='text-align:center'><o:p></o:p>
    <span style="mso-ansi-language:EN-US">
    <input type="text" name="textfield41919" size="3">
    </span></p>  </td>
  <td width=84 valign=top style='width:63.0pt;border-top:none;border-left:none;
  border-bottom:solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;
  mso-border-top-alt:solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;
  mso-border-alt:solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal align=center style='text-align:center'><o:p></o:p>
    <span style="mso-ansi-language:EN-US">
    <input type="text" name="textfield41918" size="3">
    </span></p>  </td>
  <td width=360 valign=top style='width:36.0pt;border-top:none;border-left:none;
  border-bottom:solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;
  mso-border-top-alt:solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;
  mso-border-alt:solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal align=center style='text-align:center'><o:p></o:p>
    <span style="mso-ansi-language:EN-US">
    <input type="text" name="textfield41917" size="3">
    </span></p>  </td>
  <td width=312 style='width:234.0pt;border-top:none;border-left:none;
  border-bottom:solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;
  mso-border-top-alt:solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;
  mso-border-alt:solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal align=center style='text-align:center'><span class=SpellE><SELECT size="1" name="opcion">
										<OPTION>Baja</OPTION>
										<OPTION>Licencia</OPTION>
										<OPTION>Cambio categoría</OPTION>
										<OPTION>Alta</OPTION>
										<OPTION>Incapacidad Médica</OPTION>
										<OPTION>Reanudación</OPTION>
										<OPTION>Detencion de pago por sanción administrativa</OPTION>
										<OPTION>Otros</OPTION>
									</SELECT></p>  </td>
 </tr>
 <tr style='mso-yfti-irow:16;height:19.85pt'>
  <td width=1284 bordercolor="#0089CF" bgcolor="#C9E0ED" style='width:72.0pt;border:solid windowtext 1.0pt;border-top:
  none;mso-border-top-alt:solid windowtext .5pt;mso-border-alt:solid windowtext .5pt;
  padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal><strong>1a <span class=SpellE>Ene</span>/07</strong></p>  </td>
  <td width=36 bordercolor="#0089CF" bgcolor="#C9E0ED" style='width:27.0pt;border-top:none;border-left:none;border-bottom:
  solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;mso-border-top-alt:
  solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;mso-border-alt:
  solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p align=right class=MsoNormal style='text-align:right'><strong>12</strong></p>  </td>
  <td width=204 style='width:45.0pt;border-top:none;border-left:none;border-bottom:
  solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;mso-border-top-alt:
  solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;mso-border-alt:
  solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal align=center style='text-align:center'><span style="mso-ansi-language:EN-US">
    <input type="text" name="textfield34" size="3">
  </span></p>  </td>
  <td width=84 style='width:63.0pt;border-top:none;border-left:none;border-bottom:
  solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;mso-border-top-alt:
  solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;mso-border-alt:
  solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal align=center style='text-align:center'><span style="mso-ansi-language:EN-US">
    <input type="text" name="textfield35" size="3">
  </span></p>  </td>
  <td width=60 style='width:45.0pt;border-top:none;border-left:none;border-bottom:
  solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;mso-border-top-alt:
  solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;mso-border-alt:
  solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal align=center style='text-align:center'><span style="mso-ansi-language:EN-US">
    <input type="text" name="textfield36" size="3">
  </span></p>  </td>
  <td width=324 style='width:243.0pt;border-top:none;border-left:none;
  border-bottom:solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;
  mso-border-top-alt:solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;
  mso-border-alt:solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal align=center style='text-align:center'><span class=SpellE><SELECT size="1" name="opcion">
										<OPTION>Baja</OPTION>
										<OPTION>Licencia</OPTION>
										<OPTION>Cambio categoría</OPTION>
										<OPTION>Alta</OPTION>
										<OPTION>Incapacidad Médica</OPTION>
										<OPTION>Reanudación</OPTION>
										<OPTION>Detencion de pago por sanción administrativa</OPTION>
										<OPTION>Otros</OPTION>
									</SELECT></p>  </td>
  <td width=84 bgcolor="#C9E0ED" style='width:63.0pt;border-top:none;border-left:none;border-bottom:
  solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;mso-border-top-alt:
  solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;mso-border-alt:
  solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal><strong><span lang=EN-US style='mso-ansi-language:EN-US'>1a Jul/07</span></strong></p>  </td>
  <td width=36 bgcolor="#C9E0ED" style='width:27.0pt;border-top:none;border-left:none;border-bottom:
  solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;mso-border-top-alt:
  solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;mso-border-alt:
  solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p align=right class=MsoNormal style='text-align:right'><strong>24</strong></p>  </td>
  <td width=192 style='width:45.0pt;border-top:none;border-left:none;border-bottom:
  solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;mso-border-top-alt:
  solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;mso-border-alt:
  solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal align=center style='text-align:center'>
    <o:p></o:p>
    <span style="mso-ansi-language:EN-US">
    <input type="text" name="textfield41920" size="3">
    </span></p>  </td>
  <td width=84 style='width:63.0pt;border-top:none;border-left:none;border-bottom:
  solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;mso-border-top-alt:
  solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;mso-border-alt:
  solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal align=center style='text-align:center'><o:p></o:p>
    <span style="mso-ansi-language:EN-US">
    <input type="text" name="textfield41921" size="3">
    </span></p>  </td>
  <td width=360 style='width:36.0pt;border-top:none;border-left:none;border-bottom:
  solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;mso-border-top-alt:
  solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;mso-border-alt:
  solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal align=center style='text-align:center'><o:p></o:p>
    <span style="mso-ansi-language:EN-US">
    <input type="text" name="textfield41922" size="3">
    </span></p>  </td>
  <td width=312 style='width:234.0pt;border-top:none;border-left:none;
  border-bottom:solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;
  mso-border-top-alt:solid windowtext .5pt;mso-border-left-alt:solid windowtext .5pt;
  mso-border-alt:solid windowtext .5pt;padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal align=center style='text-align:center'><span class=SpellE><SELECT size="1" name="opcion">
										<OPTION>Baja</OPTION>
										<OPTION>Licencia</OPTION>
										<OPTION>Cambio categoría</OPTION>
										<OPTION>Alta</OPTION>
										<OPTION>Incapacidad Médica</OPTION>
										<OPTION>Reanudación</OPTION>
										<OPTION>Detencion de pago por sanción administrativa</OPTION>
										<OPTION>Otros</OPTION>
									</SELECT></p>  </td>
 </tr>
 <tr style='mso-yfti-irow:17;mso-yfti-lastrow:yes;height:19.85pt'>
  <td width=1284 colspan=12 align="left" valign=top style='width:963.0pt;border:solid windowtext 1.0pt;
  border-top:none;mso-border-top-alt:solid windowtext .5pt;mso-border-alt:solid windowtext .5pt;
  padding:0cm 5.4pt 0cm 5.4pt;height:19.85pt'>
  <p class=MsoNormal><span class=SpellE><strong>Observaciones</strong></span><span style='mso-ansi-language:
  EN-US' lang=EN-US><strong>:</strong></span><span lang=EN-US style='mso-ansi-language:
  EN-US'>
      <o:p></o:p></span>
    <textarea name="textfield42" cols="160" rows="0"></textarea>
  </p> </td>
 </tr>
</table>
<br>
<input type="image" src="../imagenes/botonActualizar.gif" onClick="submit" align="middle"/>
<br>&nbsp;<br>
