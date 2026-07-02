<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
<title>All Users and Authorize..</title>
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
	font-size: 25px;
}
.style22 {font-size: 16px; color: #FFFFFF; }
.style43 {font-size: 14px; color: #FF0000; }
.style46 {color: #0000FF}
.style5 {color: #66CCFF;
	font-size: 21px;
	font-weight: bold;
}
.style51 {color: #FF6600}
.style52 {font-size: 16px}
.style54 {color: #009900}
.style32 {
	color: #0000FF;
	font-size: 14px;
	font-weight: bold;
}
.style34 {font-size: 13px}
.style39 {	color: #9900FF;
	font-weight: bold;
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
      <table width="308" height="44" border="0" align="center" cellpadding="2" cellspacing="2">
        <tr>
          <td width="300" height="40"><div align="center"><span class="style31">Authorize Users..</span></div></td>
        </tr>
      </table>
    </div>
    <table width="630" border="1" align="center"  cellpadding="0" cellspacing="0"  ">
      <tr>
        <td  width="26"  valign="middle" height="34" style="color: #2c83b0;"><div align="center" class="style5 style51 style52">ID</div></td>
        <td  width="116" valign="middle" height="34" style="color: #2c83b0;"><div align="center" class="style5 style51 style52">User Image</div></td>
        <td  width="109" valign="middle" height="34" style="color: #2c83b0;"><div align="center" class="style5 style51 style52">User Name</div></td>
        <td  width="113" valign="middle" height="34" style="color: #2c83b0;"><div align="center" class="style5 style51 style52">Email</div></td>
        <td  width="105" valign="middle" height="34" style="color: #2c83b0;"><div align="center" class="style5 style51 style52">Site</div></td>
        <td  width="75"  valign="middle" height="34" style="color: #2c83b0;"><div align="center" class="style5 style51 style52">Status</div></td>
		<td  width="75"  valign="middle" height="34" style="color: #2c83b0;"><div align="center" class="style5 style51 style52">View User Personalities</div></td>
      </tr>
      <%@ include file="connect.jsp" %>
      <%
					  
						String s1,s2,s3,s4,s5,s6,s7;
						int i=0;
						try 
						{
						   	String query="select * from user"; 
						   	Statement st=connection.createStatement();
						   	ResultSet rs=st.executeQuery(query);
					   		while ( rs.next() )
					   		{
								i=rs.getInt(1);
								s1=rs.getString(2);
								s2=rs.getString(4);
								s3=rs.getString(7);
								s4=rs.getString(5);
								s5=rs.getString(10);
								s6=rs.getString(9);
								s7=rs.getString(11);
							
								
								
								
								
							
						
					%>
      <tr>
        <td height="0" align="center"  valign="middle"><p class="style22 style5 style37 style54 style34">&nbsp;</p>
            <div align="center" class="style22 style5 style37 style54 style34"> 
              <%out.println(i);%>
              
                <p>&nbsp; </p>
            </div></td>
        <td width="116" rowspan="1" align="center" valign="middle" ><div class="style22 style5 style37 style54 style34" style="margin:10px 13px 10px 13px;" > <a class="#" id="img1" href="#" >
            <input  name="image" type="image" src="user_Pic.jsp?id=<%=i%>" style="width:90px; height:90px;" />
        </a> </div></td>
        <td height="0" align="center"  valign="middle"><p class="style22 style5 style20 style37 style54 style34">&nbsp;</p>
            <div align="center" class="style22 style5 style20 style37 style54 style34"> 
              <%out.println(s1);%>
              
                <p>&nbsp; </p>
            </div></td>
        <td height="0" align="center"  valign="middle"><p class="style22 style5 style20 style37 style54 style34">&nbsp;</p>
            <div align="center" class="style22 style5 style20 style37 style54 style34"> 
              <%out.println(s2);%>
              
                <p>&nbsp; </p>
            </div></td>
        <td height="0" align="center"  valign="middle"><p class="style22 style5 style20 style37 style54 style34">&nbsp;</p>
            <div align="center" class="style22 style5 style20 style37 style54 style34"> 
              <%out.println(s5);%>
              
                <p>&nbsp; </p>
            </div></td>
        <%
						if(s6.equalsIgnoreCase("waiting"))
						{
						
						%>
        <td valign="middle" height="0" style="color:#000000;"align="center"><div align="center" class="style22 style5 style20 style30 style37">
            <div align="center" class="style20 style37 style46">
              <p><strong><a href="S_UserStatus.jsp?id=<%=i%>" class="style46"></a></strong></p>
              <a href="S_UserStatus.jsp?id=<%=i%>" class="style32">waiting</a></div>
        </div></td>
        <%
						}
						else
						{
						%>
        <td width="70" height="0" align="center"  valign="middle"><div align="center" class="style22 style5 style20 style30 style37"> <span class="style43">
            <%out.println(s6);%>
        </span> </div></td>
        <%
						}
						
						%>
						
						<td height="0" align="center"  valign="middle"><p class="style22 style5 style20 style37 style54 style34">&nbsp;</p>
            <div align="center" class="style22 style5 style20 style37 style54 style34"> 
             <a href="A_View_All_User_Personalities.jsp?fname=<%=s1%>"> <%out.println(s1);%> </a>
              
                <p>&nbsp; </p>
            </div></td>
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
      <tr>
        <td  valign="baseline" height="0">&nbsp;</td>
        <td  valign="baseline" height="0">&nbsp;</td>
        <td  valign="baseline" height="0">&nbsp;</td>
        <td  valign="baseline" height="0">&nbsp;</td>
        <td  valign="baseline" height="0">&nbsp;</td>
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
          <p><a href="S_AllUsersandAuthorize.jsp">Home</a></p>
          <p><a href="index.html">Log Out</a></p>
          <p>&nbsp;</p>
        </div>
      </div>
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