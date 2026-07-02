<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml"><head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
<title>Post Details..</title>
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
.style74 {color: #FFFFFF; font-size: 21px; }
.style75 {color: #FF9900}
.style26 {color: #990000;
	font-size: 15px;
}
.style58 {font-family: "Times New Roman", Times, serif}
.style7 {font-size: 30px;
	color: #6699CC;
	font-weight: bold;
	font-family: "Courier New", Courier, monospace;
}
.style77 {color: #9900FF}
.style78 {color: #00CC00}
.style79 {color: #FFFFFF}
.style80 {font-size: 13px}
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
          <table width="477" border="0" cellspacing="2" cellpadding="2">
            <tr>
              <td width="488" height="22"><span class="style74">Post <span class="style75"><%=request.getParameter("dec_title")%></span> Details..</span></td>
            </tr>
          </table>
      </div>
        <div class="img">
          <table width="599" border="1.5" align="center"  cellpadding="0" cellspacing="0"  >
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
						
						String enc_title=request.getParameter("enc_title");
						String site=request.getParameter("site");
						
						
						String s1,s2,s3,s4,s5,s6;
						int i=0;
						try 
						{
						   	String query="select * from posts where title='"+enc_title+"' and site='"+site+"'"; 
						   	Statement st=connection.createStatement();
						   	ResultSet rs=st.executeQuery(query);
					   		if ( rs.next() )
					   		{
					
								i=rs.getInt(1);
								s1=rs.getString(2);
								s2=rs.getString(4);
								s4=rs.getString(6);
								s5=rs.getString(7);
								
								String keys = "ef50a0ef2c3e3a5f";
								byte[] keyValue = keys.getBytes();
								Key key = new SecretKeySpec(keyValue,"AES");
								Cipher c = Cipher.getInstance("AES");
								c.init(Cipher.ENCRYPT_MODE,key);
								String keyy = String.valueOf(keyValue);
								

								String decryptedDesc= new String(Base64.decode(s2.getBytes()));
								
								
								
								
					%>
            <tr>
              <td width="206" rowspan="5" ><div class="style7 style26" style="margin:10px 13px 10px 13px;" ><strong>
                  <input  name="image" type="image" src="images.jsp?imgid=<%=i%>" style="width:180px; height:180px;" />
              </strong></div></td>
            </tr>
            <tr>
              <td valign="middle" height="40" style="color: #2c83b0;"><div align="left" class="style4 style42 style78" style="margin-left:20px;"><strong>Created By</strong></div></td>
              <td valign="middle" height="40" style="color:#000000;"><div align="left" class="style42 style31 style58 style79 style80" style="margin-left:20px;"><strong>
                  <%out.println(s1);%>
              </strong></div></td>
            </tr>
            <tr>
              <td  width="158" valign="middle" height="40" style="color: #2c83b0;"><div align="left" class="style4 style42 style78" style="margin-left:20px;"><strong>Creator 's Site </strong></div></td>
              <td  width="227" valign="middle" height="40" style="color:#000000;"><div align="left" class="style42 style31 style58 style79 style80" style="margin-left:20px;"><strong>
                  <%out.println(s5);%>
              </strong></div></td>
            </tr>
            <tr>
              <td  width="158" valign="middle" height="40" style="color: #2c83b0;"><div align="left" class="style4 style42 style78" style="margin-left:20px;"><strong>Description</strong></div></td>
              <td  width="227" valign="middle" height="40">
                  <textarea name="textarea" cols="35" rows="10"> <%out.println(decryptedDesc);%>
                    </textarea>            </td>
            </tr>
            <tr>
              <td  width="158" align="left" valign="middle" height="40" style="color: #2c83b0;"><div align="left" class="style4 style42 style78" style="margin-left:20px;"><strong>Date</strong></div></td>
              <td  width="227" align="left" valign="middle" height="40"><div align="left" class="style42 style31 style58 style79 style80" style="margin-left:20px;"><strong>
                  <%out.println(s4);%>
              </strong></div></td>
            </tr>
            <%
						}
						connection.close();
					}
					catch(Exception e)
					{
						out.println(e.getMessage());
					}
					%>
          </table>
          <p align="right">&nbsp;</p>
          <p align="center"><strong><a href="S_AllPosts.jsp" class="style77 style4">Back</a></strong></p>
        </div>
        <div align="center"></div>
    </div>
    <div class="content_panel_3col_section margin_right_60">
      <div class="header_01">
          <div align="justify"></div>
        <br />
      </div>
        <p>&nbsp;</p>
        <a href="#"></a>    </div>
    
    <div class="content_panel_3col_section">
      <div class="header_01"><span class="news_title">Sidebar Menu </span></div>
      <div class="news_section">
        <div class="news_image"> <img src="images/templatemo_image_02.jpg" alt="Free Website" /> </div>
        <div class="news_content">
          <p><a href="#">Home</a></p>
          <p><a href="index.html">Log Out</a></p>
          <p>&nbsp;</p>
          <p>&nbsp;</p>
          <p></p>
        </div>
      </div>
      <div class="news_section"></div>
      <div class="margin_bottom_30"></div>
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