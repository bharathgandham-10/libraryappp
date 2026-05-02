package com.library.service;

import com.library.entity.Author;
import com.library.entity.Book;
import com.library.entity.BookAuthorDTO;
import com.library.repository.BookRepository;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;
import org.springframework.dao.DataIntegrityViolationException;

import java.util.Arrays;
import java.util.List;
import java.util.Optional;

import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.Mockito.*;

@ExtendWith(MockitoExtension.class)
class BookServiceTest {

    @Mock
    private BookRepository bookRepository;

    @InjectMocks
    private BookService bookService;

    private Author author;
    private Book book1;
    private Book book2;

    @BeforeEach
    void setUp() {
        author = new Author("George Orwell", "British", 1903, "orwell@test.com");
        author.setId(1L);

        book1 = new Book("Nineteen Eighty-Four", "978-0451524935", 1949, "Dystopian", 9.99, author);
        book1.setId(1L);

        book2 = new Book("Animal Farm", "978-0451526342", 1945, "Satire", 7.99, author);
        book2.setId(2L);
    }

    @Test
    void getAllBooks_ShouldReturnAllBooks() {
        when(bookRepository.findAll()).thenReturn(Arrays.asList(book1, book2));

        List<Book> result = bookService.getAllBooks();

        assertEquals(2, result.size());
        verify(bookRepository, times(1)).findAll();
    }

    @Test
    void getBookById_ExistingId_ShouldReturnBook() {
        when(bookRepository.findById(1L)).thenReturn(Optional.of(book1));

        Optional<Book> result = bookService.getBookById(1L);

        assertTrue(result.isPresent());
        assertEquals("Nineteen Eighty-Four", result.get().getTitle());
    }

    @Test
    void saveBook_NewBookWithUniqueIsbn_ShouldSave() {
        when(bookRepository.existsByIsbn("978-0451524935")).thenReturn(false);
        when(bookRepository.save(any(Book.class))).thenReturn(book1);

        Book newBook = new Book("Nineteen Eighty-Four", "978-0451524935", 1949, "Dystopian", 9.99, author);
        Book saved = bookService.saveBook(newBook);

        assertNotNull(saved);
        assertEquals("Nineteen Eighty-Four", saved.getTitle());
    }

    @Test
    void saveBook_DuplicateIsbn_ShouldThrowException() {
        Book newBook = new Book("Copy", "978-0451524935", 2000, "Fiction", 5.0, author);
        when(bookRepository.existsByIsbn("978-0451524935")).thenReturn(true);

        assertThrows(DataIntegrityViolationException.class, () -> bookService.saveBook(newBook));
        verify(bookRepository, never()).save(any());
    }

    @Test
    void updateBook_ExistingId_ShouldUpdate() {
        Book updatedData = new Book("1984 Updated", "978-0451524935", 1949, "Dystopian Fiction", 12.99, author);
        when(bookRepository.findById(1L)).thenReturn(Optional.of(book1));
        when(bookRepository.save(any(Book.class))).thenAnswer(inv -> inv.getArgument(0));

        Book result = bookService.updateBook(1L, updatedData);

        assertEquals("1984 Updated", result.getTitle());
        assertEquals("Dystopian Fiction", result.getGenre());
    }

    @Test
    void updateBook_NonExistingId_ShouldThrowException() {
        when(bookRepository.findById(99L)).thenReturn(Optional.empty());

        assertThrows(RuntimeException.class, () -> bookService.updateBook(99L, book1));
    }

    @Test
    void getAllBooksWithAuthors_ShouldReturnDTOList() {
        BookAuthorDTO dto = new BookAuthorDTO(1L, "1984", "978-0", 1949, "Dystopian",
                9.99, 1L, "George Orwell", "British");
        when(bookRepository.findAllBooksWithAuthorDetails()).thenReturn(List.of(dto));

        List<BookAuthorDTO> result = bookService.getAllBooksWithAuthors();

        assertEquals(1, result.size());
        assertEquals("1984", result.get(0).getBookTitle());
        assertEquals("George Orwell", result.get(0).getAuthorName());
    }

    @Test
    void getBooksByAuthor_ShouldReturnBooksForAuthor() {
        when(bookRepository.findByAuthorId(1L)).thenReturn(Arrays.asList(book1, book2));

        List<Book> result = bookService.getBooksByAuthor(1L);

        assertEquals(2, result.size());
    }
}
