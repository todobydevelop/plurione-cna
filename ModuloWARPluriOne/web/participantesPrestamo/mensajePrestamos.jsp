<%
if(((String)parametrosA.get("131")).equals("Si")){
String msgPrestamos =  (String)parametrosA.get("130");
if(msgPrestamos  != null && msgPrestamos.length()>1){%>
<script type="text/javascript" src="../resources/tiny_mce/tiny_mce.js"></script>
<script type="text/javascript">
tinyMCE.init({
	mode : "textareas",
	theme : "advanced",
    theme_advanced_resizing : true,
    auto_resize: true,
    height: "100",
    content_css : "../resources/css/word.css",
    readonly : true
});
</script>
<CENTER>
<TABLE width="60%">
	<TR>
		<TD>
			<BR>
			<CENTER>
			<TABLE WIDTH="90%">
				<TR><TD CLASS="instruccion"><span class="TextGral" name="content" style="width: 100%"><%=msgPrestamos%></span></TD></TR>
			</TABLE>
			</CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</CENTER>
<%}}%>