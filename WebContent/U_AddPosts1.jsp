<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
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
<html xmlns="http://www.w3.org/1999/xhtml">
<style type="text/css">
<!--
.style58 {font-family: Arial, Helvetica, sans-serif}
-->
</style>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
<title>Adding Posts Status..</title>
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
.style41 {
	color: #FFFFFF;
	font-size: 21px;
}
.style11 {color: #FF00FF;
	font-weight: bold;
}
.style57 {	color: #FF0000;
	font-weight: bold;
}
.style59 {
	color: #FF0000;
	font-weight: bold;
	font-family: Arial, Helvetica, sans-serif;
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
          <table width="489" border="0" cellspacing="2" cellpadding="2">
            <tr>
              <td width="481"><p class="style41">Adding Posts Status..</p>
              <p class="style41">&nbsp;</p>
              <div>
                <p class="style57">&nbsp;</p>
                <p class="style59">
                  <%
			    ArrayList list = new ArrayList();
					
					ServletContext context = getServletContext();
					
					String dirName =context.getRealPath("Gallery/");
					
					String categorie=null,name=null,price=null,desc=null,image=null,bin = "", paramname=null;
					
					FileInputStream fs=null;
					
					File file1 = null;	
					try {
						String user=(String)application.getAttribute("uname");
						String site=(String)application.getAttribute("usite");
						
						MultipartRequest multi = new MultipartRequest(request, dirName,	10 * 1024 * 1024);	
						Enumeration params = multi.getParameterNames();
						while (params.hasMoreElements()) 
						{
							paramname = (String) params.nextElement();
							
							if(paramname.equalsIgnoreCase("name"))
							{
								name=multi.getParameter(paramname);
							}
							if(paramname.equalsIgnoreCase("desc"))
							{
								desc=multi.getParameter(paramname);
							}
						}
							
						int f = 0;
						Enumeration files = multi.getFileNames();	
						while (files.hasMoreElements()) 
						{
							paramname = (String) files.nextElement();
							
							if(paramname != null)
							{
								f = 1;
								image = multi.getFilesystemName(paramname);
								String fPath = context.getRealPath("Gallery\\"+image);
								file1 = new File(fPath);
								fs = new FileInputStream(file1);
								list.add(fs);
							
								
							}		
						}
						
					
		          		String keys = "ef50a0ef2c3e3a5f";
						byte[] keyValue = keys.getBytes();
						Key key = new SecretKeySpec(keyValue,"AES");
						Cipher c = Cipher.getInstance("AES");
						c.init(Cipher.ENCRYPT_MODE,key);
						String keyy = String.valueOf(keyValue);
						
						String encryptedTitle1 = new String(Base64.encode(name.getBytes()));
						
						FileInputStream fs1 = null;
			 			String query1="select * from posts  where title='"+encryptedTitle1+"' and site='"+site+"' "; 
						Statement st1=connection.createStatement();
						ResultSet rs1=st1.executeQuery(query1);
							
						if ( rs1.next() )
					   {
					   		out.print("Post Already Exist in This Name, Please Change Title !!.");
							
							
						%>
                </p>
                <p class="style59">&nbsp;</p>
                <p align="right"><a href="U_AddPosts.jsp" class="style7 style11">Back</a></p>
                <p class="style57 style58">
                  <%
						
					   }
					   else
					   {
					   
					   SimpleDateFormat sdfDate = new SimpleDateFormat("dd/MM/yyyy");
		   	           SimpleDateFormat sdfTime = new SimpleDateFormat("HH:mm:ss");

			           Date now = new Date();

			           String strDate = sdfDate.format(now);
			           String strTime = sdfTime.format(now);
			           String dt = strDate + "   " + strTime;
			
					    int rank =0;
						
				
						
						
						String encryptedTitle = new String(Base64.encode(name.getBytes()));
						String encryptedDesc = new String(Base64.encode(desc.getBytes()));
								 
					PreparedStatement ps=connection.prepareStatement("insert into posts(user,title,description,image,date,site) values(?,?,?,?,?,?)");
						
						ps.setString(1,user);
						ps.setString(2,encryptedTitle);
						ps.setString(3,encryptedDesc);	
				        ps.setBinaryStream(4, (InputStream)fs, (int)(file1.length()));	
						ps.setString(5,dt);
						ps.setString(6,site);
				   		ps.executeUpdate();
					   
						
							out.print("Post Uploaded Successfully");
									
					%>
                </p>
                <p class="style57">&nbsp; </p>
                <p align="right"><a href="U_AddPosts.jsp" class="style7 style11">Back</a></p>
                <%
				}}
					
					catch (Exception e) 
					{
						out.println(e.getMessage());
					}
			%>
                <p>&nbsp;</p>
              </div>              
              <p class="style41">&nbsp;</p></td>
            </tr>
        </table>
       
        <label for="name"></label>
      </div>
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