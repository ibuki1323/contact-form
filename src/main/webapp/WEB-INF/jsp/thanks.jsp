<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
 <%
	//お問い合わせ種別は複数あるので、配列のまま受け取る
	String[] cates = (String[]) request.getAttribute("cates");
 %>
<!DOCTYPE html>
<html>
<head>
	<meta charset="UTF-8">
	<title>完了画面</title>
	<link rel="stylesheet" href="${pageContext.request.contextPath}/css/contact.css">
</head>
<body>
	<h1>お問い合わせが完了しました</h1>
	<p>${onamae}</p>
		<p>${mail_address}</p>
		<p>${sex}</p>
		<p>
			<% if (cates != null) { for (String cate : cates) { %>
				<%= cate %><br>
			<% } }%>
		</p>
		<p>${pref}</p>
		<p style="white-space: pre-wrap;">${message}</p>
	
	<a href="${pageContext.request.contextPath}/contact/input">入力画面へ戻る</a>
</body>
</html>