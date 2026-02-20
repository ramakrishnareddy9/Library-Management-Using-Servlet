package com.library.dao;

import com.library.model.Book;
import java.util.List;

public interface BookDAO {
    void saveBook(Book book);

    void updateBook(Book book);

    void deleteBook(Long id);

    Book getBookById(Long id);

    List<Book> getAllBooks();
}
