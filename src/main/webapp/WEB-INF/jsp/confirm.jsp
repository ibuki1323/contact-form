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
	<title>確認画面</title>
	<link rel="stylesheet" href="${pageContext.request.contextPath}/css/contact.css">
</head>
<body>
	<form action="${pageContext.request.contextPath}/contact/thanks" method="post">
		<h1>お問い合わせ内容の確認</h1>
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
		<input type="hidden" name="onamae" value="${onamae}">
		<input type="hidden" name="mail_address" value="${mail_address}">
		<input type="hidden" name="sex" value="${sex}">
			<% if (cates != null) { for (String cate : cates) { %>
            <input type="hidden" name="cates" value="<%= cate %>">
			<% } }%>
		<input type="hidden" name="pref" value="${pref}">
		<input type="hidden" name="message" value="${message}">	
		<button type="submit">送信</button>
	</form>
</body>
</html>