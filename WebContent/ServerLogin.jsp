<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
<title>Server Login Page</title>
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
.style11 {color: #B9C322}
.style10 {	color: #FF00FF;
	font-weight: bold;
}
.style14 {color: #FFFFFF; font-weight: bold; }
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
      <table width="416" height="44" border="0" align="center" cellpadding="2" cellspacing="2">
        <tr>
          <td width="408" height="40"><div align="center">Welcome To Server Login </div>
            <p><img src="images/Login.jpg" width="149" height="103" /></p></td>
        </tr>
      </table>
    </div>
    <div class="style4">
      <div>
        <form id="form1" name="form1" method="post" action="ServerAuthentication.jsp">
          <table width="464" border="0" cellspacing="2" cellpadding="2">
            <tr>
              <td width="197" height="46" align="center" bgcolor="#FF0000"><span class="style14">
                <label for="name">Name (required)</label>
              </span> </td>
              <td width="253"><input id="name" name="userid" class="text" /></td>
            </tr>
            <tr>
              <td height="40" align="center" bgcolor="#FF0000"><span class="style14">Password (required)</span></td>
              <td><input type="password" id="pass" name="pass" class="text" /></td>
            </tr>
            <tr>
              <td>&nbsp;</td>
              <td>&nbsp;</td>
            </tr>
            <tr>
              <td>&nbsp;</td>
              <td><input name="imageField" type="submit"  class="LOGIN" id="imageField" value="Login" /></td>
            </tr>
            <tr>
              <td>&nbsp;</td>
              <td>&nbsp;</td>
            </tr>
            <tr>
              <td>&nbsp;</td>
              <td><div align="right"><a href="index.html" class="style10">Back</a></div></td>
            </tr>
          </table>
          <p>&nbsp;</p>
          <p align="right"><a href="index.html" class="style10"></a> </p>
        </form>
      </div>
    </div>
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
          <p><a href="ServerLogin.jsp">Home</a></p>
          <p><span class="style11"><a href="index.html">Index Page </a></span></p>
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