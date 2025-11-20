# 📚 E-Library Mock API Server

Mock backend server for testing the Flutter E-Library application.

## 🚀 Quick Start

### Option 1: Double-click the batch file
```
Double-click: start_server.bat
```

### Option 2: Manual start
```bash
cd backend
npm install
node server.js
```

## 📡 Server Info

- **Port:** 3000
- **URL:** http://localhost:3000
- **API Base:** http://localhost:3000/api/books

## 📋 Mock Data

The server comes with 5 pre-loaded books:
1. Harry Potter and the Philosopher's Stone
2. The Lord of the Rings
3. To Kill a Mockingbird
4. 1984
5. Pride and Prejudice

## 🌐 API Endpoints

### Get All Books
```
GET http://localhost:3000/api/books/all
```

### Add Book
```
POST http://localhost:3000/api/books/add
Content-Type: application/json

{
  "title": "Book Title",
  "authors": "Author Name",
  "publishers": "Publisher Name",
  "date": "2024-01-01",
  "isbn": "123-4-56789-10"
}
```

### Update Book
```
PUT http://localhost:3000/api/books/update/1
Content-Type: application/json

{
  "title": "Updated Title",
  "authors": "Updated Author",
  ...
}
```

### Delete Book
```
DELETE http://localhost:3000/api/books/delete/1
```

## 🔍 Testing

Open in browser:
```
http://localhost:3000/api/books/all
```

You should see the JSON array of books!

## 🛑 Stop Server

Press `Ctrl + C` in the terminal

## 📝 Notes

- Data is stored in memory (resets when server restarts)
- CORS is enabled for Flutter app
- All operations return `true` on success
- Console logs show all API activity

## ⚙️ Requirements

- Node.js installed (download from nodejs.org)
- npm (comes with Node.js)

## 🎯 Usage with Flutter App

1. Start this server first
2. Make sure it's running on port 3000
3. Run the Flutter app
4. The app will connect to http://localhost:3000

Perfect for development and testing!
