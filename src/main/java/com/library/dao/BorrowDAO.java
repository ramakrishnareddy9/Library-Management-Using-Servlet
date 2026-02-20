package com.library.dao;

import com.library.model.Borrow;
import java.util.List;

public interface BorrowDAO {
    void issueBook(Borrow borrow);

    void returnBook(Long borrowId);

    List<Borrow> getBorrowsByMember(Long memberId);

    List<Borrow> getBorrowsByMemberAndStatus(Long memberId, String status);

    List<Borrow> getBorrowHistoryByBook(Long bookId);

    List<Borrow> getOverdueBooks();

    Borrow getBorrowById(Long id);
}
