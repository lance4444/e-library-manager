const express = require('express');
const cors = require('cors');
const app = express();
const PORT = 3000;

// Middleware
app.use(cors());
app.use(express.json());

// Mock database
let books = [
  {
    book_id: 1,
    title: "Harry Potter and the Philosopher's Stone",
    authors: "J. K. Rowling",
    publishers: "Bloomsbury Publishing",
    date: "1997-06-26",
    isbn: "978-0-7475-3269-9",
    status: 1,
    borrowed_by: null,
    last_updated: "2024-11-15 00:00:00"
  },
  {
    book_id: 2,
    title: "The Lord of the Rings",
    authors: "J. R. R. Tolkien",
    publishers: "Allen & Unwin",
    date: "1954-07-29",
    isbn: "978-0-618-00222-1",
    status: 1,
    borrowed_by: null,
    last_updated: "2024-11-15 00:00:00"
  },
  {
    book_id: 3,
    title: "To Kill a Mockingbird",
    authors: "Harper Lee",
    publishers: "J. B. Lippincott & Co.",
    date: "1960-07-11",
    isbn: "978-0-06-112008-4",
    status: 1,
    borrowed_by: null,
    last_updated: "2024-11-15 00:00:00"
  },
  {
    book_id: 4,
    title: "1984",
    authors: "George Orwell",
    publishers: "Secker & Warburg",
    date: "1949-06-08",
    isbn: "978-0-452-28423-4",
    status: 1,
    borrowed_by: null,
    last_updated: "2024-11-15 00:00:00"
  },
  {
    book_id: 5,
    title: "Pride and Prejudice",
    authors: "Jane Austen",
    publishers: "T. Egerton",
    date: "1813-01-28",
    isbn: "978-0-14-143951-8",
    status: 1,
    borrowed_by: null,
    last_updated: "2024-11-15 00:00:00"
  }
];

let nextId = 6;

// API Routes

// GET /api/books/all - Get all books
app.get('/api/books/all', (req, res) => {
  console.log('📚 GET /api/books/all - Fetching all books');
  res.json(books);
});

// POST /api/books/add - Add a new book
app.post('/api/books/add', (req, res) => {
  console.log('➕ POST /api/books/add - Adding new book');
  const newBook = {
    book_id: nextId++,
    ...req.body,
    status: 1,
    borrowed_by: null,
    last_updated: new Date().toISOString().slice(0, 19).replace('T', ' ')
  };
  books.push(newBook);
  console.log('✅ Book added:', newBook.title);
  res.json(true);
});

// PUT /api/books/update/:id - Update a book
app.put('/api/books/update/:id', (req, res) => {
  const bookId = parseInt(req.params.id);
  console.log(`✏️ PUT /api/books/update/${bookId} - Updating book`);
  
  const index = books.findIndex(b => b.book_id === bookId);
  if (index !== -1) {
    books[index] = {
      ...books[index],
      ...req.body,
      book_id: bookId,
      last_updated: new Date().toISOString().slice(0, 19).replace('T', ' ')
    };
    console.log('✅ Book updated:', books[index].title);
    res.json(true);
  } else {
    console.log('❌ Book not found');
    res.status(404).json(false);
  }
});

// DELETE /api/books/delete/:id - Delete a book
app.delete('/api/books/delete/:id', (req, res) => {
  const bookId = parseInt(req.params.id);
  console.log(`🗑️ DELETE /api/books/delete/${bookId} - Deleting book`);
  
  const index = books.findIndex(b => b.book_id === bookId);
  if (index !== -1) {
    const deletedBook = books.splice(index, 1)[0];
    console.log('✅ Book deleted:', deletedBook.title);
    res.json(true);
  } else {
    console.log('❌ Book not found');
    res.status(404).json(false);
  }
});

// Start server
app.listen(PORT, () => {
  console.log('');
  console.log('='.repeat(60));
  console.log('📚 E-Library Mock API Server');
  console.log('='.repeat(60));
  console.log(`🚀 Server running on: http://localhost:${PORT}`);
  console.log(`📖 Books endpoint: http://localhost:${PORT}/api/books/all`);
  console.log(`📊 Total books in database: ${books.length}`);
  console.log('='.repeat(60));
  console.log('');
  console.log('Available endpoints:');
  console.log('  GET    /api/books/all');
  console.log('  POST   /api/books/add');
  console.log('  PUT    /api/books/update/:id');
  console.log('  DELETE /api/books/delete/:id');
  console.log('');
  console.log('Press Ctrl+C to stop the server');
  console.log('='.repeat(60));
  console.log('');
});
