<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<%@ include file="connect.jsp" %>
<%@ page import="java.util.*"%>
<%@ page import="java.text.*"%>
<%@ page import="java.util.Date"%>
<%@ page import="java.sql.*"%>
<%@ page import="com.oreilly.servlet.*,java.lang.*,java.text.SimpleDateFormat,java.io.*,javax.servlet.*, javax.servlet.http.*" %>
<%@ page import ="java.util.*,java.security.Key,java.util.Random,javax.crypto.Cipher,javax.crypto.spec.SecretKeySpec"%>
<%@ page import="org.bouncycastle.util.encoders.Base64"%>
<%@ page import="java.util.Random,java.io.PrintStream, java.io.FileOutputStream, java.io.FileInputStream, java.security.DigestInputStream, java.math.BigInteger, java.security.MessageDigest, java.io.BufferedInputStream" %>
<html xmlns="http://www.w3.org/1999/xhtml"><head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
<title>Recommend on Friend</title>
<meta name="keywords" content="css templates, fortune website, CSS, HTML" />
<meta name="description" content="Fortune Template is a free css template from templatemo.com" />
<link href="templatemo_style.css" rel="stylesheet" type="text/css" />
<style type="text/css">
<!--
.style1 {font-size: 30px}
.style2 {
	font-size: 30px;
	font-family: "Times New Roman", Times, serif;
	color: #FFFFFF;
}
.style4 {font-size: 14px}
.style11 {color: #B9C322}
.style44 {
	font-family: "Times New Roman", Times, serif;
	color: #FF00FF;
	font-weight: bold;
	font-size: 14px;
}
.style53 {font-size: 12px}
.style57 {font-size: 21px}
.style58 {color: #FFCC00}
.style59 {color: #FF00FF; font-size: 14px; }
-->
</style>
</head>
<body>

<div id="templatemo_header_wrapper">
  <div id="templatemo_header_panel">
       
        <div class="style1" id="templatemo_tagline">
          <h2 class="style2">PersoNet Friend Recommendation System Based on Big Five Personality Traits and Hybrid Filtering</h2>
        </div>
  </div>
</div>

<div id="templatemo_banner_wrapper">
    <div id="templatemo_banner_panel">
    </div>
</div>

<div id="templatemo_menu_wrapper">
    <div id="templatemo_menu_panel">
        <ul>
            <li>

			<p align="justify"><a href="index.html">Home</a>
			<a href="UserLogin.jsp">End User </a>
			<a href="ServerLogin.jsp">Server</a></li>
            </p>
        </ul> 
  </div>
</div> <!-- end of menu -->

<div id="templatemo_content_wrapper">
<div id="templatemo_content_panel">

    <div class="content_panel_3col_section margin_right_60">

        <div class="header_01">
          <table width="557" height="35" border="0" cellpadding="2" cellspacing="2">
            <tr>
              <td width="549"><span class="style57">Recommend on Friend <span class="style58"><%=request.getParameter("who")%></span></span></td>
            </tr>
          </table>
        </div>
		<p>
		  <%
		try{
					String who = request.getParameter("who");
					String u_site = request.getParameter("u_site");%>
	  </p>
		<p>&nbsp;</p>
		<form action="friendrecommend1.jsp" method="post" id="form1">
            <div align="center" class="style53">
              <table width="428" border="0" align="center">
                <tr>
                  <td width="148" height="115"><div align="center" class="style59">About Him </div></td>
                  <td width="270"><label>
                    <textarea name="textarea" cols="40" rows="5"></textarea>
                  </label></td>
                </tr>

                <tr>
                  <td height="44"><div align="center" class="style59">Recommend To </div></td>
                  <td><select name="recommendto" >
                      <option>Select Friend</option>
                      <%


	int uid=0;
	String uuu=null,to_site=null;
	String uname1 = (String)application.getAttribute("uname");
	String usite = (String)application.getAttribute("usite");
	Statement stmt1=connection.createStatement();
	String strQuery1 = "select username,site from user where (username !='"+uname1+"' and site!='"+usite+"') and username !='"+who+"'";
	ResultSet rs1 = stmt1.executeQuery(strQuery1);
	while(rs1.next())
	{
		//uid = rs1.getInt(1);
		String username = rs1.getString(1);
		String tosite = rs1.getString(2);
		
		
		Statement stmt2=connection.createStatement();
		String strQuery2 = "select requestfrom,requestto,fromsite,tosite from frequest where ((((requestfrom ='"+uname1+"' and fromsite='"+usite+"') and (requestto='"+username+"' and  tosite='"+tosite+"')) ||((requestfrom ='"+username+"' and fromsite='"+tosite+"') and( requestto='"+uname1+"' and tosite='"+usite+"')))and status ='Accepted') ";
		ResultSet rs2 = stmt2.executeQuery(strQuery2);
		if(rs2.next())
		{
		
			if(rs2.getString(1).equals(uname1))
			{
				uuu = rs2.getString(2);
				to_site = rs2.getString(4);
			}
			else
			{
				uuu = rs2.getString(1);
				to_site = rs2.getString(3);
			}
%>
                      <option> <%=uuu%></option>
                      <%
		}
	}
%>
                  </select></td>
                </tr>
                <tr>
                  <td>&nbsp;</td>
                  <td><label><br/>
				  <input type="hidden" name="who" value="<%=who%>"/>
				  <input type="hidden" name="to_site" value="<%=to_site%>"/>
				  <input type="hidden" name="u_site" value="<%=u_site%>"/>
                    <input type="submit" name="Submit" value="Recommend" />
                    <%



}

catch(Exception e)
{
out.println(e.getMessage());
}
%>
                  </label></td>
                </tr>
              </table>
            </div>
      </form>
          <p>&nbsp;</p>
          <p align="right"><a href="U_MyFriends.jsp" class="style44">Back</a></p>
    
          <p align="justify"></p>
          <p align="justify">&nbsp;</p>
    </div>
    
    <div class="margin_bottom_20"></div>
</div> <!-- end of content panel -->
</div> <!-- end of content wrapper -->

<div id="templatemo_footer_wrapper">
<div id="templatemo_footer_panel"></div> 
</div> 
</body>
</html>