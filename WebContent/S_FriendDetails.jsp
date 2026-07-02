<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
<title>Friends Details..</title>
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
	font-size: 21px;
}
.style52 {font-size: 16px}
.style57 {
	color: #9900FF;
	font-weight: bold;
	font-size: 14px;
}
.style34 {font-size: 18px; color: #00FF00; }
.style36 {font-size: 18px; color: #FF3300; }
.style39 {color: #9900FF;
	font-weight: bold;
}
.style61 {font-size: 13px;
	color: #000000;
}
.style60 {font-size: 13px}
.style63 {font-size: 15px;
	color: #0000FF;
	font-weight: bold;
}
.style66 {color: #000000}
.style67 {font-family: "Times New Roman", Times, serif}
.style69 {font-size: 15px}
.style7 {font-size: 30px;
	color: #6699CC;
	font-weight: bold;
	font-family: "Courier New", Courier, monospace;
}
.style70 {color: #FF6600}
.style73 {font-size: 13px}
.style64 {color: #00FF00}
.style68 {color: #FFFFFF}
.style71 {color: #CCCCCC}
.style72 {font-size: 14px}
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
    <table width="828" border="1" align="center">
      <tr>
        <td width="45" height="47" align="center" valign="middle"><div align="center" class="style63"><span class="style68">Si No</span>. </div></td>
        <td width="105" align="center" valign="middle"><div align="center" class="style36 style69 style70"><strong>Request From </strong></div></td>
        <td width="130" align="center" valign="middle"><div align="center" class="style36 style69 style70"><strong>Requested User </strong></div></td>
        <td width="115" align="center" valign="middle"><div align="center" class="style36 style70 style69"><strong>Social Site </strong></div></td>
        <td width="120" align="center" valign="middle"><div align="center" class="style34 style65 style69"><strong>Request To </strong></div></td>
        <td width="132" align="center" valign="middle"><div align="center" class="style36 style65 style69 style64"><strong> Request To Name </strong></div></td>
        <td width="135" align="center" valign="middle"><div align="center" class="style36 style65 style69 style64"><strong>Social Site </strong></div></td>
      </tr>
      <%@ include file="connect.jsp" %>
      <%@ page import="java.io.*"%>
      <%@ page import="java.util.*" %>
      <%@ page import="java.util.Date" %>
      <%@ page import="com.oreilly.servlet.*"%>
      <%@ page import ="java.text.SimpleDateFormat" %>
      <%
 
      	
	String s1="",s2="",s3="",s4="",s5="",s6="",s7="",s8,s9,s10,s11,s12,s13;
	int i=0,j=1,k=0;

     try 
	{
          		       String site1=request.getParameter("site");
	
					   String query="select * from  frequest where ((fromsite='"+site1+"' and tosite='"+site1+"') and status='Accepted')"; 
					   Statement st=connection.createStatement();
					   ResultSet rs=st.executeQuery(query);
					   while( rs.next() )
					   {
						
						
								s2=rs.getString(2);
								s3=rs.getString(3);
								s4=rs.getString(6);
								s5=rs.getString(7);
								
								
				
								
		
%>
      <tr>
        <td height="111"><div align="center" class="style71 style66 style73">
            <div align="center"  class="style72 style68 style67"><%=j%></div>
        </div>
            <div align="center" class="style39 style40 style7 style60 style66"></div></td>
        <td><div align="center" class="style61">
            <input  name="image" type="image" src="user_Pic2.jsp?name=<%=s2%>&amp;site1=<%=site1%>" width="100" height="100" alt="Submit" />
        </div></td>
        <td><div align="center" class="style72 style68 style67"><strong><%=s2 %></strong></div></td>
        <td><div align="center" class="style72 style68 style67"><strong><%=s4 %></strong></div></td>
        <td><div align="center" class="style52 style66 style67 style68">
            <input  name="image2" type="image" src="user_Pic2.jsp?name=<%=s3%>&amp;site1=<%=site1%>" width="100" height="100" alt="Submit" />
        </div></td>
        <td><div align="center" class="style72 style68 style67"><%=s3 %></div></td>
        <td><div align="center" class="style72 style68 style67"><%=s5 %></div></td>
      </tr>
      <%
		 
		j++;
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
    <p align="justify"><strong><a href="S_FriendsInSameSite.jsp" class="style57">Back</a></strong></p>
  </div>
  <div class="margin_bottom_20"></div>
</div> <!-- end of content panel -->
</div> <!-- end of content wrapper -->

<div id="templatemo_footer_wrapper">
<div id="templatemo_footer_panel"></div> 
</div> 
</body>
</html>