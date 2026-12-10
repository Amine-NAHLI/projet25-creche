package com.creche.dao;

import com.creche.model.Enfant;
import com.creche.model.Presence;
import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityTransaction;
import java.time.LocalDate;
import java.time.LocalTime;
import java.util.List;

public class PresenceDAO {

    public void pointerArrivee(Long enfantId) {
        EntityManager em = JpaUtil.getEntityManager();
        EntityTransaction tx = em.getTransaction();
        try {
            tx.begin();
            Enfant enfant = em.find(Enfant.class, enfantId);
            if (enfant != null) {
                Presence presence = new Presence(enfant, LocalDate.now(), LocalTime.now().withNano(0));
                em.persist(presence);
            }
            tx.commit();
        } catch (RuntimeException e) {
            if (tx.isActive()) {
                tx.rollback();
            }
            throw e;
        } finally {
            em.close();
        }
    }

    public void pointerDepart(Long presenceId) {
        EntityManager em = JpaUtil.getEntityManager();
        EntityTransaction tx = em.getTransaction();
        try {
            tx.begin();
            Presence presence = em.find(Presence.class, presenceId);
            if (presence != null && presence.getHeureDepart() == null) {
                presence.setHeureDepart(LocalTime.now().withNano(0));
            }
            tx.commit();
        } catch (RuntimeException e) {
            if (tx.isActive()) {
                tx.rollback();
            }
            throw e;
        } finally {
            em.close();
        }
    }

    public List<Presence> findByGroupeAndDate(Long groupeId, LocalDate date) {
        EntityManager em = JpaUtil.getEntityManager();
        try {
            return em.createQuery(
                    "SELECT p FROM Presence p WHERE p.datePresence = :date " +
                    "AND p.enfant.id IN (SELECT i.enfant.id FROM Inscription i WHERE i.groupe.id = :groupeId) " +
                    "ORDER BY p.heureArrivee DESC",
                    Presence.class)
                    .setParameter("date", date)
                    .setParameter("groupeId", groupeId)
                    .getResultList();
        } finally {
            em.close();
        }
    }

    public List<Presence> findByParentId(Long parentId) {
        EntityManager em = JpaUtil.getEntityManager();
        try {
            return em.createQuery(
                    "SELECT p FROM Presence p WHERE p.enfant.parent.id = :parentId " +
                    "ORDER BY p.datePresence DESC, p.heureArrivee DESC",
                    Presence.class)
                    .setParameter("parentId", parentId)
                    .getResultList();
        } finally {
            em.close();
        }
    }
}
