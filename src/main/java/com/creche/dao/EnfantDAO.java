package com.creche.dao;

import com.creche.model.Enfant;
import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityTransaction;
import java.util.List;

public class EnfantDAO {

    public List<Enfant> findAll() {
        EntityManager em = JpaUtil.getEntityManager();
        try {
            return em.createQuery("SELECT e FROM Enfant e ORDER BY e.nom, e.prenom", Enfant.class)
                     .getResultList();
        } finally {
            em.close();
        }
    }

    public Enfant findById(Long id) {
        if (id == null) {
            return null;
        }
        EntityManager em = JpaUtil.getEntityManager();
        try {
            return em.find(Enfant.class, id);
        } finally {
            em.close();
        }
    }

    public List<Enfant> findByParentId(Long parentId) {
        EntityManager em = JpaUtil.getEntityManager();
        try {
            return em.createQuery(
                    "SELECT e FROM Enfant e WHERE e.parent.id = :parentId ORDER BY e.prenom",
                    Enfant.class)
                    .setParameter("parentId", parentId)
                    .getResultList();
        } finally {
            em.close();
        }
    }

    public void save(Enfant enfant) {
        EntityManager em = JpaUtil.getEntityManager();
        EntityTransaction tx = em.getTransaction();
        try {
            tx.begin();
            em.persist(enfant);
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
}
