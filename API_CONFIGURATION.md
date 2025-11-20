# 📡 API Configuration Guide

## ⚠️ IMPORTANT: Change IP Address

### 📍 Where to Change the IP Address

**File:** `lib/services/api_service.dart`  
**Line:** 12

```dart
static const String API_ENDPOINT = 'http://localhost:3000';
```

### 🔧 How to Change

1. Open `lib/services/api_service.dart`
2. Go to **Line 12**
3. Replace `http://localhost:3000` with your server IP

### 📝 Examples:

```dart
// Local testing
static const String API_ENDPOINT = 'http://localhost:3000';

// LAN server
static const String API_ENDPOINT = 'http://192.168.1.100:3000';

// Different port
static const String API_ENDPOINT = 'http://10.0.0.5:8080';

// Production server
static const String API_ENDPOINT = 'https://api.yourdomain.com';
```

---

## 🌐 API Endpoints

### Base URL Format
```
API_ENDPOINT + '/api/books/{action}'
```

### 📚 Available Endpoints

#### 1. Get All Books
- **Method:** `GET`
- **Endpoint:** `/api/books/all`
- **Full URL:** `http://localhost:3000/api/books/all`
- **Response:** Array of book objects

**Example Response:**
```json
[
  {
    "book_id": 1,
    "title": "Harry Potter",
    "authors": "J. K. R.",
    "publishers": "ABC Company",
    "date": "1995-09-01",
    "isbn": "123-4-56789-10",
    "status": 1,
    "borrowed_by": 1,
    "last_updated": "2025-08-20 14:34:35"
  }
]
```

#### 2. Add New Book
- **Method:** `POST`
- **Endpoint:** `/api/books/add`
- **Full URL:** `http://localhost:3000/api/books/add`
- **Request Body:** Book object (JSON)
- **Response:** `true` (boolean)

**Example Request:**
```json
{
  "title": "New Book",
  "authors": "Author Name",
  "publishers": "Publisher Name",
  "date": "2024-01-01",
  "isbn": "123-4-56789-11"
}
```

**Example Response:**
```json
true
```

#### 3. Update Book
- **Method:** `PUT`
- **Endpoint:** `/api/books/update/{bookId}`
- **Full URL:** `http://localhost:3000/api/books/update/1`
- **Request Body:** Updated book object (JSON)
- **Response:** `true` (boolean)

**Example Request:**
```json
{
  "book_id": 1,
  "title": "Updated Title",
  "authors": "Updated Author",
  "publishers": "Updated Publisher",
  "date": "2024-01-01",
  "isbn": "123-4-56789-11"
}
```

**Example Response:**
```json
true
```

#### 4. Delete Book
- **Method:** `DELETE`
- **Endpoint:** `/api/books/delete/{bookId}`
- **Full URL:** `http://localhost:3000/api/books/delete/1`
- **Response:** `true` (boolean)

**Example Response:**
```json
true
```

---

## 🔍 Testing the API

### Using Browser (GET requests only)
```
http://YOUR_IP:PORT/api/books/all
```

### Using cURL

**Get all books:**
```bash
curl http://localhost:3000/api/books/all
```

**Add a book:**
```bash
curl -X POST http://localhost:3000/api/books/add \
  -H "Content-Type: application/json" \
  -d '{
    "title": "Test Book",
    "authors": "Test Author",
    "publishers": "Test Publisher",
    "date": "2024-01-01",
    "isbn": "123-4-56789-12"
  }'
```

**Update a book:**
```bash
curl -X PUT http://localhost:3000/api/books/update/1 \
  -H "Content-Type: application/json" \
  -d '{
    "book_id": 1,
    "title": "Updated Book",
    "authors": "Updated Author",
    "publishers": "Updated Publisher",
    "date": "2024-01-01",
    "isbn": "123-4-56789-12"
  }'
```

**Delete a book:**
```bash
curl -X DELETE http://localhost:3000/api/books/delete/1
```

---

## 🐛 Debugging

The API service includes console logging for debugging:

- 📚 `Fetching books from: {url}` - When loading books
- ➕ `Adding book to: {url}` - When adding a book
- ✏️ `Updating book at: {url}` - When updating a book
- 🗑️ `Deleting book at: {url}` - When deleting a book
- ✅ `Successfully...` - On success
- ❌ `Failed...` or `Error...` - On failure

Check the Flutter console/terminal for these messages.

---

## 📋 Quick Checklist

- [ ] Changed IP address in `lib/services/api_service.dart` (Line 12)
- [ ] Server is running and accessible
- [ ] API endpoints match the format: `/api/books/{action}`
- [ ] Server returns `true` for add/update/delete operations
- [ ] Server returns array of books for `/api/books/all`
- [ ] Tested connection with browser or cURL

---

## 🚨 Common Issues

### Issue: "Failed to load books"
**Solution:** Check if server is running and IP address is correct

### Issue: "Connection refused"
**Solution:** Make sure firewall allows the port

### Issue: "404 Not Found"
**Solution:** Verify API endpoint paths match exactly

### Issue: Books not updating
**Solution:** Check server logs and ensure it returns `true` on success

---

## 📞 Support

If you encounter issues:
1. Check the Flutter console for error messages
2. Verify server is running: `curl http://YOUR_IP:PORT/api/books/all`
3. Check API endpoint format matches exactly
4. Ensure server returns correct response format

---

**Last Updated:** November 2024  
**Version:** 1.0.0
