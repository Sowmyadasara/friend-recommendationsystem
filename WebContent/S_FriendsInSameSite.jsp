<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
<title>All Friends in Similar Site..</title>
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
.style30 {color: #FF00FF}
.style31 {
	color: #FFFFFF;
	font-size: 21px;
}
.style22 {font-size: 16px; color: #FFFFFF; }
.style5 {color: #66CCFF;
	font-size: 21px;
	font-weight: bold;
}
.style52 {font-size: 16px}
.style54 {
	color: #009900;
	font-size: 14px;
}
.style39 {	color: #9900FF;
	font-weight: bold;
	font-size: 14px;
}
.style55 {color: #FF0000}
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
      <table width="387" height="44" border="0" align="center" cellpadding="2" cellspacing="2">
        <tr>
          <td width="379" height="40"><div align="left"><span class="style31">Friends in Similar Sites..</span></div></td>
        </tr>
      </table>
    </div>
    <table width="542" border="2" align="center"  cellpadding="0" cellspacing="0"  ">
      <tr>
        <td colspan="2"  valign="middle" height="34" style="color: #2c83b0;"><div align="center" class="style5 style55 style52">
            <div align="center" class="style30">Social Network Sites</div>
        </div></td>
      </tr>
      <%@ include file="connect.jsp" %>
      <%@ page import="java.io.*"%>
      <%@ page import="java.util.*" %>
      <%@ page import="java.util.Date" %>
      <%@ page import="com.oreilly.servlet.*"%>
      <%@ page import ="java.text.SimpleDateFormat" %>
      <%
					  
						String s1,s2,s3,s4,s5,s6,s7,site="";
						int i=0;
						try 
						{
							
						   	String query="select distinct(site) from user";
						   	Statement st=connection.createStatement();
						   	ResultSet rs=st.executeQuery(query);
					   		while ( rs.next() )
					   		{
								
								site=rs.getString(1);
								
										%>
      <tr>
        <td width="241" height="39" align="center"  valign="middle"><div align="center" class="style22 style5 style20 style37 style54 style4">
            
              <%out.println(site);%>
      
        </div></td>
        <td width="293" height="39" align="center"  valign="middle"><form id="form1" name="form1" method="post" action="S_FriendDetails.jsp">
            <label>
            <input type="hidden" value="<%=site%>" name="site"/>
            <input type="submit" name="Submit" value="View Friends" />
            </label>
        </form></td>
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
          <p><a href="S_FriendsInSameSite.jsp">Home</a></p>
          <p><a href="index.html">Log Out</a></p>
          <p>&nbsp;</p>
          <p>&nbsp;</p>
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