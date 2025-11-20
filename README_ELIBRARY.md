# E-Library Manager - Flutter Web Application

A modern web application built with Flutter for managing an e-library system with MySQL database integration.

## Features

### 📚 Book Management
- **Add Books**: Add new books with complete information (title, authors, publishers, date, ISBN)
- **View All Books**: Browse all books in a clean, organized list
- **Edit Books**: Update book information with an intuitive dialog interface
- **Delete Books**: Remove books with confirmation dialog

### 🎨 User Interface
- **Navigation Drawer**: Easy-to-use left sidebar navigation with icons
- **Home Page**: Welcome page with feature overview
- **Add Book Page**: Form with input hints and date picker
- **All Books Page**: List view with edit and delete actions
- **Material Design 3**: Modern, clean UI with blue theme
- **Responsive Icons**: Every button has a descriptive icon

### 🔧 Technical Features
- **State Management**: Provider pattern for efficient state management
- **API Integration**: RESTful API calls to MySQL backend
- **Form Validation**: Input validation on all forms
- **Error Handling**: User-friendly error messages
- **Loading States**: Visual feedback during API operations

## Project Structure

```
lib/
├── main.dart                 # App entry point and navigation
├── models/
│   └── book.dart            # Book data model
├── services/
│   └── api_service.dart     # API communication layer
├── providers/
│   └── book_provider.dart   # State management
└── pages/
    ├── home_page.dart       # Home/welcome page
    ├── add_book_page.dart   # Add new book form
    └── all_books_page.dart  # List, edit, delete books
```

## Setup Instructions

### Prerequisites
- Flutter SDK (3.5.4 or higher)
- Dart SDK
- A Linux server with MySQL database
- Backend API server (see API_SETUP.md)

### Installation

1. **Clone or download the project**

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Configure API endpoint**
   - Open `lib/services/api_service.dart`
   - Update the `baseUrl` with your Linux server IP and port:
     ```dart
     static const String baseUrl = 'http://YOUR_LINUX_SERVER_IP:PORT/api';
     ```

4. **Set up backend API**
   - Follow instructions in `API_SETUP.md`
   - Ensure MySQL database is running
   - Start your backend API server

### Running the Application

#### For Web (Chrome)
```bash
flutter run -d chrome
```

#### For Web (Edge)
```bash
flutter run -d edge
```

#### Build for Web Production
```bash
flutter build web
```

The built files will be in the `build/web` directory.

## Usage Guide

### Navigation
- Click the **hamburger menu** (☰) in the top-left to open the navigation drawer
- Select from three main pages:
  - **Home**: Overview and welcome
  - **Add Book**: Add new books to the library
  - **All Books**: View and manage existing books

### Adding a Book
1. Navigate to "Add Book" page
2. Fill in all required fields:
   - **Title**: Book title
   - **Authors**: Author names (comma-separated for multiple)
   - **Publishers**: Publisher name
   - **Publication Date**: Click calendar icon to select date
   - **ISBN**: International Standard Book Number
3. Click "Add Book" button
4. Success message will appear if book is added

### Viewing Books
1. Navigate to "All Books" page
2. Click refresh icon to reload the list
3. Each book shows:
   - Title (bold)
   - Authors
   - Publisher
   - Publication date
   - ISBN

### Editing a Book
1. On "All Books" page, click the **edit icon** (✏️) on any book
2. Update the information in the dialog
3. Click "Save" to update
4. Click "Cancel" to discard changes

### Deleting a Book
1. On "All Books" page, click the **delete icon** (🗑️) on any book
2. Confirm deletion in the dialog
3. Book will be removed from the database

## Dependencies

- **flutter**: Flutter SDK
- **provider**: ^6.0.5 - State management
- **http**: ^1.1.0 - HTTP requests
- **intl**: ^0.18.1 - Date formatting
- **cupertino_icons**: ^1.0.8 - iOS-style icons

## API Requirements

The application expects a RESTful API with the following endpoints:

- `GET /api/books` - Get all books
- `POST /api/books` - Add a new book
- `PUT /api/books/{id}` - Update a book
- `DELETE /api/books/{id}` - Delete a book

See `API_SETUP.md` for detailed API specifications and sample backend implementation.

## Troubleshooting

### Connection Errors
- Verify your backend API is running
- Check the API URL in `api_service.dart`
- Ensure CORS is enabled on your backend
- Check firewall settings on Linux server

### No Books Displayed
- Check if database has data
- Verify API endpoint returns correct JSON format
- Check browser console for errors (F12)

### Build Errors
- Run `flutter clean` then `flutter pub get`
- Ensure Flutter SDK is up to date: `flutter upgrade`

## Browser Support

Tested and working on:
- Google Chrome (recommended)
- Microsoft Edge
- Firefox
- Safari

## Future Enhancements

Potential features for future versions:
- Search and filter functionality
- Book categories/genres
- User authentication
- Book cover images
- Export to CSV/PDF
- Advanced sorting options
- Pagination for large datasets

## License

This project is created for educational purposes.

## Support

For issues or questions:
1. Check the API_SETUP.md file
2. Verify your backend API is working correctly
3. Check browser console for error messages
