# E-Library Manager - Project Structure

## Application Architecture

```
┌─────────────────────────────────────────────────────────────┐
│                        Flutter Web App                       │
├─────────────────────────────────────────────────────────────┤
│                                                               │
│  ┌────────────────────────────────────────────────────────┐ │
│  │              Navigation Drawer (Left Side)              │ │
│  │  ┌──────────────────────────────────────────────────┐  │ │
│  │  │  📚 E-Library Manager                            │  │ │
│  │  │  ─────────────────────────────────────────────   │  │ │
│  │  │  🏠 Home                                         │  │ │
│  │  │  ➕ Add Book                                     │  │ │
│  │  │  📋 All Books                                    │  │ │
│  │  │  ─────────────────────────────────────────────   │  │ │
│  │  │  ℹ️  About                                       │  │ │
│  │  └──────────────────────────────────────────────────┘  │ │
│  └────────────────────────────────────────────────────────┘ │
│                                                               │
│  ┌────────────────────────────────────────────────────────┐ │
│  │                    Main Content Area                    │ │
│  │                                                          │ │
│  │  Page 1: Home Page (Welcome & Features)                │ │
│  │  Page 2: Add Book Page (Form with validation)          │ │
│  │  Page 3: All Books Page (List with edit/delete)        │ │
│  └────────────────────────────────────────────────────────┘ │
│                                                               │
└─────────────────────────────────────────────────────────────┘
                            ↕️ HTTP API Calls
┌─────────────────────────────────────────────────────────────┐
│                    Backend API Server                        │
│                    (Node.js/Express)                         │
└─────────────────────────────────────────────────────────────┘
                            ↕️ SQL Queries
┌─────────────────────────────────────────────────────────────┐
│                    MySQL Database                            │
│                    (Linux Server)                            │
└─────────────────────────────────────────────────────────────┘
```

## File Structure

```
flutter_application_1/
│
├── lib/
│   ├── main.dart                    # App entry & navigation setup
│   │   ├── MyApp (root widget)
│   │   └── MainNavigationPage (drawer navigation)
│   │
│   ├── models/
│   │   └── book.dart                # Book data model
│   │       ├── Book class
│   │       ├── fromJson()
│   │       ├── toJson()
│   │       └── copyWith()
│   │
│   ├── services/
│   │   └── api_service.dart         # API communication
│   │       ├── getAllBooks()
│   │       ├── addBook()
│   │       ├── updateBook()
│   │       └── deleteBook()
│   │
│   ├── providers/
│   │   └── book_provider.dart       # State management
│   │       ├── BookProvider class
│   │       ├── fetchBooks()
│   │       ├── addBook()
│   │       ├── updateBook()
│   │       └── deleteBook()
│   │
│   └── pages/
│       ├── home_page.dart           # Welcome page
│       │   └── HomePage widget
│       │
│       ├── add_book_page.dart       # Add book form
│       │   ├── AddBookPage widget
│       │   ├── Form validation
│       │   └── Date picker
│       │
│       └── all_books_page.dart      # Book list & management
│           ├── AllBooksPage widget
│           ├── Edit dialog
│           └── Delete confirmation
│
├── pubspec.yaml                     # Dependencies
├── README_ELIBRARY.md              # User documentation
├── API_SETUP.md                    # Backend setup guide
└── PROJECT_STRUCTURE.md            # This file
```

## Data Flow

### Adding a Book
```
User Input (Add Book Page)
    ↓
Form Validation
    ↓
BookProvider.addBook()
    ↓
ApiService.addBook()
    ↓
HTTP POST to /api/books
    ↓
Backend API
    ↓
MySQL INSERT
    ↓
Response with new book ID
    ↓
Update local state
    ↓
Show success message
```

### Viewing Books
```
Page Load (All Books Page)
    ↓
BookProvider.fetchBooks()
    ↓
ApiService.getAllBooks()
    ↓
HTTP GET from /api/books
    ↓
Backend API
    ↓
MySQL SELECT
    ↓
JSON response
    ↓
Parse to Book objects
    ↓
Update UI with book list
```

### Editing a Book
```
User clicks Edit icon
    ↓
Show edit dialog with current data
    ↓
User modifies fields
    ↓
Form validation
    ↓
BookProvider.updateBook()
    ↓
ApiService.updateBook()
    ↓
HTTP PUT to /api/books/{id}
    ↓
Backend API
    ↓
MySQL UPDATE
    ↓
Response with updated book
    ↓
Update local state
    ↓
Close dialog & show success
```

