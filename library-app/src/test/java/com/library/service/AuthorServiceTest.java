package com.library.service;

import com.library.entity.Author;
import com.library.repository.AuthorRepository;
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
class AuthorServiceTest {

    @Mock
    private AuthorRepository authorRepository;

    @InjectMocks
    private AuthorService authorService;

    private Author author1;
    private Author author2;

    @BeforeEach
    void setUp() {
        author1 = new Author("George Orwell", "British", 1903, "orwell@test.com");
        author1.setId(1L);
        author2 = new Author("J.K. Rowling", "British", 1965, "rowling@test.com");
        author2.setId(2L);
    }

    @Test
    void getAllAuthors_ShouldReturnAllAuthors() {
        when(authorRepository.findAll()).thenReturn(Arrays.asList(author1, author2));

        List<Author> result = authorService.getAllAuthors();

        assertEquals(2, result.size());
        verify(authorRepository, times(1)).findAll();
    }

    @Test
    void getAuthorById_ExistingId_ShouldReturnAuthor() {
        when(authorRepository.findById(1L)).thenReturn(Optional.of(author1));

        Optional<Author> result = authorService.getAuthorById(1L);

        assertTrue(result.isPresent());
        assertEquals("George Orwell", result.get().getName());
    }

    @Test
    void getAuthorById_NonExistingId_ShouldReturnEmpty() {
        when(authorRepository.findById(99L)).thenReturn(Optional.empty());

        Optional<Author> result = authorService.getAuthorById(99L);

        assertFalse(result.isPresent());
    }

    @Test
    void saveAuthor_NewAuthorWithUniqueEmail_ShouldSave() {
        when(authorRepository.existsByEmail("orwell@test.com")).thenReturn(false);
        when(authorRepository.save(any(Author.class))).thenReturn(author1);

        Author newAuthor = new Author("George Orwell", "British", 1903, "orwell@test.com");
        Author saved = authorService.saveAuthor(newAuthor);

        assertNotNull(saved);
        assertEquals("George Orwell", saved.getName());
        verify(authorRepository).save(newAuthor);
    }

    @Test
    void saveAuthor_DuplicateEmail_ShouldThrowException() {
        Author newAuthor = new Author("George Orwell II", "American", 1980, "orwell@test.com");
        when(authorRepository.existsByEmail("orwell@test.com")).thenReturn(true);
        when(authorRepository.findByEmail("orwell@test.com")).thenReturn(Optional.of(author1));

        assertThrows(DataIntegrityViolationException.class, () -> authorService.saveAuthor(newAuthor));
        verify(authorRepository, never()).save(any());
    }

    @Test
    void updateAuthor_ExistingId_ShouldUpdateFields() {
        Author updateData = new Author("George Orwell Updated", "British-American", 1903, "new@test.com");
        when(authorRepository.findById(1L)).thenReturn(Optional.of(author1));
        when(authorRepository.save(any(Author.class))).thenAnswer(inv -> inv.getArgument(0));

        Author result = authorService.updateAuthor(1L, updateData);

        assertEquals("George Orwell Updated", result.getName());
        assertEquals("British-American", result.getNationality());
    }

    @Test
    void updateAuthor_NonExistingId_ShouldThrowException() {
        when(authorRepository.findById(99L)).thenReturn(Optional.empty());

        assertThrows(RuntimeException.class, () ->
                authorService.updateAuthor(99L, author1));
    }

    @Test
    void deleteAuthor_ShouldCallRepositoryDeleteById() {
        doNothing().when(authorRepository).deleteById(1L);

        authorService.deleteAuthor(1L);

        verify(authorRepository, times(1)).deleteById(1L);
    }

    @Test
    void searchByName_ShouldReturnMatchingAuthors() {
        when(authorRepository.findByNameContainingIgnoreCase("Orwell"))
                .thenReturn(List.of(author1));

        List<Author> result = authorService.searchByName("Orwell");

        assertEquals(1, result.size());
        assertEquals("George Orwell", result.get(0).getName());
    }
}
