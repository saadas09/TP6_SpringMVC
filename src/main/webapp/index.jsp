<%@ page contentType="text/html; charset=UTF-8" %>
<html>
<head>
	<title>Accueil</title>
	<style>
		body { font-family: Arial, sans-serif; background: #f6f6f6; margin: 0; }
		.wrap { max-width: 640px; margin: 60px auto; background: #fff; padding: 24px; border-radius: 8px; box-shadow: 0 8px 24px rgba(0,0,0,0.08); }
		a { display: inline-block; margin-right: 12px; color: #0b5ed7; text-decoration: none; }
		a:hover { text-decoration: underline; }
	</style>
</head>
<body>
	<div class="wrap">
		<h2>Gestion des produits</h2>
		<p>Choisis une action:</p>
		<a href="${pageContext.request.contextPath}/login">Login</a>
		<a href="${pageContext.request.contextPath}/signup">Signup</a>
		<a href="${pageContext.request.contextPath}/produits">Produits</a>
	</div>
</body>
</html>
