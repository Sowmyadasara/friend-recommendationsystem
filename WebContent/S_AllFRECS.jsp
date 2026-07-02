<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<%@page import="com.oreilly.servlet.*,java.sql.*,java.lang.*,java.text.SimpleDateFormat,java.util.*,java.io.*,javax.servlet.*, javax.servlet.http.*" %>
<%@ page import="java.sql.*"%>
<%@ include file="connect.jsp" %>
<%@ page import="java.util.Date" %>
<html xmlns="http://www.w3.org/1999/xhtml"><head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
<title>All Friends Recommendations..</title>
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
.style31 {
	color: #FFFFFF;
	font-size: 25px;
}
.style36 {font-size: 18px; color: #FF3300; }
.style39 {color: #9900FF;
	font-weight: bold;
}
.style72 {font-size: 14px}
.style55 {
	color: #FF0000;
	font-size: 15px;
}
.style33 {	font-size: 15px;
	color: #6666FF;
	font-weight: bold;
}
.style34 {font-size: 18px; color: #00FF00; }
.style38 {font-size: 18px; color: #666666; }
.style49 {color: #990000}
.style50 {	color: #00CC00;
	font-size: 15px;
	font-weight: bold;
}
.style52 {font-size: 12px}
.style85 {color: #FF9900}
.style89 {color: #00CC00}
.style91 {font-size: 15px}
.style93 {color: #FFFFFF}
.style95 {
	color: #FF00FF;
	font-size: 14px;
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
      <table width="606" height="44" border="0" align="center" cellpadding="2" cellspacing="2">
        <tr>
          <td width="598" height="40"><div align="left"><span class="style31">All Friends Recommendations..</span></div></td>
        </tr>
      </table>
    </div>
    <table width="1026" border="1" align="center">
      <tr>
        <td width="25" height="47" align="center" valign="middle"><div align="center" class="style33 style49"><span class="style3  style49">Id </span></div></td>
        <td width="111" align="center" valign="middle"><div align="center" class="style34 style89 style91"><strong>REFERED FRIEND</strong></div></td>
        <td width="119" align="center" valign="middle"><div align="center" class="style36 style85 style91"><strong>Recommender Profile Image </strong></div></td>
        <td width="139" align="center" valign="middle"><div align="center" class="style36 style85 style91"><strong><span class="style3 "><strong>Recommended</strong> User </span></strong></div></td>
        <td width="118" align="center" valign="middle"><div align="center" class="style36 style85 style91"><strong><span class="style3 ">Social Site </span></strong></div></td>
        <td width="142" align="center" valign="middle"><div align="center" class="style34 style50"><span class="style34 style89 style91"><strong>Recommend <span class="style3 ">To </span></strong><strong>Profile Image</strong></span></div></td>
        <td width="115" align="center" valign="middle"><div align="center" class="style34 style50"><span class="style3 "> <strong>Recommend</strong> To Name </span></div></td>
        <td width="95" align="center" valign="middle"><div align="center" class="style49 style38 style91">
          <div align="center" class="style36 style89 style91"><strong><span class="style3 ">Social Site </span></strong></div>
        </div></td>
        <td width="104" align="center" valign="middle"><div align="center" class="style55 style49 style38"><strong><span class="style3 style91">Date &amp; Time</span></strong></div></td>
      </tr>
      <%
 
      	
	String s1="",s2="",s3="",s4="",s5="",s6="",s7="",s8,s9,s10,s11,s12,s13;
	int i=0,j=0,k=1;

     try 
	{
           
					   String query="select * from  friendrecommend"; 
					   Statement st=connection.createStatement();
					   ResultSet rs=st.executeQuery(query);
					   while( rs.next() )
					   {
						
							
								s2=rs.getString(6);
								s3=rs.getString(2);
								s4=rs.getString(3);
								s5=rs.getString(4);
								s6=rs.getString(5);
								s7=rs.getString(8);
								s8=rs.getString(9);
								s9=rs.getString(7);
				
								String query1="select * from user where username='"+s3+"' and site='"+s4+"'"; 
								Statement st1=connection.createStatement();
								ResultSet rs1=st1.executeQuery(query1);
							 	if( rs1.next() )
							 	{
										i=rs1.getInt(1); 
										
										String query12="select * from user where username='"+s5+"' and site='"+s6+"' "; 
										Statement st12=connection.createStatement();
										ResultSet rs12=st12.executeQuery(query12);
										if( rs12.next() )
										{
												j=rs12.getInt(1); 
								
		
%>
      <tr>
        <td height="111"><div align="center" class="style48 style52 style54 style93"><%=k%></div></td>
        <td>
        <div align="center" class="style95"><%=s2 %></div><br/>
		<form id="form1" name="form1" method="post" action="S_UserDetails.jsp">
          <label>
            <div align="center">
			<input type="hidden" name="u_name" value="<%=s2%>"/>
			<input type="hidden" name="u_site" value="<%=s8%>"/>
			<input type="hidden" name="des" value="<%=s9%>"/>
			<input type="submit" name="Submit" value="View Details"/>
            </div>
          </label>
        </form></td>
        <td><div align="center" class="style48 style52 style54 style93">
            <input  name="image" type="image" src="user_Pic.jsp?id=<%=i%>" width="100" height="100" alt="Submit" />
        </div></td>
        <td><div align="center" class="style48 style52 style93"><%=s3 %></div></td>
        <td><div align="center" class="style48 style52 style93"><%=s4 %></div>          <span class="style93"></span></td>
        <td><div align="center" class="style52 style54 style93">
          <input  name="image22" type="image" src="user_Pic.jsp?id=<%=j%>" width="100" height="100" alt="Submit" />
        </div></td>
        <td><span class="style93"></span>
          <div align="center" class="style48 style52 style93"><%=s5 %></div></td>
        <td><div align="center" class="style48 style52 style93"><%=s6%></div></td>
        <td><div align="center" class="style48 style52 style54 style93"><%= s7%></div></td>
      </tr>
      <%
		 		 }
		 		 
	 		 }k+=1;
		
	 	  }
	 

           connection.close();
          }
         
          catch(Exception e)
          {
            out.println(e.getMessage());
          }
%>
      <p>&nbsp;</p>
      <p>&nbsp;</p>
      <p>&nbsp;</p>
    </table>
    <p>&nbsp;</p>
    <p align="justify"><strong><span class="style72"><a href="ServerMain.jsp" class="style39">Back</a></span></strong></p>
    <p align="justify">&nbsp;</p>
    <p align="justify">&nbsp;</p>
    <p align="justify">&nbsp;</p>
    <p align="justify">&nbsp;</p>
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