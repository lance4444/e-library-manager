# Quick Start Guide - E-Library Manager

## 🚀 Get Started in 5 Minutes

### Step 1: Configure API Endpoint (REQUIRED)

Open `lib/services/api_service.dart` and update line 7:

```dart
static const String baseUrl = 'http://YOUR_LINUX_SERVER_IP:PORT/api';
```

**Example:**
```dart
static const String baseUrl = 'http://192.168.1.100:3000/api';
```

### Step 2: Ensure Backend is Running

Your Linux server must have:
- ✅ MySQL database running
- ✅ Backend API server running
- ✅ Database table created (see API_SETUP.md)

### Step 3: Run the Application

```bash
flutter run -d chrome
```

## 📱 Using the App

### Navigation
1. Click **☰** (hamburger menu) in top-left corner
2. Select a page:
   - **Home** - Welcome page
   - **Add Book** - Add new books
   - **All Books** - View/edit/delete books

### Add a Book
1. Go to "Add Book" page
2. Fill in all fields:
   - Title
   - Authors (comma-separated)
   - Publishers
   - Date (click calendar icon)
   - ISBN
3. Click "Add Book"

### Edit a Book
1. Go to "All Books" page
2. Click ✏️ (edit icon) on any book
3. Modify fields
4. Click "Save"

### Delete a Book
1. Go to "All Books" page
2. Click 🗑️ (delete icon) on any book
3. Confirm deletion

## 🔧 Troubleshooting

### "Failed to load books" Error
**Solution:**
1. Check if backend API is running
2. Verify API URL in `api_service.dart`
3. Test API endpoint: `curl http://YOUR_SERVER:PORT/api/books`

### CORS Error
**Solution:**
Add CORS headers to your backend:
```javascript
app.use(cors());
```

### Connection Refused
**Solution:**
1. Check firewall on Linux server
2. Ensure API server is listening on correct port
3. Verify IP address is correct

### No Books Showing
**Solution:**
1. Check if database has data
2. Verify API returns JSON array
3. Check browser console (F12) for errors

## 📋 API Checklist

Make sure your backend API has these endpoints:

- [ ] `GET /api/books` - Returns array of books
- [ ] `POST /api/books` - Creates new book
- [ ] `PUT /api/books/{id}` - Updates book
- [ ] `DELETE /api/books/{id}` - Deletes book

## 🗄️ Database Quick Setup

```sql
CREATE DATABASE elibrary;
USE elibrary;

CREATE TABLE books (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    authors VARCHAR(255) NOT NULL,
    publishers VARCHAR(255) NOT NULL,
    date VARCHAR(50) NOT NULL,
    isbn VARCHAR(50) NOT NULL
);

-- Add sample data
INSERT INTO books (title, authors, publishers, date, isbn) VALUES
('Sample Book', 'John Doe', 'Tech Press', '2024-01-15', '978-1234567890');
```

## 🎯 Testing Your Setup

### Test 1: API Connection
```bash
curl http://YOUR_SERVER:PORT/api/books
```
Expected: JSON array (even if empty)

### Test 2: Add Book via API
```bash
curl -X POST http://YOUR_SERVER:PORT/api/books \
  -H "Content-Type: application/json" \
  -d '{
    "title": "Test Book",
    "authors": "Test Author",
    "publishers": "Test Publisher",
    "date": "2024-01-01",
    "isbn": "123456789"
  }'
```
Expected: JSON object with new book and ID

### Test 3: Flutter App
1. Run app: `flutter run -d chrome`
2. Open navigation drawer
3. Go to "All Books"
4. Click refresh icon
5. Should see books from database

## 📚 File Locations

| What to Edit | File Location |
|--------------|---------------|
| API URL | `lib/services/api_service.dart` line 7 |
| App Theme | `lib/main.dart` line 22-24 |
| Home Page Text | `lib/pages/home_page.dart` |
| Form Fields | `lib/pages/add_book_page.dart` |

## 🆘 Need More Help?

1. **API Setup**: Read `API_SETUP.md`
2. **Full Documentation**: Read `README_ELIBRARY.md`
3. **Project Structure**: Read `PROJECT_STRUCTURE.md`

## ⚡ Common Commands

```bash
# Install dependencies
flutter pub get

# Run on Chrome
flutter run -d chrome

# Run on Edge
flutter run -d edge

# Build for production
flutter build web

# Clean build files
flutter clean

# Check for issues
flutter analyze
```

## 🎨 Customization

### Change App Colors
Edit `lib/main.dart` line 23:
```dart
colorScheme: ColorScheme.fromSeed(seedColor: Colors.purple), // Change color
```

### Change App Name
Edit `lib/main.dart` line 20:
```dart
title: 'My Library App', // Change name
```

### Add More Fields to Book
1. Update `lib/models/book.dart`
2. Update `lib/pages/add_book_page.dart`
3. Update `lib/pages/all_books_page.dart`
4. Update database schema
5. Update backend API

## ✅ Success Indicators

You'll know everything is working when:
- ✅ App loads without errors
- ✅ Navigation drawer opens and closes
- ✅ "All Books" page shows books from database
- ✅ Adding a book shows success message
- ✅ Editing a book updates the display
- ✅ Deleting a book removes it from list

## 🎉 You're Ready!

Your E-Library Manager is now set up and ready to use. Enjoy managing your book collection!
