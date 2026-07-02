<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
<title>User Registration Status</title>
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
.style14 {color: #FF00FF}
.style16 {font-size: 14px; color: #FF00FF; }
.style18 {font-size: 16px;
	color: #00CC00;
}
.style19 {font-size: 16px; color: #33CC00; }
.style22 {color: #0066FF}
.style23 {font-size: 16px; color: #CC33FF; }
.style37 {color: #FF0000}
.style40 {color: #009900}
.style5 {color: #66CCFF;
	font-size: 21px;
	font-weight: bold;
}
.style10 {
	color: #FF00FF;
	font-weight: bold;
	font-size: 14px;
}
.style36 {font-size: 25px;
	color: #FFFFFF;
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
              <td width="488"><span class="style36">User Registration Status </span></td>
            </tr>
          </table>
       
        <label for="name">
            <%@ include file="connect.jsp" %>
            <%@ page import="java.io.*" %>
            <%@ page import="java.util.*" %>
            <%@ page import="com.oreilly.servlet.*" %>
            <%
			       
					
				    ArrayList list = new ArrayList();
					
					ServletContext context = getServletContext();
					
					String dirName =context.getRealPath("Gallery/");
					
					String paramname=null,site=null,uname=null,pass=null,email=null,mno=null,addr=null,dob=null,gender=null,pincode=null,location=null,image=null,cloud=null,bin = "";
				
					FileInputStream fs=null;
					
					File file1 = null;	
					
					try {
						MultipartRequest multi = new MultipartRequest(request, dirName,	10 * 1024 * 1024);	
						
						Enumeration params = multi.getParameterNames();
						
						while (params.hasMoreElements()) 
						{
							paramname = (String) params.nextElement();
							
							if(paramname.equalsIgnoreCase("userid"))
							{
								uname=multi.getParameter(paramname);
							}
							if(paramname.equalsIgnoreCase("pass"))
							{
								pass=multi.getParameter(paramname);
							}
							if(paramname.equalsIgnoreCase("email"))
							{
								email=multi.getParameter(paramname);
							}
							if(paramname.equalsIgnoreCase("mobile"))
							{
								mno=multi.getParameter(paramname);
							}
							if(paramname.equalsIgnoreCase("address"))
							{
								addr=multi.getParameter(paramname);
							}
							if(paramname.equalsIgnoreCase("dob"))
							{
								dob=multi.getParameter(paramname);
							} 
							if(paramname.equalsIgnoreCase("gender"))
							{
								gender=multi.getParameter(paramname);
							}
							if(paramname.equalsIgnoreCase("site"))
							{
								site=multi.getParameter(paramname);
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
							
								String ss=fPath;
								FileInputStream fis = new FileInputStream(ss);
								StringBuffer sb1=new StringBuffer();
								int i = 0;
								while ((i = fis.read()) != -1) 
								{
									if (i != -1)
									 {
										//System.out.println(i);
										String hex = Integer.toHexString(i);
										// session.put("hex",hex);
										sb1.append(hex);
										
									
										String binFragment = "";
										int iHex;
			 
										for(int i1= 0; i1 < hex.length(); i1++)
										{
											iHex = Integer.parseInt(""+hex.charAt(i1),16);
											binFragment = Integer.toBinaryString(iHex);
			
											while(binFragment.length() < 4)
											{
												binFragment = "0" + binFragment;
											}
											bin += binFragment;
							
						                }
									}	
									
								}
								
							}		
						}
						
						
		
						FileInputStream fs1 = null;
			 			String query1="select * from user  where username='"+uname+"' and site='"+site+"'"; 
						Statement st1=connection.createStatement();
						ResultSet rs1=st1.executeQuery(query1);
						
							
					if ( rs1.next() )
					   {
					   		%>
            </p>
        </label>
          <table width="503" border="0" cellspacing="2" cellpadding="2">
              <tr>
                <td width="495" height="209"><p class="style18 style22">&nbsp;</p><p class="style18 style37">User Name Already Exist.</p>
                  <p class="style18 style22">&nbsp;</p>
                  <p align="left"><a href="UserRegister.jsp" class="style16">Back</a></p>
                  <%
				
					   }
					   else
					   {
					   
					   
					   					Statement st2 = connection.createStatement();
										String query2 ="select scores from counts where sites='"+site+"'";
										ResultSet rs2=st2.executeQuery (query2);
										if(rs2.next()==true)
										{
											
												int c=rs2.getInt(1);
												int t=c+1;
												Statement st11 = connection.createStatement();
												String query11 ="update counts set scores='"+t+"' where sites='"+site+"'";
												st11.executeUpdate (query11);
												
										}
										else
										{
																						
												int tt=1;
												PreparedStatement ps1=connection.prepareStatement("insert into counts(sites,scores) values(?,?)");
												ps1.setString(1,site);
												ps1.setInt(2,tt);
												
												ps1.executeUpdate();
										
										}
											
														
					   
					   
					  String status = "Waiting";
					  String per="Assign";
PreparedStatement ps=connection.prepareStatement("insert into user(username,password,email,mobile,address,dob,gender,site,status,image,permission) values(?,?,?,?,?,?,?,?,?,?,?)");
						ps.setString(1,uname);
						ps.setString(2,pass);
						ps.setString(3,email);	
						ps.setString(4,mno);
						ps.setString(5,addr);
						ps.setString(6,dob);
						ps.setString(7,gender);
						ps.setString(8,site);
						ps.setString(9,status);
				
						ps.setBinaryStream(10, (InputStream)fs, (int)(file1.length()));	
				       
						
						if(f == 0)
							ps.setObject(10,null);
						else if(f == 12)
						{
							fs1 = (FileInputStream)list.get(0);
							ps.setBinaryStream(10,fs1,fs1.available());
						}	
						ps.setString(11,per);
						int x=ps.executeUpdate();
						if(x>0)
						{
						%>
		              <br/><br/>
                      <p class="style40">Registration Successfull.</p>
					  <p class="style19">&nbsp;</p>
                  <p align="right"><a href="index.html" class="style10">Back</a>
                    <%
			
					}}}
					catch (Exception e) 
					{
						out.println(e.getMessage());
					}
			%>
                  </p>
                </td>
              </tr>
        </table>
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