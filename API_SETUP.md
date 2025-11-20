# E-Library API Setup Guide

This document provides instructions for setting up the backend API server that connects to your MySQL database on Linux.

## Database Schema

Create a MySQL database with the following table structure:

```sql
CREATE DATABASE elibrary;

USE elibrary;

CREATE TABLE books (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    authors VARCHAR(255) NOT NULL,
    publishers VARCHAR(255) NOT NULL,
    date VARCHAR(50) NOT NULL,
    isbn VARCHAR(50) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);
```

## API Endpoints Required

Your backend API should implement the following REST endpoints:

### 1. Get All Books
- **Endpoint:** `GET /api/books`
- **Response:** JSON array of book objects
```json
[
  {
    "id": 1,
    "title": "Example Book",
    "authors": "John Doe",
    "publishers": "Example Publisher",
    "date": "2024-01-01",
    "isbn": "978-1234567890"
  }
]
```

### 2. Add New Book
- **Endpoint:** `POST /api/books`
- **Request Body:**
```json
{
  "title": "Example Book",
  "authors": "John Doe",
  "publishers": "Example Publisher",
  "date": "2024-01-01",
  "isbn": "978-1234567890"
}
```
- **Response:** Created book object with ID

### 3. Update Book
- **Endpoint:** `PUT /api/books/{id}`
- **Request Body:** Same as POST
- **Response:** Updated book object

### 4. Delete Book
- **Endpoint:** `DELETE /api/books/{id}`
- **Response:** Success status (200 or 204)

## Sample Node.js/Express Backend

Here's a simple example using Node.js and Express:

```javascript
const express = require('express');
const mysql = require('mysql2');
const cors = require('cors');

const app = express();
app.use(cors());
app.use(express.json());

const db = mysql.createConnection({
  host: 'localhost',
  user: 'your_mysql_user',
  password: 'your_mysql_password',
  database: 'elibrary'
});

// Get all books
app.get('/api/books', (req, res) => {
  db.query('SELECT * FROM books', (err, results) => {
    if (err) return res.status(500).json({ error: err.message });
    res.json(results);
  });
});

// Add book
app.post('/api/books', (req, res) => {
  const { title, authors, publishers, date, isbn } = req.body;
  db.query(
    'INSERT INTO books (title, authors, publishers, date, isbn) VALUES (?, ?, ?, ?, ?)',
    [title, authors, publishers, date, isbn],
    (err, result) => {
      if (err) return res.status(500).json({ error: err.message });
      res.json({ id: result.insertId, ...req.body });
    }
  );
});

// Update book
app.put('/api/books/:id', (req, res) => {
  const { id } = req.params;
  const { title, authors, publishers, date, isbn } = req.body;
  db.query(
    'UPDATE books SET title=?, authors=?, publishers=?, date=?, isbn=? WHERE id=?',
    [title, authors, publishers, date, isbn, id],
    (err) => {
      if (err) return res.status(500).json({ error: err.message });
      res.json({ id, ...req.body });
    }
  );
});

// Delete book
app.delete('/api/books/:id', (req, res) => {
  const { id } = req.params;
  db.query('DELETE FROM books WHERE id=?', [id], (err) => {
    if (err) return res.status(500).json({ error: err.message });
    res.status(204).send();
  });
});

app.listen(3000, () => {
  console.log('API server running on port 3000');
});
```

## Configuration

After setting up your backend API:

1. Open `lib/services/api_service.dart`
2. Update the `baseUrl` constant with your Linux server IP and port:
   ```dart
   static const String baseUrl = 'http://YOUR_LINUX_SERVER_IP:PORT/api';
   ```
   Example: `'http://192.168.1.100:3000/api'`

## CORS Configuration

Make sure your backend API allows CORS requests from your Flutter web application domain.

## Testing

You can test your API endpoints using tools like:
- Postman
- curl
- Thunder Client (VS Code extension)

Example curl command:
```bash
curl -X GET http://localhost:3000/api/books
```
