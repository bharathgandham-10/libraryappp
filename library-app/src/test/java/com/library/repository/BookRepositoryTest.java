package com.library.repository;

import com.library.entity.Author;
import com.library.entity.Book;
import com.library.entity.BookAuthorDTO;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.orm.jpa.DataJpaTest;

import java.util.List;

import static org.junit.jupiter.api.Assertions.*;

@DataJpaTest
class BookRepositoryTest {

    @Autowired
    private BookRepository bookRepository;

    @Autowired
    private AuthorRepository authorRepository;

    private Author savedAuthor;

    @BeforeEach
    void setUp() {
        savedAuthor = authorRepository.save(
                new Author("Test Author", "American", 1970, "test@test.com"));

        bookRepository.save(new Book("Book One", "978-111", 2001, "Fiction", 10.0, savedAuthor));
        bookRepository.save(new Book("Book Two", "978-222", 2002, "Mystery", 12.0, savedAuthor));
    }

    @Test
    void findAll_ShouldReturnSavedBooks() {
        List<Book> books = bookRepository.findAll();
        assertEquals(2, books.size());
    }

    @Test
    void findAllBooksWithAuthorDetails_ShouldReturnInnerJoinResult() {
        List<BookAuthorDTO> result = bookRepository.findAllBooksWithAuthorDetails();

        assertFalse(result.isEmpty());
        assertEquals(2, result.size());
        result.forEach(dto -> {
            assertNotNull(dto.getBookTitle());
            assertNotNull(dto.getAuthorName());
            assertEquals("Test Author", dto.getAuthorName());
        });
    }

    @Test
    void existsByIsbn_ExistingIsbn_ShouldReturnTrue() {
        assertTrue(bookRepository.existsByIsbn("978-111"));
    }

    @Test
    void existsByIsbn_NonExistingIsbn_ShouldReturnFalse() {
        assertFalse(bookRepository.existsByIsbn("978-999"));
    }

    @Test
    void findByAuthorId_ShouldReturnBooksForAuthor() {
        List<Book> books = bookRepository.findByAuthorId(savedAuthor.getId());
        assertEquals(2, books.size());
    }

    @Test
    void findByGenre_ShouldReturnMatchingBooks() {
        List<Book> fictionBooks = bookRepository.findByGenre("Fiction");
        assertEquals(1, fictionBooks.size());
        assertEquals("Book One", fictionBooks.get(0).getTitle());
    }

    @Test
    void findAllGenres_ShouldReturnDistinctGenres() {
        List<String> genres = bookRepository.findAllGenres();
        assertEquals(2, genres.size());
        assertTrue(genres.contains("Fiction"));
        assertTrue(genres.contains("Mystery"));
    }
}
