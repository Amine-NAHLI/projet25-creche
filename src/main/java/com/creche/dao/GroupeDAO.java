package com.creche.dao;

import com.creche.model.Groupe;
import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityTransaction;
import java.util.List;

public class GroupeDAO {

    public List<Groupe> findAll() {
        EntityManager em = JpaUtil.getEntityManager();
        try {
            return em.createQuery("SELECT g FROM Groupe g ORDER BY g.id", Groupe.class)
                     .getResultList();
        } finally {
            em.close();
        }
    }

    public Groupe findById(Long id) {
        if (id == null) {
            return null;
        }
        EntityManager em = JpaUtil.getEntityManager();
        try {
            return em.find(Groupe.class, id);
        } finally {
            em.close();
        }
    }

    public void save(Groupe groupe) {
        EntityManager em = JpaUtil.getEntityManager();
        EntityTransaction tx = em.getTransaction();
        try {
            tx.begin();
            em.persist(groupe);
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
