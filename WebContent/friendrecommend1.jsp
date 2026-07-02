<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Strict//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-strict.dtd">

<%@ include file="connect.jsp" %>

<%@ page import="java.util.*"%>
<%@ page import="java.text.*"%>
<%@ page import="java.util.Date"%>
<%@ page import="java.sql.*"%>
<%@ page import="com.oreilly.servlet.*,java.lang.*,java.text.SimpleDateFormat,java.io.*,javax.servlet.*, javax.servlet.http.*" %>
<%@ page import ="java.util.*,java.security.Key,java.util.Random,javax.crypto.Cipher,javax.crypto.spec.SecretKeySpec"%>
<%@ page import="org.bouncycastle.util.encoders.Base64"%>
<%@ page import="java.util.Random,java.io.PrintStream, java.io.FileOutputStream, java.io.FileInputStream, java.security.DigestInputStream, java.math.BigInteger, java.security.MessageDigest, java.io.BufferedInputStream" %>
<html>
<title>Product Recommendation</title>
<head></head>
<body>
	<center>&nbsp;</center>
	
	<%
	//String msg=null;
		try {
  				String recommendtosite=null;
				String recommendto = request.getParameter("recommendto");
				String u_site = request.getParameter("u_site");
				String to_site = request.getParameter("to_site");
				String description = request.getParameter("textarea");
				/*Statement stmt=connection.createStatement();
				String strQuery = "select site from user where  username='"+recommendto+"'";
				ResultSet rs = stmt.executeQuery(strQuery);
				if(rs.next())
				{
					 recommendtosite =rs.getString(1);
				}*/
				
				String who = request.getParameter("who");
	
				String uname = (String)application.getAttribute("uname");
				String usite = (String)application.getAttribute("usite");
				//int imgid = Integer.parseInt(p_Name);
				//out.println(img);
				
				if(recommendto.equals("Select Friend"))//"select Friend")
				{
						out.println("Please select your Friend...");
						%><br/><br/><a href="U_FriendToFriend2.jsp?who=<%=who%>">Back</a><%
				}
				
			
				else
				{
								Statement stmt1=connection.createStatement();
								String strQuery1 = "select * from friendrecommend where (((recommendto ='"+recommendto+"' and rectosite='"+to_site+"') and (recommendfrom ='"+uname+"' and recfromsite='"+usite+"'))||((recommendto ='"+uname+"' and rectosite='"+usite+"') and (recommendfrom ='"+recommendto+"' and recfromsite='"+to_site+"'))) && (u_name='"+who+"' and u_site='"+u_site+"')";
								ResultSet rs1 = stmt1.executeQuery(strQuery1);
								if(rs1.next())
								{
										
										out.println("Already Recommended this User !!");
										%><br/><br/><a href="U_MyFriends.jsp">Back</a><%
						
								}
								else
								{
											SimpleDateFormat sdfDate = new SimpleDateFormat("dd/MM/yyyy");
											SimpleDateFormat sdfTime = new SimpleDateFormat("HH:mm:ss");
											
											Date now = new Date();
											
											String strDate = sdfDate.format(now);
											String strTime = sdfTime.format(now);
											String dt = strDate + "   " + strTime;
										
										
									
										//out.println("hi");
										Statement st1 = connection.createStatement();
										String query1 ="insert into friendrecommend(recommendfrom,recfromsite,recommendto,rectosite,u_name,description,dt,u_site) values('"+uname+"','"+usite+"','"+recommendto+"','"+to_site+"','"+who+"','"+description+"','"+dt+"','"+u_site+"')";
										st1.executeUpdate(query1);
										
										
										//Retrieving Old Rank
										/*Statement stmt3=connection.createStatement();
										String strQuery3 = "select rank from products where p_name='"+p_Name+"'";
										ResultSet rs3 = stmt3.executeQuery(strQuery3);
										if(rs3.next())
										{
											int rank=rs3.getInt(1);
											
														//Rank Increase	
														if(((brand.equals("good"))&& (quality.equals("high"))) && (price.equals("cheap")))
														{		
																	int ranks=rank+2;
																	Statement st9 = connection.createStatement();
																	String query9 ="update products set rank='"+ranks+"' where  p_name='"+p_Name+"'";
																	st9.executeUpdate(query9);
														}
														else
														{
																	int ranks1=rank+1;
																	Statement st9 = connection.createStatement();
																	String query9 ="update products set rank='"+ranks1+"' where  p_name='"+p_Name+"'";
																	st9.executeUpdate(query9);
														}
																	
										}*/
										out.println("Friend Successfully Recommended..");
										%><br/><br/><a href="U_MyFriends.jsp">Back</a><%
								}						connection.close();
							}
							
		//request.setAttribute("msg",msg);
		}
      	catch(Exception e)
     	{
		out.println(e);
   		}
	
   		//response.sendRedirect("recommendlistofimages.jsp");  
	%>
		
                
</body>
</html>