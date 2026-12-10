# Projet 25 — Crèche : inscriptions et présences

Application web Jakarta EE (Servlets, JSP/JSTL, JPA/Hibernate, H2) permettant de gérer les groupes d'une crèche, les inscriptions d'enfants (avec contrôle de capacité et `rollback()` si le groupe est plein), le pointage quotidien des présences (arrivée / départ) et un espace parent sécurisé par session.

---

## Stack technique
* **Java :** 17
* **Jakarta EE :** 10 (Servlet 6.0, JSP, JSTL 3.0, JPA 3.0)
* **ORM & Base de données :** Hibernate 6.4 + H2 2.2 (`jdbc:h2:mem:creche;DB_CLOSE_DELAY=-1`, `show_sql=true`)
* **Build & Packaging :** Maven (`war` → `target/creche.war`)
* **Serveur d'application :** WildFly 27+ (ou Tomcat 10.1+)

---

## Structure du projet
* `src/main/java/com/creche/model/` : Entités JPA (`Groupe`, `Enfant`, `Inscription`, `Presence`, `Utilisateur`)
* `src/main/java/com/creche/dao/` : Couche DAO (`GroupeDAO`, `EnfantDAO`, `InscriptionDAO`, `PresenceDAO`, `UtilisateurDAO`, `JpaUtil`, `AppStartupListener`)
* `src/main/java/com/creche/servlet/` : Contrôleurs (`GroupeServlet`, `InscriptionServlet`, `PresenceServlet`, `AuthServlet`)
* `src/main/java/com/creche/filter/` : Filtres (`AuthFiltre` sur `/presence`, `JournalFiltre` sur `/*`)
* `src/main/webapp/WEB-INF/jsp/` : Vues JSP (`groupes.jsp`, `groupe.jsp`, `mon-enfant.jsp`, `connexion.jsp`)
* `src/main/resources/META-INF/persistence.xml` : Configuration JPA / H2

---

## Fonctionnalités implémentées (F1 à F7)
| Réf | Fonctionnalité | Route / Contrôleur | Vue / Réponse |
| :--- | :--- | :--- | :--- |
| **F1** | Liste des groupes | `GET /groupes` (`GroupeServlet`) | `groupes.jsp` (JPQL, `c:forEach`) |
| **F2** | Inscrire un enfant | `POST /inscription` (`InscriptionServlet`) | `sendRedirect("/groupe?id=")` (Transaction, `rollback()` si plein) |
| **F3** | Pointer une présence | `POST /presence` (`PresenceServlet`) | `sendRedirect("/groupe?id=")` (`persist()`, `doPost()`) |
| **F4** | Fiche d'un groupe | `GET /groupe?id=` (`GroupeServlet`) | `groupe.jsp` (`find()`, `c:choose`) ou `404` |
| **F5** | Espace parent | `GET /mon-enfant` (`InscriptionServlet`) | `mon-enfant.jsp` (`sessionScope.parentId`, `c:out`) |
| **F6** | Connexion | `POST /connexion` (`AuthServlet`) | `sendRedirect()` (`HttpSession`, `getSingleResult()`) |
| **F7** | Garde éducateur & journal | `AuthFiltre` (`/presence`), `JournalFiltre` (`/*`) | `sendRedirect()`, logs console (`chain.doFilter()`) |

---

## Comptes de test (initialisés au démarrage)
* **Éducateur :** `educ@creche.fr` / `1234`
* **Parent 1 (Lina & Adam Benali) :** `parent1@creche.fr` / `1234`
* **Parent 2 (Amine Nahli & Emma Dupont) :** `parent2@creche.fr` / `1234`

---

## Compilation, déploiement et accès
1. **Compiler le WAR :**
   ```bash
   mvn clean package
   ```
   Le livrable est généré dans `target/creche.war`.
2. **Déployer sur WildFly 27+ (ou Tomcat 10.1+) :**
   * Copier `target/creche.war` dans le dossier de déploiement ou démarrer depuis Eclipse (`Servers`).
3. **URLs utiles :**
   * Application : `http://localhost:8080/creche/groupes`
   * Connexion : `http://localhost:8080/creche/connexion`
   * Espace parent : `http://localhost:8080/creche/mon-enfant`
   * Console H2 : `http://localhost:8080/creche/h2-console` (`JDBC URL: jdbc:h2:mem:creche`, `User: sa`, mot de passe vide)
