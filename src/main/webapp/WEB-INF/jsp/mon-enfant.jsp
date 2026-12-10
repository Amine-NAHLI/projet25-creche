<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Crèche — Espace parent</title>
    <style>
        body { font-family: Arial, sans-serif; max-width: 900px; margin: 30px auto; padding: 0 15px; color: #222; }
        nav { background: #f4f6f8; padding: 10px 15px; border-radius: 6px; margin-bottom: 20px; display: flex; gap: 15px; align-items: center; }
        nav a { text-decoration: none; color: #0b5ed7; font-weight: bold; }
        .card { border: 1px solid #ddd; border-radius: 6px; padding: 15px; margin-bottom: 20px; }
        table { width: 100%; border-collapse: collapse; margin-top: 10px; }
        th, td { border: 1px solid #ddd; padding: 8px; text-align: left; }
        th { background: #f4f6f8; }
    </style>
</head>
<body>
    <nav>
        <a href="${pageContext.request.contextPath}/groupes">Groupes</a>
        <a href="${pageContext.request.contextPath}/mon-enfant">Espace parent</a>
        <a href="${pageContext.request.contextPath}/deconnexion">Déconnexion</a>
    </nav>

    <div class="card">
        <h1>Espace parent</h1>
        <p>
            <strong>Parent connecté :</strong> <c:out value="${sessionScope.utilisateur.nom}" />
            (ID session : <code><c:out value="${sessionScope.parentId}" /></code>)
        </p>
    </div>

    <div class="card">
        <h2>Mes enfants</h2>
        <table>
            <thead>
                <tr>
                    <th>Prénom</th>
                    <th>Nom</th>
                    <th>Date de naissance</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="e" items="${enfants}">
                    <tr>
                        <td><c:out value="${e.prenom}" /></td>
                        <td><c:out value="${e.nom}" /></td>
                        <td><c:out value="${e.dateNaissance}" /></td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>

    <div class="card">
        <h2>Inscriptions</h2>
        <c:choose>
            <c:when test="${empty inscriptions}">
                <p>Aucune inscription enregistrée.</p>
            </c:when>
            <c:otherwise>
                <table>
                    <thead>
                        <tr>
                            <th>Enfant</th>
                            <th>Groupe</th>
                            <th>Tranche d'âge</th>
                            <th>Date d'inscription</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="ins" items="${inscriptions}">
                            <tr>
                                <td><c:out value="${ins.enfant.prenom} ${ins.enfant.nom}" /></td>
                                <td><c:out value="${ins.groupe.nom}" /></td>
                                <td><c:out value="${ins.groupe.trancheAge}" /></td>
                                <td><c:out value="${ins.dateInscription}" /></td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </c:otherwise>
        </c:choose>
    </div>

    <div class="card">
        <h2>Historique des présences</h2>
        <c:choose>
            <c:when test="${empty presences}">
                <p>Aucune présence enregistrée.</p>
            </c:when>
            <c:otherwise>
                <table>
                    <thead>
                        <tr>
                            <th>Enfant</th>
                            <th>Date</th>
                            <th>Arrivée</th>
                            <th>Départ</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="p" items="${presences}">
                            <tr>
                                <td><c:out value="${p.enfant.prenom} ${p.enfant.nom}" /></td>
                                <td><c:out value="${p.datePresence}" /></td>
                                <td><c:out value="${p.heureArrivee}" /></td>
                                <td>
                                    <c:choose>
                                        <c:when test="${empty p.heureDepart}">En cours</c:when>
                                        <c:otherwise><c:out value="${p.heureDepart}" /></c:otherwise>
                                    </c:choose>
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