### Deleting a Book
```
User clicks Delete icon
    ↓
Show confirmation dialog
    ↓
User confirms
    ↓
BookProvider.deleteBook()
    ↓
ApiService.deleteBook()
    ↓
HTTP DELETE to /api/books/{id}
    ↓
Backend API
    ↓
MySQL DELETE
    ↓
Success response
    ↓
Remove from local state
    ↓
Update UI & show success
```

## State Management Pattern

```
┌──────────────────────────────────────────────────────────┐
│                    ChangeNotifierProvider                 │
│                    (Root of app tree)                     │
└──────────────────────────────────────────────────────────┘
                            │
                            ↓
┌──────────────────────────────────────────────────────────┐
│                      BookProvider                         │
│  ┌────────────────────────────────────────────────────┐  │
│  │  State:                                            │  │
│  │  - List<Book> _books                              │  │
│  │  - bool _isLoading                                │  │
│  │  - String? _error                                 │  │
│  └────────────────────────────────────────────────────┘  │
│                                                           │
│  Methods trigger notifyListeners() to update UI          │
└──────────────────────────────────────────────────────────┘
                            │
                            ↓
┌──────────────────────────────────────────────────────────┐
│              Consumer Widgets (in pages)                  │
│  - Automatically rebuild when state changes               │
│  - Access provider data via context                       │
└──────────────────────────────────────────────────────────┘
```

## Key Components

### 1. Navigation Drawer
- **Location**: `main.dart` → `MainNavigationPage`
- **Features**:
  - Gradient header with app icon
  - Three navigation items with icons
  - Selected state highlighting
  - About dialog

### 2. Home Page
- **Location**: `pages/home_page.dart`
- **Features**:
  - Welcome message
  - Feature overview cards
  - Library icon
  - Instructions for navigation

### 3. Add Book Page
- **Location**: `pages/add_book_page.dart`
- **Features**:
  - Form with 5 input fields
  - Input validation
  - Date picker integration
  - Clear form button
  - Loading state during submission

### 4. All Books Page
- **Location**: `pages/all_books_page.dart`
- **Features**:
  - Book list with cards
  - Edit dialog with form
  - Delete confirmation dialog
  - Refresh button
  - Empty state message
  - Error handling

## API Integration

### ApiService Methods
```dart
class ApiService {
  static const String baseUrl = 'http://YOUR_SERVER:PORT/api';
  
  Future<List<Book>> getAllBooks()
  Future<Book> addBook(Book book)
  Future<Book> updateBook(int id, Book book)
  Future<void> deleteBook(int id)
}
```

### Expected API Responses

**GET /api/books**
```json
[
  {
    "id": 1,
    "title": "Flutter Development",
    "authors": "John Doe",
    "publishers": "Tech Press",
    "date": "2024-01-15",
    "isbn": "978-1234567890"
  }
]
```

**POST /api/books**
```json
{
  "id": 2,
  "title": "New Book",
  "authors": "Jane Smith",
  "publishers": "Book House",
  "date": "2024-02-20",
  "isbn": "978-0987654321"
}
```

## Dependencies Overview

| Package | Version | Purpose |
|---------|---------|---------|
| flutter | SDK | Core framework |
| provider | ^6.0.5 | State management |
| http | ^1.1.0 | API requests |
| intl | ^0.18.1 | Date formatting |
| cupertino_icons | ^1.0.8 | iOS-style icons |

## Color Scheme

- **Primary Color**: Blue (Colors.blue)
- **Accent**: Blue shades (700, 400)
- **Success**: Green
- **Error**: Red
- **Neutral**: Grey shades

## Icons Used

| Icon | Usage |
|------|-------|
| 📚 library_books | App logo, home page |
| 🏠 home | Home navigation |
| ➕ add_circle | Add book navigation |
| 📋 list_alt | All books navigation |
| ✏️ edit | Edit book button |
| 🗑️ delete | Delete book button |
| 🔄 refresh | Refresh list |
| 📖 book | Add book page header |
| 📅 calendar_today | Date field |
| 👤 person | Authors field |
| 🏢 business | Publishers field |
| 🔢 numbers | ISBN field |
| 📝 title | Title field |
| ℹ️ info_outline | About menu |
| ⚠️ warning | Delete confirmation |
| ❌ error_outline | Error state |

## Running the Application

### Development Mode
```bash
# Run on Chrome
flutter run -d chrome

# Run on Edge
flutter run -d edge

# Run with hot reload enabled
flutter run -d chrome --web-hot-reload
```

### Production Build
```bash
# Build optimized web version
flutter build web --release

# Output location: build/web/
```

### Testing
```bash
# Run tests
flutter test

# Check for issues
flutter analyze
```
