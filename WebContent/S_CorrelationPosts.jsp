<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
<title>Correlation of Similar Posts..</title>
<meta name="keywords" content="css templates, fortune website, CSS, HTML" />
<meta name="description" content="Fortune Template is a free css template from templatemo.com" />
<link href="templatemo_style.css" rel="stylesheet" type="text/css" />
<style type="text/css">
<!--
.style1 {font-size: 30px}
.style2 {
	font-size: 30px;
	font-family: "Times New Roman", Times, serif;
}
.style4 {font-size: 14px}
.style31 {
	color: #FFFFFF;
	font-size: 25px;
}
.style22 {font-size: 16px; color: #FFFFFF; }
.style5 {color: #66CCFF;
	font-size: 21px;
	font-weight: bold;
}
.style54 {color: #009900}
.style39 {	color: #9900FF;
	font-weight: bold;
	font-size: 14px;
}
.style56 {color: #FF00FF; font-size: 14px; }
.style58 {color: #FF00FF; font-size: 14px; font-weight: bold; }
.style62 {font-size: 14px; color: #00CC00; }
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

			<p align="right"><a href="index.html">Home</a>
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
      <table width="578" height="47" border="0" align="center" cellpadding="2" cellspacing="2">
        <tr>
          <td width="570" height="40"><div align="left"><span class="style31">View Similar  Posts Details..</span></div></td>
        </tr>
      </table>
    </div>
    <table width="538" border="1" align="center"  cellpadding="0" cellspacing="0"  ">
      <tr>
        <td  width="49"  valign="middle" height="34" style="color: #2c83b0;"><div align="center" class="style58">Si No. </div></td>
        <td  width="146" valign="middle" height="34" style="color: #2c83b0;"><div align="center" class="style4 style56 style5"><strong>Post Image</strong></div></td>
        <td  width="125" valign="middle" style="color: #2c83b0;"><div align="center" class="style58">Post Name</div></td>
		 <td  width="115" valign="middle" style="color: #2c83b0;"><div align="center" class="style58">Posts Site</div></td>
        <td  width="91" valign="middle" height="34" style="color: #2c83b0;">&nbsp;</td>
      </tr>
      <%@ include file="connect.jsp" %>
      <%@ page import="java.io.*"%>
      <%@ page import="java.util.*" %>
      <%@ page import="java.util.Date" %>
      <%@ page import="com.oreilly.servlet.*"%>
      <%@ page import ="java.text.SimpleDateFormat" %>
      <%@ page import ="javax.crypto.Cipher" %>
      <%@ page import ="org.bouncycastle.util.encoders.Base64" %>
      <%@ page import ="javax.crypto.spec.SecretKeySpec" %>
      <%@ page import ="java.security.KeyPairGenerator,java.security.KeyPair,java.security.Key" %>
      <%
					  			
								String keys = "ef50a0ef2c3e3a5f";
								byte[] keyValue = keys.getBytes();
								Key key = new SecretKeySpec(keyValue,"AES");
								Cipher c = Cipher.getInstance("AES");
								c.init(Cipher.ENCRYPT_MODE,key);
								String keyy = String.valueOf(keyValue);
								
							
								
						String s1,s2,s3,s4="",s5,s6,s7;
						int i=0,j=1,k=0;
						try 
						{
						   	String query="select distinct(title),site,id,user from posts  order by title"; 
						   	Statement st=connection.createStatement();
						   	ResultSet rs=st.executeQuery(query);
					   		while ( rs.next() )
					   		{
								String there="no";
								k=rs.getInt(3);
								s1=rs.getString(1);
								s2=rs.getString(2);
								s3=rs.getString(4);									
								
									String query1="select * from posts where title='"+s1+"' and site!='"+s2+"'"; 
									Statement st1=connection.createStatement();
									ResultSet rs1=st1.executeQuery(query1);
									if ( rs1.next() )
									{
										
									
									String decryptedTitle = new String(Base64.decode(s1.getBytes()));
									
										%>
	    <tr>
		  <td height="0" align="center"  valign="middle"><div align="center" class="style22 style5 style37 style54"> <span class="style62">
										<%out.println(j);%>
		  </span></div></td>
									<td width="146" rowspan="1" align="center" valign="middle" ><div class="style22 style5 style37 style54" style="margin:10px 13px 10px 13px;" >
										<input  name="image" type="image" src="images2.jsp?imgname=<%=s1%>&amp;site=<%=s2%>" style="width:120px; height:120px;" />
		  </div></td>
		  <td align="center"  valign="middle"><div align="center" class="style5 style37 style62 style4">
									  <%out.println(decryptedTitle);%>
		  </div></td>
									<td align="center"  valign="middle"><div align="center" class="style5 style37 style62 style4">
									  <%out.println(s2);%>
									</div></td>
		  <td height="0" align="center"  valign="middle"><form id="form1" name="form1" method="post" action="S_PostDetails.jsp">
			  <label>
										<input type="hidden" value="<%=s1%>" name="enc_title"/>
										<input type="hidden" value="<%=s2%>" name="site_title"/>
										<input type="hidden" value="<%=decryptedTitle%>" name="decryptedTitle"/>
										<input type="submit" name="Submit" value="View Details" />
			  </label>
		  </form></td>
								  </tr>
	    <%
									j+=1;}
									
								
	
						}
						
					
				
						connection.close();
					}
					catch(Exception e)
					{
						out.println(e.getMessage());
					}
					%>
      <tr>
        <td  valign="baseline" height="0">&nbsp;</td>
        <td  valign="baseline" height="0">&nbsp;</td>
        <td  valign="baseline">&nbsp;</td>
        <td  valign="baseline" height="0">&nbsp;</td>
      </tr>
    </table>
    <p>&nbsp;</p>
    <p align="justify"><a href="ServerMain.jsp" class="style39">Back</a></p>
  </div>
  <div class="content_panel_3col_section margin_right_60">
        <div class="header_01">
          <div align="justify"></div>
        </div>
        <p align="justify">&nbsp;</p>
        <p>&nbsp;</p>
        <a href="#"></a>    </div>
    
    <div class="content_panel_3col_section">
      <div class="header_01"><span class="news_title">Sidebar Menu </span></div>
      <div class="news_section">
        <div class="news_image"> <img src="images/templatemo_image_02.jpg" alt="Free Website" /> </div>
        <div class="news_content">
          <p><a href="S_CorrelationPosts.jsp">Home</a></p>
          <p><a href="index.html">Log Out</a></p>
          <p>&nbsp;</p>
        </div>
      </div>
      <div class="margin_bottom_30"></div>
      <div class="news_section"></div>
      <div class="news_section"></div>
    </div>
    <div class="margin_bottom_20"></div>
</div> <!-- end of content panel -->
</div> <!-- end of content wrapper -->

<div id="templatemo_footer_wrapper">
<div id="templatemo_footer_panel"></div> 
</div> 
</body>
</html>