<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Crèche — Connexion</title>
    <style>
        body { font-family: Arial, sans-serif; max-width: 600px; margin: 30px auto; padding: 0 15px; color: #222; }
        nav { background: #f4f6f8; padding: 10px 15px; border-radius: 6px; margin-bottom: 20px; display: flex; gap: 15px; }
        nav a { text-decoration: none; color: #0b5ed7; font-weight: bold; }
        .card { border: 1px solid #ddd; border-radius: 6px; padding: 20px; margin-bottom: 20px; }
        .alert-err { background: #f8d7da; color: #842029; padding: 10px 14px; border-radius: 6px; margin-bottom: 15px; }
        .form-group { margin-bottom: 12px; }
        label { display: block; margin-bottom: 4px; font-weight: bold; }
        input { width: 100%; padding: 8px; box-sizing: border-box; }
        button { padding: 8px 16px; background: #0b5ed7; color: #fff; border: none; border-radius: 4px; cursor: pointer; }
        .hint { background: #eef4ff; padding: 12px; border-radius: 6px; font-size: 0.9em; }
    </style>
</head>
<body>
    <nav>
        <a href="${pageContext.request.contextPath}/groupes">Groupes</a>
        <a href="${pageContext.request.contextPath}/mon-enfant">Espace parent</a>
        <a href="${pageContext.request.contextPath}/connexion">Connexion</a>
    </nav>

    <div class="card">
        <h1>Connexion</h1>

        <c:if test="${not empty erreur}">
            <div class="alert-err"><c:out value="${erreur}" /></div>
        </c:if>
        <c:if test="${not empty sessionScope.erreurAuth}">
            <div class="alert-err"><c:out value="${sessionScope.erreurAuth}" /></div>
            <c:remove var="erreurAuth" scope="session" />
        </c:if>

        <form method="post" action="${pageContext.request.contextPath}/connexion">
            <div class="form-group">
                <label for="email">Email</label>
                <input type="email" id="email" name="email" required />
            </div>
            <div class="form-group">
                <label for="motDePasse">Mot de passe</label>
                <input type="password" id="motDePasse" name="motDePasse" required />
            </div>
            <button type="submit">Se connecter</button>
        </form>
    </div>

    <div class="hint">
        <strong>Comptes de test :</strong>
        <ul>
            <li><strong>Éducateur :</strong> <code>educ@creche.fr</code> / <code>1234</code></li>
            <li><strong>Parent 1 (Lina &amp; Adam Benali) :</strong> <code>parent1@creche.fr</code> / <code>1234</code></li>
            <li><strong>Parent 2 (Amine Nahli &amp; Emma Dupont) :</strong> <code>parent2@creche.fr</code> / <code>1234</code></li>
        </ul>
    </div>
</body>
</html>
