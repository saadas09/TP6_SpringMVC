<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <title>Produit</title>
    <style>
        body { font-family: Arial, sans-serif; background: #f6f6f6; margin: 0; }
        .card { max-width: 600px; margin: 60px auto; background: #fff; padding: 24px; border-radius: 8px; box-shadow: 0 8px 24px rgba(0,0,0,0.08); }
        label { display: block; margin-top: 12px; }
        input, textarea { width: 100%; padding: 8px; margin-top: 6px; }
        button { margin-top: 16px; padding: 10px 16px; border: none; background: #0b5ed7; color: #fff; cursor: pointer; }
        .msg { margin-top: 12px; color: #b00020; }
        a { color: #0b5ed7; text-decoration: none; }
    </style>
</head>
<body>
    <div class="card">
        <c:choose>
            <c:when test="${mode eq 'edit'}">
                <h2>Modifier produit</h2>
                <c:set var="formAction" value="${pageContext.request.contextPath}/produits/update" />
            </c:when>
            <c:otherwise>
                <h2>Ajouter produit</h2>
                <c:set var="formAction" value="${pageContext.request.contextPath}/produits" />
            </c:otherwise>
        </c:choose>

        <c:if test="${not empty error}">
            <div class="msg">${error}</div>
        </c:if>

        <form action="${formAction}" method="post">
            <c:if test="${mode eq 'edit'}">
                <input type="hidden" name="id" value="${produit.id}" />
            </c:if>

            <label>Nom</label>
            <input type="text" name="nom" value="${produit.nom}" required />

            <label>Description</label>
            <textarea name="description" rows="3">${produit.description}</textarea>

            <label>Prix</label>
            <input type="number" step="0.01" name="prix" value="${produit.prix}" required />

            <button type="submit">Enregistrer</button>
        </form>

        <p><a href="${pageContext.request.contextPath}/produits">Retour</a></p>
    </div>
</body>
</html>
