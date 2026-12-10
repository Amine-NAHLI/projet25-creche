package com.creche.dao;

import com.creche.model.Enfant;
import com.creche.model.Groupe;
import com.creche.model.Inscription;
import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityTransaction;
import java.time.LocalDate;
import java.util.List;

public class InscriptionDAO {

    /**
     * Inscrit un enfant dans un groupe dans une transaction.
     * Déclenche un rollback() si le groupe a déjà atteint sa capacité maximale.
     *
     * @return true si l'inscription a réussi, false si le groupe est plein ou invalide.
     */
    public boolean inscrire(Long enfantId, Long groupeId) {
        EntityManager em = JpaUtil.getEntityManager();
        EntityTransaction tx = em.getTransaction();
        try {
            tx.begin();
            Groupe groupe = em.find(Groupe.class, groupeId);
            Enfant enfant = em.find(Enfant.class, enfantId);
            if (groupe == null || enfant == null) {
                tx.rollback();
                return false;
            }

            Long effectif = em.createQuery(
                    "SELECT COUNT(i) FROM Inscription i WHERE i.groupe.id = :groupeId",
                    Long.class)
                    .setParameter("groupeId", groupeId)
                    .getSingleResult();

            if (effectif >= groupe.getCapacite()) {
                tx.rollback();
                return false;
            }

            Inscription inscription = new Inscription(enfant, groupe, LocalDate.now());
            em.persist(inscription);
            tx.commit();
            return true;
        } catch (RuntimeException e) {
            if (tx.isActive()) {
                tx.rollback();
            }
            throw e;
        } finally {
            em.close();
        }
    }

    public List<Inscription> findByParentId(Long parentId) {
        EntityManager em = JpaUtil.getEntityManager();
        try {
            return em.createQuery(
                    "SELECT i FROM Inscription i WHERE i.enfant.parent.id = :parentId ORDER BY i.dateInscription DESC",
                    Inscription.class)
                    .setParameter("parentId", parentId)
                    .getResultList();
        } finally {
            em.close();
        }
    }
}
