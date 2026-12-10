<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Crèche — Fiche du groupe</title>
    <style>
        body { font-family: Arial, sans-serif; max-width: 900px; margin: 30px auto; padding: 0 15px; color: #222; }
        nav { background: #f4f6f8; padding: 10px 15px; border-radius: 6px; margin-bottom: 20px; display: flex; gap: 15px; }
        nav a { text-decoration: none; color: #0b5ed7; font-weight: bold; }
        .card { border: 1px solid #ddd; border-radius: 6px; padding: 15px; margin-bottom: 20px; }
        .badge-plein { color: #b02a37; font-weight: bold; }
        .badge-dispo { color: #198754; font-weight: bold; }
        table { width: 100%; border-collapse: collapse; margin-top: 10px; }
        th, td { border: 1px solid #ddd; padding: 8px; text-align: left; }
        th { background: #f4f6f8; }
    </style>
</head>
<body>
    <nav>
        <a href="${pageContext.request.contextPath}/groupes">Groupes</a>
        <a href="${pageContext.request.contextPath}/mon-enfant">Espace parent</a>
        <a href="${pageContext.request.contextPath}/connexion">Connexion</a>
    </nav>

    <div class="card">
        <h1>Groupe : <c:out value="${groupe.nom}" /></h1>
        <p><strong>Tranche d'âge :</strong> <c:out value="${groupe.trancheAge}" /></p>
        <p><strong>Effectif :</strong> ${groupe.inscriptions.size()} / ${groupe.capacite}</p>
        <p>
            <strong>État :</strong>
            <c:choose>
                <c:when test="${groupe.inscriptions.size() >= groupe.capacite}">
                    <span class="badge-plein">Groupe complet (capacité maximale atteinte)</span>
                </c:when>
                <c:otherwise>
                    <span class="badge-dispo">${groupe.capacite - groupe.inscriptions.size()} place(s) disponible(s)</span>
                </c:otherwise>
            </c:choose>
        </p>
    </div>

    <div class="card">
        <h2>Enfants inscrits</h2>
        <c:choose>
            <c:when test="${empty groupe.inscriptions}">
                <p>Aucun enfant inscrit dans ce groupe pour le moment.</p>
            </c:when>
            <c:otherwise>
                <table>
                    <thead>
                        <tr>
                            <th>Enfant</th>
                            <th>Date de naissance</th>
                            <th>Date d'inscription</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="ins" items="${groupe.inscriptions}">
                            <tr>
                                <td><c:out value="${ins.enfant.prenom} ${ins.enfant.nom}" /></td>
                                <td>${ins.enfant.dateNaissance}</td>
                                <td>${ins.dateInscription}</td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </c:otherwise>
        </c:choose>
    </div>
</body>
</html>
