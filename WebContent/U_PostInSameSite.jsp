<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml"><head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
<title>Posts Recommends From Other Sites..</title>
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
.style67 {
	color: #FFFFFF;
	font-size: 21px;
}
.style22 {font-size: 16px; color: #FFFFFF; }
.style5 {color: #66CCFF;
	font-size: 21px;
	font-weight: bold;
}
.style54 {
	color: #009900;
	font-size: 15px;
}
.style52 {color: #FF3300}
.style70 {color: #FFFFFF}
.style71 {font-size: 15px}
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
          <table width="550" border="0" cellspacing="2" cellpadding="2">
            <tr>
              <td width="542" height="22"><p class="style67">Posts Recommends From Similar Site..</p>
              <p class="style67">&nbsp;</p></td>
            </tr>
          </table>
      </div>
        <div class="img">
          <table width="640" height="216" border="3" align="center"  cellpadding="0" cellspacing="0"  ">
            <tr>
              <td  width="31"  valign="middle" height="34" style="color: #2c83b0;"><div align="center" class="style71 style55 style52 style5"><strong>ID</strong></div></td>
              <td  width="166" valign="middle" height="34" style="color: #2c83b0;"><div align="center" class="style71 style55 style52 style5"><strong>Post Image</strong></div></td>
              <td  width="176" valign="middle" style="color: #2c83b0;"><div align="center" class="style71 style52 style55 style5"><strong>Post Name</strong></div></td>
              <td  width="138" valign="middle" height="34" style="color: #2c83b0;"><div align="center" class="style71 style52 style55 style5"><strong>Recommend By </strong></div></td>
              <td  width="113" valign="middle" height="34" style="color: #2c83b0;">&nbsp;</td>
            </tr>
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
					  
						String s1,s2,s3,s4,s5,s6,s7,user1="";
						int i=0;
						try 
						{
							String usite=(String)application.getAttribute("usite");
							String user=(String)application.getAttribute("uname");
							
											String keys = "ef50a0ef2c3e3a5f";
											byte[] keyValue = keys.getBytes();
											Key key = new SecretKeySpec(keyValue,"AES");
											Cipher c = Cipher.getInstance("AES");
											c.init(Cipher.ENCRYPT_MODE,key);
											String keyy = String.valueOf(keyValue);
							
							
							
						   	String query1="select * from postrecommend where (recommendto='"+user+"' and rectosite='"+usite+"') and recfromsite='"+usite+"'"; 
							Statement st1=connection.createStatement();
						   	ResultSet rs1=st1.executeQuery(query1);
					   		while ( rs1.next() )
					   		{
								/*i=rs.getInt(1);*/
							
								s1=rs1.getString(6);
								String by=rs1.getString(2);
								
								String encryptedTitle = new String(Base64.encode(s1.getBytes()));
								
								String query="select * from posts where title='"+encryptedTitle+"'"; 
								Statement st=connection.createStatement();
								ResultSet rs=st.executeQuery(query);
								if ( rs.next() )
								{
											i=rs.getInt(1);
											
											
											
									
											
															
												%>
            <tr>
              <td height="0" align="center"  valign="middle"><div align="center" class="style22 style5 style37 style70 style71"> 
                  <%out.println(i);%>
              </div></td>
              <td width="166" rowspan="1" align="center" valign="middle" ><div class="style22 style5 style37 style54 style71 style70" style="margin:10px 13px 10px 13px;" >
                  <input  name="image" type="image" src="images.jsp?imgid=<%=i%>" style="width:140px; height:140px;" />
              </div></td>
              <td align="center"  valign="middle"><div align="center" class="style22 style5 style20 style37 style70 style71 style70">
                  <%out.println(s1);%>
              </div></td>
              <td height="0" align="center"  valign="middle"><div align="center" class="style22 style5 style20 style37 style70 style71 style70">
                <%out.println(by);%>
              </div></td>
              <td height="0" align="center"  valign="middle"><form action="U_ImageDetails.jsp" method="post" name="form1" class="style70" id="form1">
                  <label>
                  <input type="hidden" value="<%=s1%>" name="dec_title"/>
                  <input type="hidden" value="<%=encryptedTitle%>" name="enc_title"/>
                  <input type="submit" name="Submit" value="View Details" />
                  </label>
                </form>
                  <span class="style70"></br>
                  </br>
                  </span>
                 <form action="U_PostRecommendToFriend5.jsp" method="post" name="form1" class="style70" id="form1">
	       
                  <input type="hidden" value="<%=s1%>" name="dec_title"/>
                  <input type="hidden" value="<%=encryptedTitle%>" name="enc_title"/>
				  <input type="submit" name="Submit2" value="Recommend To Site Friend" />
              </form>
                  <span class="style70"><br/>
			      </span>
                <form action="U_PostRecommendToFriend6.jsp" method="post" name="form1" class="style70" id="form1">
            
                  <input type="hidden" value="<%=s1%>" name="dec_title"/>
                  <input type="hidden" value="<%=encryptedTitle%>" name="enc_title"/>
			  </form></td>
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
            <tr>
              <td  valign="baseline" height="0">&nbsp;</td>
              <td  valign="baseline" height="0">&nbsp;</td>
              <td  valign="baseline">&nbsp;</td>
              <td  valign="baseline" height="0">&nbsp;</td>
              <td  valign="baseline" height="0">&nbsp;</td>
            </tr>
          </table>
          <p align="right">&nbsp;</p>
          <p align="center"><a href="UserMain.jsp" class="style39"><strong>Back</strong></a></p>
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