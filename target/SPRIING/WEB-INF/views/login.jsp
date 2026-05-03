<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <title>Login</title>
    <style>
        body { font-family: Arial, sans-serif; background: #f6f6f6; margin: 0; }
        .card { max-width: 420px; margin: 80px auto; background: #fff; padding: 24px; border-radius: 8px; box-shadow: 0 8px 24px rgba(0,0,0,0.08); }
        label { display: block; margin-top: 12px; }
        input { width: 100%; padding: 8px; margin-top: 6px; }
        button { margin-top: 16px; padding: 10px 16px; border: none; background: #0b5ed7; color: #fff; cursor: pointer; }
        .msg { margin-top: 12px; color: #b00020; }
        .ok { margin-top: 12px; color: #1b6e1b; }
        a { color: #0b5ed7; text-decoration: none; }
    </style>
</head>
<body>
    <div class="card">
        <h2>Login</h2>

        <c:if test="${not empty error}">
            <div class="msg">${error}</div>
        </c:if>
        <c:if test="${not empty message}">
            <div class="ok">${message}</div>
        </c:if>

        <form action="${pageContext.request.contextPath}/login" method="post">
            <label>Username</label>
            <input type="text" name="username" required />

            <label>Mot de passe</label>
            <input type="password" name="password" required />

            <button type="submit">Se connecter</button>
        </form>

        <p>Pas de compte? <a href="${pageContext.request.contextPath}/signup">Creer un compte</a></p>
    </div>
</body>
</html>
