package com.library.dao;

import com.library.model.Borrow;
import com.library.util.HibernateUtil;
import org.hibernate.Session;
import org.hibernate.Transaction;
import org.hibernate.query.Query;
import java.time.LocalDate;
import java.util.List;

public class BorrowDAOImpl implements BorrowDAO {

    @Override
    public void issueBook(Borrow borrow) {
        Transaction transaction = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            transaction = session.beginTransaction();
            session.persist(borrow);
            transaction.commit();
        } catch (Exception e) {
            if (transaction != null) {
                transaction.rollback();
            }
            e.printStackTrace();
        }
    }

    @Override
    public void returnBook(Long borrowId) {
        Transaction transaction = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            transaction = session.beginTransaction();
            Borrow borrow = session.get(Borrow.class, borrowId);
            if (borrow != null) {
                borrow.setStatus("RETURNED");
                session.merge(borrow);
            }
            transaction.commit();
        } catch (Exception e) {
            if (transaction != null) {
                transaction.rollback();
            }
            e.printStackTrace();
        }
    }

    @Override
    public List<Borrow> getBorrowsByMember(Long memberId) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<Borrow> query = session.createQuery("from Borrow b where b.member.memberId = :mid", Borrow.class);
            query.setParameter("mid", memberId);
            return query.getResultList();
        }
    }

    @Override
    public List<Borrow> getBorrowsByMemberAndStatus(Long memberId, String status) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<Borrow> query = session
                    .createQuery("from Borrow b where b.member.memberId = :mid and b.status = :stat", Borrow.class);
            query.setParameter("mid", memberId);
            query.setParameter("stat", status);
            return query.getResultList();
        }
    }

    @Override
    public List<Borrow> getBorrowHistoryByBook(Long bookId) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<Borrow> query = session.createQuery("from Borrow b where b.book.bookId = :bid", Borrow.class);
            query.setParameter("bid", bookId);
            return query.getResultList();
        }
    }

    @Override
    public List<Borrow> getOverdueBooks() {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<Borrow> query = session.createQuery("from Borrow b where b.dueDate < :today and b.status = 'ISSUED'",
                    Borrow.class);
            query.setParameter("today", LocalDate.now());
            return query.getResultList();
        }
    }

    @Override
    public Borrow getBorrowById(Long id) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.get(Borrow.class, id);
        }
    }
}
