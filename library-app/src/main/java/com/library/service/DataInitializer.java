package com.library.service;

import com.library.entity.Author;
import com.library.entity.Book;
import com.library.repository.AuthorRepository;
import com.library.repository.BookRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.CommandLineRunner;
import org.springframework.stereotype.Component;

@Component
public class DataInitializer implements CommandLineRunner {

    @Autowired
    private AuthorRepository authorRepository;

    @Autowired
    private BookRepository bookRepository;

    @Override
    public void run(String... args) throws Exception {
        if (authorRepository.count() == 0) {
            // Create 10 Authors
            Author a1 = authorRepository.save(new Author("George Orwell",      "British",    1903, "orwell@lit.com"));
            Author a2 = authorRepository.save(new Author("J.K. Rowling",       "British",    1965, "rowling@lit.com"));
            Author a3 = authorRepository.save(new Author("Haruki Murakami",    "Japanese",   1949, "murakami@lit.com"));
            Author a4 = authorRepository.save(new Author("Gabriel García Márquez", "Colombian", 1927, "garcia@lit.com"));
            Author a5 = authorRepository.save(new Author("Toni Morrison",      "American",   1931, "morrison@lit.com"));
            Author a6 = authorRepository.save(new Author("Franz Kafka",        "Czech",      1883, "kafka@lit.com"));
            Author a7 = authorRepository.save(new Author("Fyodor Dostoevsky",  "Russian",    1821, "dostoe@lit.com"));
            Author a8 = authorRepository.save(new Author("Virginia Woolf",     "British",    1882, "woolf@lit.com"));
            Author a9 = authorRepository.save(new Author("Chimamanda Adichie", "Nigerian",   1977, "adichie@lit.com"));
            Author a10= authorRepository.save(new Author("Cormac McCarthy",    "American",   1933, "mccarthy@lit.com"));

            // Create 10 Books
            bookRepository.save(new Book("Nineteen Eighty-Four",         "978-0451524935", 1949, "Dystopian",  9.99,  a1));
            bookRepository.save(new Book("Animal Farm",                  "978-0451526342", 1945, "Satire",     7.99,  a1));
            bookRepository.save(new Book("Harry Potter and the Sorcerer's Stone", "978-0439708180", 1997, "Fantasy", 12.99, a2));
            bookRepository.save(new Book("Norwegian Wood",               "978-0375704024", 1987, "Literary Fiction", 11.99, a3));
            bookRepository.save(new Book("Kafka on the Shore",           "978-1400079278", 2002, "Magical Realism", 13.99, a3));
            bookRepository.save(new Book("One Hundred Years of Solitude","978-0060883287", 1967, "Magical Realism", 14.99, a4));
            bookRepository.save(new Book("Beloved",                      "978-1400033416", 1987, "Historical Fiction", 10.99, a5));
            bookRepository.save(new Book("The Trial",                    "978-0805209990", 1925, "Absurdist",  8.99,  a6));
            bookRepository.save(new Book("Crime and Punishment",         "978-0486415871", 1866, "Psychological", 6.99, a7));
            bookRepository.save(new Book("Purple Hibiscus",              "978-1616953638", 2003, "Literary Fiction", 11.49, a9));
        }
    }
}
