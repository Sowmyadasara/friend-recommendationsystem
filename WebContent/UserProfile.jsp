<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
<title>User Profile</title>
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
.style39 {font-size: 25px}
.style24 {color: #993399}
.style34 {color: #00FF00;
	font-weight: bold;
}
.style40 {color: #FFFFFF}
.style41 {color: #FF00FF;
	font-weight: bold;
}
.style15 {font-size: 19.6px}
.style26 {	color: #990000;
	font-size: 15px;
}
.style3 {color: #6633FF}
.style42 {	font-size: 20.8px;
	color: #FF0000;
}
.style41 {font-family: "Courier New", Courier, monospace}
.style42 {font-size: 15px}
.style47 {font-size: 16px}
.style48 {	color: #FF0000;
	font-size: 15px;
}
.style7 {font-size: 30px;
	color: #6699CC;
	font-weight: bold;
	font-family: "Courier New", Courier, monospace;
}
.style43 {color: #00CC00}
.style44 {
	font-family: "Times New Roman", Times, serif;
	color: #FF00FF;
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
              <td width="488"><span class="style39"><span class="style24"><span class="style40">User</span> <span class="style34"><%=(String)application.getAttribute("uname")%></span></span><span class="style40">'s Profile !!</span></span></td>
            </tr>
          </table>
        </div>
     
          <table width="560" border="1.5" align="center"  cellpadding="0" cellspacing="0"  >
            <%@ include file="connect.jsp" %>
            <%
						
						String user=(String )application.getAttribute("uname");
						String usite=(String)application.getAttribute("usite");
						
						String s1,s2,s3,s4,s5,s6;
						int i=0;
						try 
						{
						   	String query="select * from user where username='"+user+"' and site='"+usite+"'";  
						   	Statement st=connection.createStatement();
						   	ResultSet rs=st.executeQuery(query);
					   		if ( rs.next() )
					   		{
								i=rs.getInt(1);
								s1=rs.getString(4);
								s2=rs.getString(5);
								s3=rs.getString(6);
								s4=rs.getString(7);
								s5=rs.getString(9);
								s6=rs.getString(10);
								
								
								
								
								
								
					%>
            <tr>
              <td width="230" rowspan="7" ><div class="style7 style26" style="margin:10px 13px 10px 13px;" ><strong><a class="#" id="img1" href="#" >
                  <input  name="image" type="image" src="user_Pic.jsp?id=<%=i%>" style="width:180px; height:180px;" />
              </a></strong></div></td>
            </tr>
            <tr>
              <td  width="145" height="40" valign="middle" bgcolor="#FFFF00" style="color: #2c83b0;"><div align="left" class="style3 style4 style42" style="margin-left:20px;"><strong>E-Mail</strong></div></td>
              <td  width="177" valign="middle" height="40" style="color:#000000;"><div align="left" class="style41 style31 style42 style43" style="margin-left:20px;"><strong>
                  <%out.println(s1);%>
              </strong></div></td>
            </tr>
            <tr>
              <td  width="145" height="40" valign="middle" bgcolor="#FFFF00" style="color: #2c83b0;"><div align="left" class="style3 style4 style42" style="margin-left:20px;"><strong>Mobile</strong></div></td>
              <td  width="177" valign="middle" height="40"><div align="left" class="style41 style31 style42 style43" style="margin-left:20px;"><strong>
                  <%out.println(s2);%>
              </strong></div></td>
            </tr>
            <tr>
              <td  width="145" height="40" align="left" valign="middle" bgcolor="#FFFF00" style="color: #2c83b0;"><div align="left" class="style3 style4 style42" style="margin-left:20px;"><strong>Address</strong></div></td>
              <td  width="177" align="left" valign="middle" height="40"><div align="left" class="style41 style31 style42 style43" style="margin-left:20px;"><strong>
                  <%out.println(s3);%>
              </strong></div></td>
            </tr>
            <tr>
              <td  width="145" height="40" align="left" valign="middle" bgcolor="#FFFF00" style="color: #2c83b0;"><div align="left" class="style3 style4 style42" style="margin-left:20px;"><strong>DOB</strong></div></td>
              <td  width="177" align="left" valign="middle" height="40"><div align="left" class="style41 style31 style42 style43" style="margin-left:20px;"><strong>
                  <%out.println(s4);%>
              </strong></div></td>
            </tr>
            <tr>
              <td height="51" align="left" valign="middle" bgcolor="#FFFF00" style="color: #2c83b0;"><div align="left" class="style47 style48 style3 style4 style15" style="margin-left:20px;"><strong>Status</strong></div                        ></td>
              <td align="left" valign="middle" height="51" style="color: #2c83b0;"><div align="left" class="style41 style31 style42 style43" style="margin-left:20px;"><strong>
                  <%out.println(s5);%>
              </strong></div></td>
            </tr>
            <tr>
              <td   width="145" height="51" align="left" valign="middle" bgcolor="#FFFF00" style="color: #2c83b0;"><div align="left" class="style47 style48 style3 style4 style15" style="margin-left:20px;"><strong>Site</strong></div                        ></td>
              <td  width="177" align="left" valign="middle" height="51" style="color: #2c83b0;"><div align="left">
                  <div align="left" class="style43 style41 style31 style42" style="margin-left:20px;"><strong>
                    <%out.println(s6);%>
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
          <p>&nbsp;</p>
          <p align="center"><a href="UserMain.jsp" class="style44">Back</a></p>
    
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