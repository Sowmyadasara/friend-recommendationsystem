<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
<title>Network Correlation Ratio..</title>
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
.style51 {color: #FF6600}
.style52 {font-size: 16px}
.style34 {font-size: 13px}
.style39 {	color: #9900FF;
	font-weight: bold;
	font-size: 14px;
}
.style58 {color: #00FF00}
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
      <table width="480" height="44" border="0" align="center" cellpadding="2" cellspacing="2">
        <tr>
          <td width="472" height="40"><div align="center"><span class="style31">Total Frinds Details..</span></div></td>
        </tr>
      </table>
    </div>
    <table width="584" border="1" align="center"  cellpadding="0" cellspacing="0"  ">
      <tr>
        <td  width="289" valign="middle" height="34" style="color: #2c83b0;"><div align="center" class="style5 style51 style52">User Name </div></td>
        <td  width="289" valign="middle" height="34" style="color: #2c83b0;"><div align="center" class="style5 style51 style52">Present : Total Sites </div></td>
        </tr>
      <%@ include file="connect.jsp" %>
      <%
					  
						String s1,s2,s3,s4,s5,s6,s7;
						int i=0,sites=0;
						int k=0,j=0,j1=0,k1=0;
						try 
						{
							
						   			String query11="select distinct(site) from user"; 
									Statement st11=connection.createStatement();
									ResultSet rs11=st11.executeQuery(query11);
									while ( rs11.next() )
									{
										
										sites++;
										
									}
							
							
							String query="select distinct(username) from user"; 
						   	Statement st=connection.createStatement();
						   	ResultSet rs=st.executeQuery(query);
					   		while ( rs.next() )
					   		{
									s1=rs.getString(1);
								
									int count=0,totalcount=0;
									ArrayList al=new ArrayList();
									String query1="select site from user where username='"+s1+"'"; 
									Statement st1=connection.createStatement();
									ResultSet rs1=st1.executeQuery(query1);
									while ( rs1.next() )
									{
										
										s2=rs1.getString(1);
										al.add(s2);
										totalcount=totalcount+1;;
										
									}
											%>
														  <tr>
															<td height="0" align="center"  valign="middle"><p class="style22 style5 style20 style37 style34 style58">&nbsp;</p>
																<div align="center" class="style22 style5 style20 style37 style34 style58"> 
																  <%out.println(s1);%>
																  
																	<p>&nbsp; </p>
																</div></td>
															<td height="0" align="center"  valign="middle"><p class="style22 style5 style20 style37 style34 style58">&nbsp;</p>
																<div align="center" class="style22 style5 style20 style37 style34 style58"> 
																  <%out.println(totalcount);%>
																  :
																  
																	<%out.println(sites);%>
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
          <p><a href="S_NetworkCorrelation.jsp">Home</a></p>
          <p><a href="index.html">Log Out</a></p>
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