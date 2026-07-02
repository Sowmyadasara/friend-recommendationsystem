<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
<title>User Re-Login Page</title>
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
.style10 {	color: #FF00FF;
	font-weight: bold;
}
.style29 {color: #00CC00;
	font-size: 18px;
}
.style27 {color: #FF3300}
.style30 {color: #FF00FF}
.style33 {color: #FFFFFF; font-weight: bold; }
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
          <td width="408" height="40"><div align="center"><span class="style29">Invalid Login Details, Please Try Again!!</span></div></td>
        </tr>
      </table>
    </div>
    <div class="style4">
      <form id="form1" name="form1" method="post" action="UserAuthentication.jsp">
        <table width="508" border="0" align="center" cellpadding="2" cellspacing="2">
		<tr>
            <td height="40" align="center" valign="middle" bgcolor="#FF0000"><span class="style33">
              <label for="email">Select Your Social Site (required)</label>
            </span></td>
            <td><label>
              <select name="site">
                <option>Select</option>
                <option>SMN-Facebook</option>
                <option>SMN-Sina</option>
                <option>SMN-RenRen</option>
                <option>SMN-WeChat</option>
                <option>SMN-Twitter</option>
              </select>
            </label>
              </p>             </td>
          </tr>
          <tr>
            <td width="270" height="46" align="center" valign="middle" bgcolor="#FF0000"><span class="style33">
              <label for="label">Name (required)</label>
              <label for="name"></label>
            </span></td>
            <td width="224"><input id="name" name="userid" class="text" /></td>
          </tr>
          <tr>
            <td height="40" align="center" valign="middle" bgcolor="#FF0000"><span class="style33">
              <label for="email">Password (required)</label>
            </span></td>
            <td><input type="password" id="pass" name="pass" class="text" /></td>
          </tr>
          <tr>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
          </tr>
          <tr>
            <td>&nbsp;</td>
            <td><input name="imageField" type="submit"  class="LOGIN" id="imageField" value="Submit" />
              <span class="style30">New User?</span><a href="UserRegister.jsp" class="style27"> Register </a></td>
          </tr>
          <tr>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
          </tr>
          <tr>
            <td>&nbsp;</td>
            <td><div align="right"><a href="index.html" class="style10">Back</a><a href="UserRegister.jsp"></a></div></td>
          </tr>
        </table>
        <p>&nbsp;</p>
        <p align="right"><a href="index.html" class="style10"></a> </p>
      </form>
    </div>
  </div>
  <div class="content_panel_3col_section margin_right_60">
        <div class="header_01">
          <div align="justify"></div>
        </div>
        <p align="justify">&nbsp;</p>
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