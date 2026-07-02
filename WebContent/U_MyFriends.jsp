<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml"><head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
<title>User Friends..</title>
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
          <table width="509" border="0" cellspacing="2" cellpadding="2">
            <tr>
              <td width="501" height="22"><span class="style74">User <span class="style75"><%=application.getAttribute("uname")%> </span>  Friends..</span></td>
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
						String uname1=(String)application.getAttribute("uname");
						String usite=(String)application.getAttribute("usite");
						
						
						String s1="",s2="",s3="",s4="",s5="",s6="",uuu=null,uuu1=null,s11="",s22="",s33="",s44="",s55="",s66="";
						int i=0,j=1;
						
		Statement stmt2=connection.createStatement();
		String strQuery2 = "select requestfrom,requestto,fromsite,tosite from frequest where ((requestfrom ='"+uname1+"' && fromsite='"+usite+"')||( requestto='"+uname1+"' && tosite='"+usite+"')) and status ='Accepted' ";
		ResultSet rs2 = stmt2.executeQuery(strQuery2);
		while(rs2.next())
		{
				
					if(rs2.getString(1).equals(uname1))
					{
								uuu = rs2.getString(2);
								String site = rs2.getString(4);
						Statement stmt=connection.createStatement();
						String strQuery = "select * from user where username ='"+uuu+"' and site='"+site+"'";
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
              <td width="236" rowspan="8" ><div class="style7 style26" style="margin:10px 13px 10px 13px;" ><strong>
                  <input  name="image" type="image" style="width:210px; height:230px;" src="user_Pic.jsp?id=<%=i%>" align="top" />
              </strong></div></td>
            </tr>
            <tr>
              <td  width="145" valign="middle" height="40" style="color: #2c83b0;"><div align="left" class="style4 style42 style78" style="margin-left:20px;"><strong>User Name </strong></div></td>
              <td  width="242" valign="middle" height="40" style="color:#000000;"><div align="left" class="style42 style31 style58 style79 style80" style="margin-left:20px;"><strong>
                  <%out.println(uuu);%>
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
              <td align="left" valign="middle" height="40" style="color: #2c83b0;"><div align="left" class="style4 style42 style78" style="margin-left:20px;"><strong>Social Site</strong></div></td>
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
              <td align="left" valign="middle" height="20" style="color: #2c83b0;">&nbsp;</td>
              <td align="left" valign="middle" height="20">
			 
			  <form id="form1" name="form1" method="post" action="U_FriendToFriend1.jsp">
	       
                  <input type="hidden" value="<%=s4%>" name="u_site"/>
                  <input type="hidden" name="who" value="<%=uuu%>"/>
				  <input type="submit" name="Submit2" value="Recommend To Friend" />
             
              </form><br/>

			  <form id="form1" name="form1" method="post" action="U_FriendToFriend2.jsp">
			  </form>
             </td>
            </tr>
            
						
			<%}
					
					
					else
					{
						uuu1 = rs2.getString(1);
						String site1 = rs2.getString(3);
						int i1=0;
						Statement stmt11=connection.createStatement();
						String strQuery11 = "select * from user where username ='"+uuu1+"' and site='"+site1+"'";
						ResultSet rs11 = stmt11.executeQuery(strQuery11);
						if(rs11.next()==true)
						{
								i1=rs11.getInt(1);
								s11=rs11.getString(4);
								s22=rs11.getString(5);
								s33=rs11.getString(7);
								s44=rs11.getString(10);
								s55=rs11.getString(6);
						}								
								
						%>  <tr>
              <td width="236" rowspan="8" ><div class="style7 style26" style="margin:10px 13px 10px 13px;" ><strong>
                  <input  name="image" type="image" style="width:210px; height:230px;" src="user_Pic.jsp?id=<%=i1%>" align="top" />
              </strong></div></td>
            </tr>
            <tr>
              <td  width="145" valign="middle" height="40" style="color: #2c83b0;"><div align="left" class="style4 style42 style78" style="margin-left:20px;"><strong>User Name </strong></div></td>
              <td  width="242" valign="middle" height="40" style="color:#000000;"><div align="left" class="style42 style31 style58 style79 style80" style="margin-left:20px;"><strong>
                  <%out.println(uuu1);%>
              </strong></div></td>
            </tr>
            
            <tr>
              <td align="left" valign="middle" height="40" style="color: #2c83b0;"><div align="left" class="style4 style42 style78" style="margin-left:20px;"><strong>Email</strong></div></td>
              <td align="left" valign="middle" height="40"><div align="left" class="style42 style31 style58 style79 style80" style="margin-left:20px;"><strong>
                <%out.println(s11);%>
              </strong></div></td>
            </tr>
            <tr>
              <td align="left" valign="middle" height="40" style="color: #2c83b0;"><div align="left" class="style4 style42 style78" style="margin-left:20px;"><strong>Mobile</strong></div></td>
              <td align="left" valign="middle" height="40"><div align="left" class="style42 style31 style58 style79 style80" style="margin-left:20px;"><strong>
                <%out.println(s22);%>
              </strong></div></td>
            </tr>
            <tr>
              <td align="left" valign="middle" height="40" style="color: #2c83b0;"><div align="left" class="style4 style42 style78" style="margin-left:20px;"><strong>DOB</strong></div></td>
              <td align="left" valign="middle" height="40"><div align="left" class="style42 style31 style58 style79 style80" style="margin-left:20px;"><strong>
                <%out.println(s33);%>
              </strong></div></td>
            </tr>
            <tr>
              <td align="left" valign="middle" height="40" style="color: #2c83b0;"><div align="left" class="style4 style42 style78" style="margin-left:20px;"><strong>Social Site</strong></div></td>
              <td align="left" valign="middle" height="40"><div align="left" class="style42 style31 style58 style79 style80" style="margin-left:20px;"><strong>
                <%out.println(s44);%>
              </strong></div></td>
            </tr>
            
            <tr>
              <td align="left" valign="middle" height="40" style="color: #2c83b0;"><div align="left" class="style4 style42 style78" style="margin-left:20px;"><strong>Address</strong></div></td>
              <td align="left" valign="middle" height="40"><div align="left" class="style42 style31 style58 style79 style80" style="margin-left:20px;"><strong>
                <%out.println(s55);%>
              </strong></div></td>
            </tr>
            <tr>
              <td align="left" valign="middle" height="44" style="color: #2c83b0;">&nbsp;</td>
              <td align="center" valign="middle" height="44">
             <form id="form1" name="form1" method="post" action="U_FriendToFriend1.jsp">
	       
                  <input type="hidden" value="<%=site1%>" name="u_site"/>
                  <input type="hidden" name="who" value="<%=uuu1%>"/>
				  <input type="submit" name="Submit2" value="Recommend To Friend" />
             
              </form><br/>

			  
                               </td>
            </tr>
            
						
			<%}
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
          <p align="center" class="style4"><strong><a href="UserMain.jsp" class="style39">Back</a></strong></p>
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