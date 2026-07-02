
<%@ include file="connect.jsp"%>

<%
try
{
ResultSet rs=connection.createStatement().executeQuery("select count(*),u_name from friendrecommend group by u_name");
%><html>
<head>
<title>Response Results</title>
<script type="text/javascript" src="sources/jscharts.js"></script>
</head>
<body>
<div id="graph">Loading graph...</div>
<script type="text/javascript">
var myData=new Array();
var colors=[];

<%
	int i=0;
	
	String s1=null,s2=null;
	
	while(rs.next())
	{
	 s1=rs.getString(2);
	int s3=Integer.parseInt(rs.getString(1));
	
	%>
	
	myData["<%=i%>"]=["<%= s1%>",<%= s3%>];
        
	<%
	i++;}
	%>
	
	var myChart = new JSChart('graph', 'bar');
	myChart.setDataArray(myData);
	myChart.setBarColor('#FFFFFF');
	myChart.setBarOpacity(0.8);
	myChart.setBarBorderColor('#FFFFFF');
	myChart.setBarValues(true);
	myChart.setTitleColor('#FFFFFF');
	myChart.setAxisColor('#FFFFFF');
	myChart.setAxisValuesColor('#FFFFFF');
	myChart.draw();
	
</script>

</body>
</html>
<%
}
catch(Exception e)
{
e.printStackTrace();
}
%>

