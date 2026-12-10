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
        .alert-ok { background: #d1e7dd; color: #0f5132; padding: 10px 14px; border-radius: 6px; margin-bottom: 15px; }
        .alert-err { background: #f8d7da; color: #842029; padding: 10px 14px; border-radius: 6px; margin-bottom: 15px; }
        table { width: 100%; border-collapse: collapse; margin-top: 10px; }
        th, td { border: 1px solid #ddd; padding: 8px; text-align: left; }
        th { background: #f4f6f8; }
        button { padding: 6px 12px; cursor: pointer; }
        select { padding: 6px; }
    </style>
</head>
<body>
    <nav>
        <a href="${pageContext.request.contextPath}/groupes">Groupes</a>
        <a href="${pageContext.request.contextPath}/mon-enfant">Espace parent</a>
        <a href="${pageContext.request.contextPath}/connexion">Connexion</a>
    </nav>

    <c:if test="${not empty sessionScope.succesInscription}">
        <div class="alert-ok"><c:out value="${sessionScope.succesInscription}" /></div>
        <c:remove var="succesInscription" scope="session" />
    </c:if>
    <c:if test="${not empty sessionScope.erreurInscription}">
        <div class="alert-err"><c:out value="${sessionScope.erreurInscription}" /></div>
        <c:remove var="erreurInscription" scope="session" />
    </c:if>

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
        <h2>Inscrire un enfant dans ce groupe</h2>
        <form method="post" action="${pageContext.request.contextPath}/inscription">
            <input type="hidden" name="groupeId" value="${groupe.id}" />
            <label for="enfantId">Enfant :</label>
            <select id="enfantId" name="enfantId" required>
                <c:forEach var="e" items="${enfants}">
                    <option value="${e.id}"><c:out value="${e.prenom} ${e.nom}" /></option>
                </c:forEach>
            </select>
            <button type="submit">Inscrire</button>
        </form>
    </div>

    <div class="card">
        <h2>Enfants inscrits &amp; pointage arrivée</h2>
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
                            <th>Présence (Arrivée)</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="ins" items="${groupe.inscriptions}">
                            <tr>
                                <td><c:out value="${ins.enfant.prenom} ${ins.enfant.nom}" /></td>
                                <td>${ins.enfant.dateNaissance}</td>
                                <td>${ins.dateInscription}</td>
                                <td>
                                    <form method="post" action="${pageContext.request.contextPath}/presence" style="display:inline;">
                                        <input type="hidden" name="groupeId" value="${groupe.id}" />
                                        <input type="hidden" name="enfantId" value="${ins.enfant.id}" />
                                        <input type="hidden" name="action" value="arrivee" />
                                        <button type="submit">Pointer arrivée</button>
                                    </form>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </c:otherwise>
        </c:choose>
    </div>

    <div class="card">
        <h2>Présences enregistrées aujourd'hui</h2>
        <c:choose>
            <c:when test="${empty presences}">
                <p>Aucune présence pointée aujourd'hui pour ce groupe.</p>
            </c:when>
            <c:otherwise>
                <table>
                    <thead>
                        <tr>
                            <th>Enfant</th>
                            <th>Date</th>
                            <th>Arrivée</th>
                            <th>Départ</th>
                            <th>Action</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="p" items="${presences}">
                            <tr>
                                <td><c:out value="${p.enfant.prenom} ${p.enfant.nom}" /></td>
                                <td>${p.datePresence}</td>
                                <td>${p.heureArrivee}</td>
                                <td>
                                    <c:choose>
                                        <c:when test="${empty p.heureDepart}">En cours</c:when>
                                        <c:otherwise>${p.heureDepart}</c:otherwise>
                                    </c:choose>
                                </td>
                                <td>
                                    <c:if test="${empty p.heureDepart}">
                                        <form method="post" action="${pageContext.request.contextPath}/presence" style="display:inline;">
                                            <input type="hidden" name="groupeId" value="${groupe.id}" />
                                            <input type="hidden" name="presenceId" value="${p.id}" />
                                            <input type="hidden" name="action" value="depart" />
                                            <button type="submit">Pointer départ</button>
                                        </form>
                                    </c:if>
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
