<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<%@page import="com.oreilly.servlet.*,java.sql.*,java.lang.*,java.text.SimpleDateFormat,java.util.*,java.io.*,javax.servlet.*, javax.servlet.http.*" %>
<%@ page import="java.sql.*"%>
<%@ include file="connect.jsp" %>
<%@ page import="java.util.Date" %>
<html xmlns="http://www.w3.org/1999/xhtml">
<style type="text/css">
<!--
.style65 {
	font-size: 20px;
	color: #00CC00;
}
.style85 {font-weight: bold; color: #009900;}
-->
</style>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
<title>Search Friends..</title>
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
.style39 {font-size: 25px}
.style24 {color: #993399}
.style40 {color: #FFFFFF}
.style44 {
	font-family: "Times New Roman", Times, serif;
	color: #FF00FF;
	font-weight: bold;
	font-size: 14px;
}
.style49 {color: #FF0000;
	font-weight: bold;
	font-size: 14px;
}
.style62 {color: #00CC00; font-size: 21px; }
.style69 {color: #FFFFFF; font-size: 20px; }
.style70 {color: #00FF00}
.style75 {font-size: 13px; color: #66FFCC; font-weight: bold; }
.style81 {color: #009900; font-weight: bold; font-size: 14px; }
.style82 {font-size: 14px; color: #009900; }
.style83 {
	font-size: 13px;
	color: #FF00FF;
	font-weight: bold;
	font-family: Arial, Helvetica, sans-serif;
}
.style87 {font-size: 15px}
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
              <td width="488"><span class="style39"><span class="style24"><span class="style40">Search Friends..</span></span><span class="style40"></span></span></td>
            </tr>
          </table>
        </div>
     
          <form id="form1" name="form1" method="post" action="SearchFriend.jsp">
            <table width="392" border="0" align="center" cellpadding="2" cellspacing="2">
              <tr>
                <td width="145"><span class="style49">Enter Friend Name:</span></td>
                <td width="214"><input type="text" name="keyword" /></td>
              </tr>
              <tr>
                <td>&nbsp;</td>
                <td>&nbsp;</td>
              </tr>
              <tr>
                <td>&nbsp;</td>
                <td><input class="art-button" name="submit" type="submit" value="Search" /></td>
              </tr>
            </table>
            <p align="center">&nbsp;</p>
            <p align="center"><a href="UserMain.jsp" class="style44">Back</a></p>
          </form>
          <p>&nbsp;</p>
          <div class="content_panel_3col_section margin_right_60">
            <div class="header_01">
              <table width="477" border="0" cellspacing="2" cellpadding="2">
                <tr>
                  <td width="488"><p><span class="style69">Results Found in</span><span class="style62 style65"><span class="style70"> <%=(String)application.getAttribute("usite")%></span></span></p>
                  <p>&nbsp;</p></td>
                </tr>
              </table>
              <p>
              <%
	  			
						String s1=null,s2=null,s3=null,s4=null,s5=null,s6=null,s7=null,s8=null,s9=null,s10=null,s11=null,s12=null,s13=null;
						String user = (String)application.getAttribute("uname");
						String usite = (String)application.getAttribute("usite");
						String username = request.getParameter("keyword");
						int i=0;
						try 
						{
						
							SimpleDateFormat sdfDate = new SimpleDateFormat("dd/MM/yyyy");
							SimpleDateFormat sdfTime = new SimpleDateFormat("HH:mm:ss");
							Date now = new Date();
										
							String strDate = sdfDate.format(now);
							String strTime = sdfTime.format(now);
							String dt = strDate + "   " + strTime;
						
						
						//if(username!=""){
						   	
							%>
              </a> <span class="box">
              <%
							if(username!=null)
								{
									Statement st3 = connection.createStatement();
									String query3 ="insert into fsearch(user,keyword,date) values('"+user+"','"+username+"','"+dt+"')";
									st3.executeUpdate (query3); 	   
								}
							
							
							
							String query="select * from user where  (username!='"+user+"' and (username  LIKE '%"+username+"%' and site='"+usite+"' ))"; 
						   	Statement st=connection.createStatement();
						   	ResultSet rs=st.executeQuery(query);
					   		while ( rs.next() )
					   		{
								i=rs.getInt(1);
								s1=rs.getString(2);
								s2=rs.getString(4);
								s3=rs.getString(5);
								s4=rs.getString(6);
								s5=rs.getString(7);
								s6=rs.getString(8);
								s7=rs.getString(9);
								s8=rs.getString(10);
								
	  							
								
	  %>
              </span></p>
              <table width="560" border="2" align="center"  cellpadding="0" cellspacing="0"  >
                <tr>
                  <td rowspan="8" width="154" ><input  name="image" type="image" src="user_Pic.jsp?id=<%=i%>" style="width:150px; height:150px;" class="image_wrapper" />                  </td>
                  <td width="170" height="27" align="center" valign="middle"><div align="left" class="style81 style87">                    <span style="margin-left:20px;">User Name:</span></div></td>
                  <td width="228" style="margin-left:20px; color:#000000;"><div align="left" class="style75"><%=s1%></div></td>
                </tr>
				
                <tr>
                  <td height="28" align="center" valign="middle"><div align="left" class="style81 style87">                    <span style="margin-left:20px;">E-Mail:</span></div></td>
                  <td style="margin-left:20px; color:#000000;"><div align="left" class="style75"><%=s2%></div></td>
                </tr>
                <tr>
                  <td height="24" align="center" valign="middle"><div align="left" class="style81 style87">                    <span style="margin-left:20px;">Mobile:</span></div></td>
                  <td style="margin-left:20px; color:#000000;"><div align="left" class="style75"><%=s3%></div></td>
                </tr>
                <tr>
                  <td height="24" align="center" valign="middle"><div align="left" class="style81 style87">                    <span style="margin-left:20px;">Address:</span></div></td>
                  <td style="margin-left:20px; color:#000000;"><div align="left" class="style75"><%=s4%></div></td>
                </tr>
                <tr>
                  <td height="27" align="center" valign="middle"><div align="left" class="style81 style87">                    <span style="margin-left:20px;">DOB:</span></div></td>
                  <td style="margin-left:20px; color:#000000;"><div align="left" class="style75"><%=s5%></div></td>
                </tr>
                <tr>
                  <td height="29" align="center" valign="middle"><div align="left" class="style81 style87">                    <span style="margin-left:20px;">Gender:</span></div></td>
                  <td style="margin-left:20px; color:#000000;"><div align="left" class="style75"><%=s6%></div></td>
                </tr>
                <tr>
                  <td height="40" align="center" valign="middle"><div align="center" class="style82 style87">                    Social Site :</div></td>
                  <td style="margin-left:20px; color:#000000;"><div align="left" class="style75"><%=s8%></div></td>
                </tr>
                <tr>
                  <td height="46" align="center" valign="middle"><div align="center" class="style82 style87">
                    <div align="center" class="style85"> Status:</div>
                  </div></td>
                  <td style="margin-left:20px; color:#000000;"><p align="left" class="style83"><%=s7%><span style="float:right"><a href="updaterequest.jsp?rname=<%=s1%>">
                      <input class="art-button" name="button" type="button" value="Request" />
                  </a></span></p></td>
                </tr>
                <tr>
                  <td >&nbsp;</td>
                  <td height="46" align="center" valign="middle"><a href="U_View_All_Friend_Personalities.jsp?fname=<%=s1%> ">View Personalities </a></td>
                  <td style="margin-left:20px; color:#000000;">&nbsp;</td>
                </tr>
              </table>
			   <%
				  			//}
				  
	  						}
							}catch(Exception e){
								e.getMessage();
							}
	  
				  
				  %>
		    <a href="UserMain.jsp" class="style44"></a></div>
            </div>
          <p>&nbsp;</p>
          <p>&nbsp;</p>
          <p>&nbsp;</p>
          <p>&nbsp;</p>
          <p>&nbsp;</p>
          <p>&nbsp;</p>
          <p>&nbsp;</p>
          <p>&nbsp;</p>
          <p>&nbsp;</p>
          <p>&nbsp;</p>
          <p>&nbsp;</p>
          <p>&nbsp;</p>
      <a href="UserMain.jsp" class="style44"></a>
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