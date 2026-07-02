<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
<title>User Registration Page</title>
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
.style30 {color: #FF00FF}
.style28 {font-size: 25px;
	color: #CCCC00;
}
.style29 {color: #FF0000}
.style33 {color: #66CCFF}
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
      <table width="488" height="44" border="0" align="center" cellpadding="2" cellspacing="2">
        <tr>
          <td width="480" height="40"><div align="center">
            <p class="style28">Welcome To User Registration</p>
            <p class="style28"><img src="images/Register.png" width="168" height="100" /> </p>
          </div></td>
        </tr>
      </table>
    </div>
    <div class="style4">
      <form action="UserRegisterAuthentication.jsp" method="post" id="" enctype="multipart/form-data">
        <label for="name"><span class="style33">User Name (required)</span></label>
        <p class="style33">
          <input id="name" name="userid" class="text" />
        </p>
        <span class="style33">
        <label for="password">Password (required)</label>
        </span>
        <p class="style33">
          <input type="password" id="password" name="pass" class="text" />
        </p>
        <span class="style33">
        <label for="email">Email Address (required)</label>
        </span>
        <p class="style33">
          <input id="email" name="email" class="text" />
        </p>
        <span class="style33">
        <label for="mobile">Mobile Number (required)</label>
        </span>
        <p class="style33">
          <input id="mobile" name="mobile" class="text" />
        </p>
        <span class="style33">
        <label for="address">Your Address</label>
        </span>
        <p class="style33">
          <textarea id="address" name="address" rows="2" cols="50"></textarea>
        </p>
        <span class="style33">
        <label for="dob">Date of Birth (required)<br />
        </label>
        </span>
        <p class="style33">
          <input id="dob" name="dob" class="text" />
        </p>
        <span class="style33">
        <label for="gender">Select Gender (required)</label>
        </span>
        <p class="style33">
          <select id="s1" name="gender" style="width:480px;" class="style29">
            <option>--Select--</option>
            <option>MALE</option>
            <option>FEMALE</option>
          </select>
        </p>
        <p class="style33">&nbsp;</p>
        <span class="style33">
  
     
    
          <label for="pic">Select Profile Picture(required)</label>
	      </span>
          <input type="file" id="pic" name="pic" class="text" />
         
        <p class="style33">&nbsp;</p>
       <span class="style33">Select Social Site (required) </span>
          <label>
            <select name="site">
              <option>PersoNet</option>
          </select>
          </label>
                </p>
        <p align="left" class="style33"><br />
          <input name="submit" type="submit" value="REGISTER" /></p>
        <p align="right" class="style30">
      </form>
      <div align="right"><a href="index.html" class="style30"><strong>Back</strong></a>
        </p>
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
    
    <div class="margin_bottom_20"></div>
</div> <!-- end of content panel -->
</div> <!-- end of content wrapper -->

<div id="templatemo_footer_wrapper">
<div id="templatemo_footer_panel"></div> 
</div> 
</body>
</html>