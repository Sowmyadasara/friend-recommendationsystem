<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml"><head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
<title>Friend Recommends..</title>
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
.style74 {color: #FFFFFF; font-size: 25px; }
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
.style78 {color: #00CC00}
.style79 {color: #FFFFFF}
.style80 {font-size: 13px}
.style81 {
	font-family: "Times New Roman", Times, serif;
	font-size: 20px;
	font-weight: bold;
	color: #FF00FF;
}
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
          <table width="673" border="0" cellspacing="2" cellpadding="2">
            <tr>
              <td width="665" height="22"><p class="style74">Friend Recommendations to <span class="style75"><%=application.getAttribute("uname")%></span>..</p>
                <p class="style74">&nbsp;</p></td>
            </tr>
          </table>
      </div>
        <div class="img">
          <table width="631" border="" align="center"  cellpadding="0" cellspacing="0"  >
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
					try
					{	
						String u_name=request.getParameter("u_name");
						String u_site=request.getParameter("u_site");
						String des=request.getParameter("des");
	
						
						
						String s1="",s2="",s3="",s4="",s5="",s6="";
						int i=0,j=1;
	

						Statement stmt=connection.createStatement();
						String strQuery = "select * from user where (username ='"+u_name+"' and site='"+u_site+"')";
						ResultSet rs = stmt.executeQuery(strQuery);
						if(rs.next()==true)
						{
								i=rs.getInt(1);
								s1=rs.getString(4);
								s2=rs.getString(5);
								s3=rs.getString(7);
								s4=rs.getString(10);
								s5=rs.getString(6);
						}								
								
						%>  <tr>
              <td width="250" rowspan="9" ><div class="style7 style26" style="margin:10px 13px 10px 13px;" ><span class="style7 style26" style="margin:10px 13px 10px 13px;"><strong>
                <input  name="image" type="image" style="width:210px; height:230px;" src="user_Pic.jsp?id=<%=i%>" align="top" />
              </strong></span></div></td>
            </tr>
            
            <tr>
              <td colspan="2"valign="middle" height="40" style="color: #2c83b0;"><div align="left" class="style4 style42 style78" style="margin-left:20px;">
                <div align="center" class="style81">Recommendation Details </div>
              </div></td>
            </tr>
            <tr>
              <td  width="178" valign="middle" height="40" style="color: #2c83b0;"><div align="left" class="style4 style42 style78" style="margin-left:20px;"><strong>Refered Friend</strong></div></td>
              <td  width="195" valign="middle" height="40" style="color:#000000;"><div align="left" class="style42 style31 style58 style79 style80" style="margin-left:20px;"><strong>
                  <%out.println(u_name);%>
              </strong></div></td>
            </tr>
            
            <tr>
              <td align="left" valign="middle" height="40" style="color: #2c83b0;"><div align="left" class="style4 style42 style78" style="margin-left:20px;"><strong>Email</strong></div></td>
              <td align="left" valign="middle" height="40"><div align="left" class="style42 style31 style58 style79 style80" style="margin-left:20px;"><strong>
                <%out.println(s1);%>
              </strong></div></td>
            </tr>
            <tr>
              <td align="left" valign="middle" height="40" style="color: #2c83b0;"><div align="left" class="style4 style42 style78" style="margin-left:20px;"><strong>Mobile</strong></div></td>
              <td align="left" valign="middle" height="40"><div align="left" class="style42 style31 style58 style79 style80" style="margin-left:20px;"><strong>
                <%out.println(s2);%>
              </strong></div></td>
            </tr>
            <tr>
              <td align="left" valign="middle" height="40" style="color: #2c83b0;"><div align="left" class="style4 style42 style78" style="margin-left:20px;"><strong>DOB</strong></div></td>
              <td align="left" valign="middle" height="40"><div align="left" class="style42 style31 style58 style79 style80" style="margin-left:20px;"><strong>
                <%out.println(s3);%>
              </strong></div></td>
            </tr>
            <tr>
              <td align="left" valign="middle" height="40" style="color: #2c83b0;"><div align="left" class="style4 style42 style78" style="margin-left:20px;"><strong>Social Site</strong></div> </td>
              <td align="left" valign="middle" height="40"><div align="left" class="style42 style31 style58 style79 style80" style="margin-left:20px;"><strong>
                <%out.println(s4);%>
              </strong></div></td>
            </tr>
            
            <tr>
              <td align="left" valign="middle" height="40" style="color: #2c83b0;"><div align="left" class="style4 style42 style78" style="margin-left:20px;"><strong>Address</strong></div></td>
              <td align="left" valign="middle" height="40"><div align="left" class="style42 style31 style58 style79 style80" style="margin-left:20px;"><strong>
                <%out.println(s5);%>
              </strong></div></td>
            </tr>
            <tr>
              <td align="left" valign="middle" height="45" style="color: #2c83b0;"><div align="left" class="style4 style42 style78" style="margin-left:20px;"><strong>About</strong></div></td>
              <td align="left" valign="middle" height="45"><form id="form1" name="form1" method="post" action="">
                <label>
                <textarea name="textarea" cols="30" rows="5"><%=des%></textarea>
                </label>
                            </form>
              </td>
            </tr>
            
						
			<%
		
						connection.close();
					}
					catch(Exception e)
					{
						out.println(e.getMessage());
					}
					%>
          </table>
          <p align="right">&nbsp;</p>
          <p align="center" class="style4"><strong><a href="U_FriendRecommends.jsp" class="style39">Back</a></strong></p>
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
    
    <div class="margin_bottom_20"></div>
</div> <!-- end of content panel -->
</div> <!-- end of content wrapper -->

<div id="templatemo_footer_wrapper">
<div id="templatemo_footer_panel"></div> 
</div> 
</body>
</html>