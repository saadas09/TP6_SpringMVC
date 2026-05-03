<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <title>Produits</title>
    <style>
        body { font-family: Arial, sans-serif; background: #f6f6f6; margin: 0; }
        .wrap { max-width: 900px; margin: 40px auto; background: #fff; padding: 24px; border-radius: 8px; box-shadow: 0 8px 24px rgba(0,0,0,0.08); }
        table { width: 100%; border-collapse: collapse; margin-top: 16px; }
        th, td { text-align: left; padding: 10px; border-bottom: 1px solid #eee; }
        .actions a { margin-right: 10px; }
        .top { display: flex; justify-content: space-between; align-items: center; }
        .btn { padding: 8px 12px; background: #0b5ed7; color: #fff; text-decoration: none; border-radius: 4px; }
        .msg { color: #b00020; margin-top: 10px; }
        a { color: #0b5ed7; text-decoration: none; }
    </style>
</head>
<body>
    <div class="wrap">
        <div class="top">
            <h2>Liste des produits</h2>
            <div>
                <a class="btn" href="${pageContext.request.contextPath}/produits/new">Ajouter</a>
                <a href="${pageContext.request.contextPath}/logout">Logout</a>
            </div>
        </div>

        <c:if test="${not empty error}">
            <div class="msg">${error}</div>
        </c:if>

        <c:choose>
            <c:when test="${empty produits}">
                <p>Aucun produit.</p>
            </c:when>
            <c:otherwise>
                <table>
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Nom</th>
                            <th>Description</th>
                            <th>Prix</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="p" items="${produits}">
                            <tr>
                                <td>${p.id}</td>
                                <td>${p.nom}</td>
                                <td>${p.description}</td>
                                <td>${p.prix}</td>
                                <td class="actions">
                                    <a href="${pageContext.request.contextPath}/produits/edit?id=${p.id}">Edit</a>
                                    <a href="${pageContext.request.contextPath}/produits/delete?id=${p.id}">Delete</a>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </c:otherwise>
        </c:choose>
    </div>
</body>
</html>
