<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Crèche — Liste des groupes</title>
    <style>
        body { font-family: Arial, sans-serif; max-width: 900px; margin: 30px auto; padding: 0 15px; color: #222; }
        nav { background: #f4f6f8; padding: 10px 15px; border-radius: 6px; margin-bottom: 20px; display: flex; gap: 15px; }
        nav a { text-decoration: none; color: #0b5ed7; font-weight: bold; }
        table { width: 100%; border-collapse: collapse; margin-top: 15px; }
        th, td { border: 1px solid #ddd; padding: 10px; text-align: left; }
        th { background: #0b5ed7; color: #fff; }
        .badge-plein { color: #b02a37; font-weight: bold; }
        .badge-dispo { color: #198754; font-weight: bold; }
    </style>
</head>
<body>
    <nav>
        <a href="${pageContext.request.contextPath}/groupes">Groupes</a>
        <a href="${pageContext.request.contextPath}/mon-enfant">Espace parent</a>
        <a href="${pageContext.request.contextPath}/connexion">Connexion</a>
    </nav>

    <h1>Liste des groupes de la crèche</h1>

    <table>
        <thead>
            <tr>
                <th>ID</th>
                <th>Nom du groupe</th>
                <th>Tranche d'âge</th>
                <th>Effectif / Capacité</th>
                <th>Statut</th>
                <th>Action</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach var="g" items="${groupes}">
                <tr>
                    <td>${g.id}</td>
                    <td><c:out value="${g.nom}" /></td>
                    <td><c:out value="${g.trancheAge}" /></td>
                    <td>${g.inscriptions.size()} / ${g.capacite}</td>
                    <td>
                        <c:choose>
                            <c:when test="${g.inscriptions.size() >= g.capacite}">
                                <span class="badge-plein">Complet</span>
                            </c:when>
                            <c:otherwise>
                                <span class="badge-dispo">Places disponibles</span>
                            </c:otherwise>
                        </c:choose>
                    </td>
                    <td>
                        <a href="${pageContext.request.contextPath}/groupe?id=${g.id}">Voir la fiche</a>
                    </td>
                </tr>
            </c:forEach>
        </tbody>
    </table>
</body>
</html>
