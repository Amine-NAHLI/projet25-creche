package com.creche.dao;

import com.creche.model.Enfant;
import com.creche.model.Groupe;
import com.creche.model.Utilisateur;
import jakarta.servlet.ServletContextEvent;
import jakarta.servlet.ServletContextListener;
import jakarta.servlet.annotation.WebListener;
import java.time.LocalDate;

@WebListener
public class AppStartupListener implements ServletContextListener {

    @Override
    public void contextInitialized(ServletContextEvent sce) {
        JpaUtil.init();
        seedIfEmpty();
    }

    @Override
    public void contextDestroyed(ServletContextEvent sce) {
        JpaUtil.close();
    }

    private void seedIfEmpty() {
        GroupeDAO groupeDAO = new GroupeDAO();
        if (!groupeDAO.findAll().isEmpty()) {
            return;
        }

        UtilisateurDAO utilisateurDAO = new UtilisateurDAO();
        Utilisateur educateur = new Utilisateur("educ@creche.fr", "1234", "Sophie Martin (Éducatrice)", "EDUCATEUR");
        Utilisateur parent1 = new Utilisateur("parent1@creche.fr", "1234", "Karim Benali", "PARENT");
        Utilisateur parent2 = new Utilisateur("parent2@creche.fr", "1234", "Claire Dupont", "PARENT");
        utilisateurDAO.save(educateur);
        utilisateurDAO.save(parent1);
        utilisateurDAO.save(parent2);

        Groupe bebes = new Groupe("Bébés", "0 - 1 an", 2);
        Groupe moyens = new Groupe("Moyens", "1 - 2 ans", 3);
        Groupe grands = new Groupe("Grands", "2 - 3 ans", 4);
        groupeDAO.save(bebes);
        groupeDAO.save(moyens);
        groupeDAO.save(grands);

        EnfantDAO enfantDAO = new EnfantDAO();
        Enfant e1 = new Enfant("Benali", "Lina", LocalDate.of(2025, 11, 10), parent1);
        Enfant e2 = new Enfant("Nahli", "Amine", LocalDate.of(2025, 9, 5), parent2);
        Enfant e3 = new Enfant("Benali", "Adam", LocalDate.of(2024, 6, 20), parent1);
        Enfant e4 = new Enfant("Dupont", "Emma", LocalDate.of(2023, 4, 15), parent2);
        enfantDAO.save(e1);
        enfantDAO.save(e2);
        enfantDAO.save(e3);
        enfantDAO.save(e4);

        InscriptionDAO inscriptionDAO = new InscriptionDAO();
        inscriptionDAO.inscrire(e1.getId(), bebes.getId());
        inscriptionDAO.inscrire(e3.getId(), moyens.getId());

        PresenceDAO presenceDAO = new PresenceDAO();
        presenceDAO.pointerArrivee(e1.getId());
    }
}
