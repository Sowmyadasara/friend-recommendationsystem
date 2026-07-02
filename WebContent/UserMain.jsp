<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
<title>End User Page</title>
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
.style16 {font-size: 21px}
.style38 {font-size: 12px}
.style39 {color: #FF9900}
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
              <td width="488"><span class="style16">Welcome To User ::<span class="style39"> <%=application.getAttribute("uname")%></span></span></td>
            </tr>
          </table>
        </div>
        <div class="image_box_01"><img src="images/templatemo_image_01.jpg" alt="Web Template" width="490" height="329" /></div>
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
    
    <div class="content_panel_3col_section">
      <div class="header_01"><span class="news_title">User Menu </span></div>
      <div class="news_section">
        <div class="news_image"> <img src="images/templatemo_image_02.jpg" alt="Free Website" /> </div>
        <div class="news_content">
          <p><a href="UserMain.jsp">Home</a><a href="ServerMain.jsp"></a></p>
          <p> <a href="U_AddPersonality.jsp">Add Personality</a></p>
		  <p> <a href="U_View_All_Personalities.jsp">View All Your Personalities</a></p>		  	 
          <p> <a href="UserProfile.jsp">View My Profile</a></p>
          <p><a href="SearchFriend.jsp" class="style38">Search Friends in Same Site </a></p>
          <p><a href="ViewRequest.jsp">Friend Requests </a></p>
          <p><a href="U_MyFriends.jsp">View My Friends </a></p>
          <p><a href="U_AddPosts.jsp">Add Posts</a></p>
          <p><a href="U_MyPosts.jsp">View My Posts </a></p>
          <p><a href="U_PostInSameSite.jsp">View Shared Posts</a> </p> 
          <p><a href="U_FriendRecommends.jsp">View Friend Recommends </a></p>
          <p><span class="style11"><a href="index.html">Log Out</a></span></p>
          <p></p>
        </div>
      </div>
      <div class="margin_bottom_30"></div>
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