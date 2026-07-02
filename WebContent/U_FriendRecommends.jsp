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
	color: #FF00FF;
	font-weight: bold;
	font-size: 18px;
	font-family: Georgia, "Times New Roman", Times, serif;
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
          <table width="689" border="0" cellspacing="2" cellpadding="2">
            <tr>
              <td width="681" height="22"><p class="style74">Friend Recommendations to <span class="style75"><%=application.getAttribute("uname")%></span>..</p>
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
						String uname1=(String)application.getAttribute("uname");
						String usite=(String)application.getAttribute("usite");
						
						
						String s1="",s2="",s3="",s4="",s5="",s6="",uuu=null,uuu1=null,s11="",s22="",s33="",s44="",s55="",s66="",ss="",ss1="";
						int i=0,j=1;
						
		Statement stmt2=connection.createStatement();
		String strQuery2 = "select * from friendrecommend where recommendto='"+uname1+"' and rectosite='"+usite+"'";
		ResultSet rs2 = stmt2.executeQuery(strQuery2);
		while(rs2.next())
		{
				
				
						String u_name=rs2.getString(6);	
						String u_site=rs2.getString(9);	
						String recfrom=rs2.getString(2);
						String recfromsite=rs2.getString(3);
						String des=rs2.getString(7);
						String date=rs2.getString(8);													
						
						/*
						Statement stmt=connection.createStatement();
						String strQuery = "select * from user where username ='"+recfrom+"' and site='"+recfromsite+"'";
						ResultSet rs = stmt.executeQuery(strQuery);
						if(rs.next()==true)
						{
								ss1=rs.getString(2);
								ss=rs.getString(10);
								
						}	*/							
								
						%>  
            <tr>
              <td height="34" colspan="3"><div align="left" class="style4 style42 style78" style="margin-left:20px;">
                <div align="center" class="style81">Recommender Details </div>
              </div></td>
            </tr>
            <tr>
              <td width="199" rowspan="5" ><div class="style7 style26" style="margin:10px 13px 10px 13px;" ><span class="style7 style26" style="margin:10px 13px 10px 13px;"><strong>
                <input  name="image" type="image" style="width:180px; height:180px;" src="user_Pic2.jsp?name=<%=recfrom%>&amp;site1=<%=recfromsite%>" align="left" />
              </strong></span></div></td>
            </tr>
            <tr>
              <td width="229" height="64" valign="middle" style="color: #2c83b0;"><div align="left" class="style4 style42 style78" style="margin-left:20px;"><strong>Recommend By </strong></div></td>
              <td width="195" height="64" valign="middle" style="color:#000000;"><div align="left" class="style42 style31 style58 style79 style80" style="margin-left:20px;"><strong>
                  <%out.println(recfrom);%>
              </strong></div></td>
            </tr>
            <tr>
              <td valign="middle" height="38" style="color: #2c83b0;"><div align="left" class="style4 style42 style78" style="margin-left:20px;"><strong>Recommender 's Site </strong></div></td>
              <td valign="middle" height="38" style="color:#000000;"><div align="left" class="style42 style31 style58 style79 style80" style="margin-left:20px;"><strong>
                  <%out.println(recfromsite);%>
              </strong></div></td>
            </tr>
            <tr>
              <td valign="middle" height="45" style="color: #2c83b0;"><div align="left" class="style4 style42 style78" style="margin-left:20px;"><strong>Date</strong></div></td>
              <td valign="middle" height="45" style="color:#000000;"><div align="left" class="style42 style31 style58 style79 style80" style="margin-left:20px;"><strong>
                  <%out.println(date);%>
              </strong></div></td>
            </tr>
            <tr>
              <td valign="middle" height="62" style="color: #2c83b0;">&nbsp;</td>
              <td valign="middle" height="62" style="color:#000000;">
			 <form id="form1" name="form1" method="post" action="U_FriendRecommends1.jsp">

                 <label>
				 <input type="hidden" name="des" value="<%=des%>"/>
				  <input type="hidden" name="u_name" value="<%=u_name%>"/>
				    <input type="hidden" name="u_site" value="<%=u_site%>"/>
                 <input type="submit" name="Submit" value="View Recommend Details " />
                </label>
              </form>              </td>
            </tr>
            
			<%}	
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