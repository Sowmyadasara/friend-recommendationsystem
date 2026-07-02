<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
<title>Add Personality</title>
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
.style3 {
	color: #FFFFFF;
	font-size: 21px;
}
.style11 {color: #FF00FF;
	font-weight: bold;
}
.style53 {color: #FF0000; font-weight: bold; font-size: 14px; }
.style54 {color: #00FF00}
.style55 {color: #00FF00; font-weight: bold; font-size: 14px; }
.style56 {color: #FF00FF; font-weight: bold; font-size: 14px; }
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
              <td width="488"><p class="style3"> Add Your Personality..</p>
                <p class="style3">&nbsp;</p></td>
            </tr>
          </table>
       
        <label for="name"></label>

          <form action="U_AddPersonality1.jsp" method="post">
            <table width="502" border="0" align="center">
              <tr>
                <td width="274" height="36"><div align="justify" class="style53 style54"> Enter YourPersonality1 </div></td>
                <td width="218"><label>
                  <input type="text" id="t1" name="p1" />
                </label></td>
              </tr>
              <tr>
                <td height="51"><div align="justify" class="style55"><span class="style53 style54">Enter YourPersonality2</span></div></td>
                <td><label>
                  <input name="p2" type="text" id="p2" value="" />
                </label></td>
              </tr>
              <tr>
                <td height="50"><div align="justify" class="style55"><span class="style53 style54">Enter YourPersonality3</span></div></td>
                <td><input type="text" name="p3" /></td>
              </tr>
              <tr>
                <td height="43"><span class="style53 style54">Enter YourPersonality4</span></td>
                <td><input type="text" name="p4" /></td>
              </tr>
              <tr>
                <td height="41"><span class="style53 style54">Enter YourPersonality5</span></td>
                <td><input type="text" name="p5" /></td>
              </tr>
              <tr>
                <td height="26">&nbsp;</td>
                <td>&nbsp;</td>
              </tr>
              <tr>
                <td height="26">&nbsp;</td>
                <td><input type="submit" name="Submit" value="Add Your Personality" /></td>
              </tr>
            </table>
          </form>
          <p>&nbsp;</p>
          <p align="right"><a href="UserMain.jsp" class="style11"></a></p>
	</div>
        <p align="right"><a href="UserMain.jsp" class="style56">Back</a></p>
        <p align="justify">&nbsp;</p>
    </div>
    
    <div class="margin_bottom_20"></div>
</div> <!-- end of content panel -->
</div> <!-- end of content wrapper -->

<div id="templatemo_footer_wrapper">
<div id="templatemo_footer_panel"></div> 
</div> 
</body>
</html>