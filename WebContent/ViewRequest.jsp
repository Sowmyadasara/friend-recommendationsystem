<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<%@page import="com.oreilly.servlet.*,java.sql.*,java.lang.*,java.text.SimpleDateFormat,java.util.*,java.io.*,javax.servlet.*, javax.servlet.http.*" %>
<%@ page import="java.sql.*"%>
<%@ include file="connect.jsp" %>
<%@ page import="java.util.Date" %>
<html xmlns="http://www.w3.org/1999/xhtml">
<style type="text/css">
<!--
.style65 {font-size: 13px}
-->
</style>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
<title>Friend Requests</title>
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
.style12 {color: #00CC00}
.style16 {font-size: 21px}
.style3 {color: #6633FF}
.style56 {color: #FFFFFF}
.style58 {color: #FF00FF}
.style63 {color: #FF00FF;
	font-weight: bold;
}
.style50 {color: #66CCFF; font-weight: bold; }
.style52 {color: #FF3300}
.style53 {color: #FF3300; font-weight: bold; }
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
              <td width="488" height="24"><span class="style16"><span class="style3"><span class="style56">Friend Requests To</span><span class="style58"> ::</span></span><span class="style12"> <%=application.getAttribute("uname")%></span></span></td>
            </tr>
          </table>
      </div>
        <div class="clr">
          <table width="571" border="3" align="left"  cellpadding="0" cellspacing="0"  style="border-collapse: collapse; margin:10px 0px 0px 10px; font-family:Verdana, Arial, Helvetica, sans-serif; font-size:14px;">
            <tr>
              <td  width="109" height="30" align="left" valign="middle" bgcolor="#FFFF00" style="color: #2c83b0;"><div align="center" class="style50 style52">User Name</div></td>
              <td  width="112" height="30" align="center" valign="middle" bgcolor="#FFFF00" style="color: #2c83b0;"><div align="center" class="style53">Mobile</div></td>
              <td  width="112" height="30" align="center" valign="middle" bgcolor="#FFFF00" style="color: #2c83b0;"><div align="center" class="style53">Address</div></td>
              <td  width="121" height="30" align="center" valign="middle" bgcolor="#FFFF00" style="color: #2c83b0;"><div align="center" class="style53">Social Site</div></td>
              <td  width="82" height="30" align="center" valign="middle" bgcolor="#FFFF00" style="color: #2c83b0;"><div align="center" class="style53">Status</div></td>
            </tr>
            <%
					  	String uname = (String)application.getAttribute("uname");
						String usite=(String)application.getAttribute("usite");
						String s1,s2,s3,s4,s5,s6,s7,s8,s9,s10,s11,s12,s13;
						int i=0;
						try 
						{
						 
								String status="";
								String query1="select * from frequest where requestto='"+uname+"' and tosite='"+usite+"'"; 
								Statement st1=connection.createStatement();
								ResultSet rs1=st1.executeQuery(query1);
								while(rs1.next())
								{
									int j = rs1.getInt(1);
									s1=rs1.getString(2);
									status = rs1.getString(5);
									String fsite = rs1.getString(6);
									
									String query="select * from user where username='"+s1+"' and site='"+fsite+"'"; 
									Statement st=connection.createStatement();
									ResultSet rs=st.executeQuery(query);
									if( rs.next()==true )
									{
											s7=rs.getString(2);
											s3=rs.getString(5);
											s4=rs.getString(6);
											s6=rs.getString(10);
										
										
											
						
					%>
            <tr>
              <td  width="109" height="54" align="center" valign="middle" style="color:#000000;"><span class="style58 style65">&nbsp;&nbsp;
                    <%out.println(s1);%>
              </span></td>
              <td  width="112" height="54" align="center" valign="middle"><span class="style58 style65">&nbsp;&nbsp;
                    <%out.println(s3);%>
              </span></td>
              <td height="54" align="center"  valign="middle"><span class="style58 style65">&nbsp;&nbsp;
                    <%out.println(s4);%>
              </span></td>
              <td height="54" align="center"  valign="middle"><span class="style58 style65">&nbsp;&nbsp;
                    <%out.println(s6);%>
              </span></td>
              <%
						if(status.equalsIgnoreCase("waiting"))
						{
								String ss=s6;
						%>
              <td  width="82" valign="middle" height="54" style="color:#000000;"align="center"><a href="updaterequest1.jsp?rid=<%=j%>&amp;si=<%=ss%>" class="style63 style58">waiting</a></td>
              <%
						}
						else
						{
						%>
              <td  width="17" valign="middle" height="54" style="color:#000000;"align="center"><div align="center"><span class="style12"> <strong>
                <%out.println(status);%>
              </strong>&nbsp;</span></div></td>
              <%
						}
						%>
            </tr>
            <%
						}
						}
						connection.close();
					}
					catch(Exception e)
					{
						out.println(e.getMessage());
					}
					%>
          </table>
        </div>

        <p>&nbsp;</p>
      
  
        <p align="right">&nbsp;</p>

   
          <div align="right"><a href="UserMain.jsp" class="style63">Back</a></div>
     
      <p align="justify">&nbsp;</p>
        <p align="justify">&nbsp;</p>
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