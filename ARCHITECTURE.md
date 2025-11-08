# 🏗️ Quick Note - Architecture Documentation

This document provides a comprehensive overview of the Quick Note application architecture, design decisions, and implementation details.

## Table of Contents

1. [Architecture Overview](#architecture-overview)
2. [Clean Architecture Layers](#clean-architecture-layers)
3. [State Management](#state-management)
4. [Data Flow](#data-flow)
5. [Sync Architecture](#sync-architecture)
6. [Database Schema](#database-schema)
7. [Google Drive Integration](#google-drive-integration)
8. [Error Handling](#error-handling)
9. [Testing Strategy](#testing-strategy)
10. [Performance Optimization](#performance-optimization)

## Architecture Overview

Quick Note follows **Clean Architecture** principles combined with **MVVM** (Model-View-ViewModel) pattern. The application is built using **Flutter** with **Riverpod** for state management and **Hive** for local persistence.

### Key Architectural Principles

- **Separation of Concerns**: Clear boundaries between layers
- **Dependency Inversion**: Dependencies point inward
- **Testability**: Each layer can be tested independently
- **Offline-First**: Local storage is the source of truth
- **Reactive**: UI reacts to state changes automatically

## Clean Architecture Layers

```
┌─────────────────────────────────────────────────────────────┐
│                    PRESENTATION LAYER                        │
│  ┌───────────────────────────────────────────────────────┐  │
│  │  UI (Screens & Widgets)                                │  │
│  │  • Home Screen • Add/Edit Note • Profile • Settings   │  │
│  └───────────────────────────────────────────────────────┘  │
│                             ↕                                │
│  ┌───────────────────────────────────────────────────────┐  │
│  │  Riverpod Providers (State Management)                 │  │
│  │  • AuthProvider • NotesProvider • SyncProvider        │  │
│  └───────────────────────────────────────────────────────┘  │
└─────────────────────────────────────────────────────────────┘
                              ↕
┌─────────────────────────────────────────────────────────────┐
│                      DOMAIN LAYER                            │
│  ┌───────────────────────────────────────────────────────┐  │
│  │  Business Entities                                     │  │
│  │  • Note • User • Category • SyncStatus                 │  │
│  └───────────────────────────────────────────────────────┘  │
│                             ↕                                │
│  ┌───────────────────────────────────────────────────────┐  │
│  │  Repository Interfaces (Contracts)                     │  │
│  │  • NoteRepository • AuthRepository • SyncRepository   │  │
│  └───────────────────────────────────────────────────────┘  │
└─────────────────────────────────────────────────────────────┘
                              ↕
┌─────────────────────────────────────────────────────────────┐
│                       DATA LAYER                             │
│  ┌───────────────────────────────────────────────────────┐  │
│  │  Repository Implementations                            │  │
│  │  Coordinates between local and remote data sources    │  │
│  └───────────────────────────────────────────────────────┘  │
│                             ↕                                │
│  ┌─────────────────────┐      ┌────────────────────────┐   │
│  │  Local Data Source  │      │  Remote Data Source    │   │
│  │  (Hive Database)    │◄────►│  (Google Drive API)    │   │
│  └─────────────────────┘      └────────────────────────┘   │
└─────────────────────────────────────────────────────────────┘
```

### 1. Presentation Layer

**Responsibilities:**
- Display UI to the user
- Handle user interactions
- React to state changes
- Trigger business logic through providers

**Components:**
- **Screens**: Full-page widgets (HomeScreen, AddNoteScreen, etc.)
- **Widgets**: Reusable UI components (NoteCard, VoiceRecorder, etc.)
- **Providers**: Riverpod state management

**Example:**
```dart
class HomeScreen extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notesState = ref.watch(notesProvider);

    return notesState.when(
      loading: () => LoadingWidget(),
      error: (error, _) => ErrorWidget(error),
      data: (notes) => NotesListWidget(notes),
    );
  }
}
```

### 2. Domain Layer

**Responsibilities:**
- Define business entities
- Define repository interfaces
- Contain business logic rules
- Be framework-independent

**Components:**
- **Entities**: Pure Dart classes representing business objects
- **Repository Interfaces**: Contracts for data operations
- **Use Cases**: Business logic operations (optional)

**Example:**
```dart
abstract class NoteRepository {
  Future<Either<Failure, List<Note>>> getAllNotes();
  Future<Either<Failure, Note>> getNoteById(String id);
  Future<Either<Failure, void>> saveNote(Note note);
  Future<Either<Failure, void>> deleteNote(String id);
}
```

### 3. Data Layer

**Responsibilities:**
- Implement repository interfaces
- Manage data sources (local & remote)
- Handle data transformations
- Coordinate sync operations

**Components:**
- **Repository Implementations**: Concrete implementations
- **Data Sources**: Local (Hive) and Remote (Google Drive)
- **Models**: Data transfer objects with serialization

**Example:**
```dart
class NoteRepositoryImpl implements NoteRepository {
  final LocalDataSource localDataSource;
  final RemoteDataSource remoteDataSource;

  @override
  Future<Either<Failure, void>> saveNote(Note note) async {
    try {
      // Save to local first (offline-first)
      await localDataSource.saveNote(NoteModel.fromEntity(note));

      // Queue for sync
      await syncQueue.add(note.id);

      return Right(null);
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
  }
}
```

## State Management

### Riverpod Architecture

We use **Riverpod 2.x** with **StateNotifier** pattern for predictable state management.

```dart
// State class
class NotesState {
  final List<Note> notes;
  final bool isLoading;
  final String? error;

  const NotesState({
    this.notes = const [],
    this.isLoading = false,
    this.error,
  });
}

// StateNotifier
class NotesNotifier extends StateNotifier<NotesState> {
  final NoteRepository repository;

  NotesNotifier(this.repository) : super(const NotesState());

  Future<void> loadNotes() async {
    state = state.copyWith(isLoading: true);

    final result = await repository.getAllNotes();

    result.fold(
      (failure) => state = state.copyWith(
        isLoading: false,
        error: failure.message,
      ),
      (notes) => state = state.copyWith(
        isLoading: false,
        notes: notes,
        error: null,
      ),
    );
  }
}

// Provider
final notesProvider = StateNotifierProvider<NotesNotifier, NotesState>((ref) {
  return NotesNotifier(ref.read(noteRepositoryProvider));
});
```

## Data Flow

### Create Note Flow

```
User taps "Add Note"
        ↓
Navigate to AddNoteScreen
        ↓
User enters title & content
        ↓
User taps "Save"
        ↓
ref.read(notesProvider.notifier).addNote(note)
        ↓
NotesNotifier.addNote()
        ↓
NoteRepository.saveNote(note)
        ↓
LocalDataSource.save() → Hive database
        ↓
Mark note.needsSync = true
        ↓
Add to SyncQueue
        ↓
Update NotesState with new note
        ↓
UI rebuilds automatically (Riverpod)
        ↓
Show success message
        ↓
(Background) SyncEngine processes queue
        ↓
Upload to Google Drive
        ↓
Update note.googleDriveId
        ↓
Mark note.needsSync = false
```

### Voice Input Flow

```
User taps microphone button
        ↓
Request microphone permission
        ↓
Permission granted?
        ↓
Initialize speech_to_text
        ↓
Start listening
        ↓
Display waveform animation
        ↓
Receive partial results
        ↓
Update UI with recognized text
        ↓
User stops recording
        ↓
Final result received
        ↓
Process text (capitalize, trim)
        ↓
Create note with content
        ↓
Save to database
        ↓
Queue for sync
```

## Sync Architecture

### Sync Engine Design

The sync engine is the heart of the application, ensuring data consistency between local storage and Google Drive.

```
┌─────────────────────────────────────────────────────────────┐
│                      SYNC ENGINE                             │
├─────────────────────────────────────────────────────────────┤
│                                                              │
│  ┌────────────────────────────────────────────────────┐    │
│  │              SYNC ORCHESTRATOR                      │    │
│  │  • Manages sync lifecycle                           │    │
│  │  • Handles user triggers (manual/auto)              │    │
│  │  • Coordinates upload/download operations           │    │
│  └────────────────┬───────────────────────────────────┘    │
│                   │                                          │
│         ┌─────────┴──────────┬─────────────┐               │
│         ↓                    ↓             ↓               │
│  ┌─────────────┐   ┌──────────────┐   ┌─────────────┐    │
│  │   UPLOAD    │   │   DOWNLOAD   │   │   DELETE    │    │
│  │   MANAGER   │   │   MANAGER    │   │   MANAGER   │    │
│  └─────────────┘   └──────────────┘   └─────────────┘    │
│         │                    │                │             │
│         └────────────┬───────┴────────────────┘             │
│                      ↓                                       │
│  ┌────────────────────────────────────────────────────┐    │
│  │           CONFLICT RESOLUTION ENGINE                │    │
│  │  • Detects version conflicts                        │    │
│  │  • Applies resolution strategy                      │    │
│  │  • Notifies user if manual action needed            │    │
│  └────────────────────────────────────────────────────┘    │
│                      ↓                                       │
│  ┌────────────────────────────────────────────────────┐    │
│  │              SYNC QUEUE PROCESSOR                   │    │
│  │  • Priority-based processing                        │    │
│  │  • Batch operations                                 │    │
│  │  • Retry with exponential backoff                   │    │
│  └────────────────────────────────────────────────────┘    │
└─────────────────────────────────────────────────────────────┘
```

### Sync Strategies

#### 1. Offline-First Strategy

- **Local First**: All operations save to local database first
- **Optimistic UI**: UI updates immediately, sync happens in background
- **Queue Management**: Failed syncs are queued for retry

#### 2. Conflict Resolution

Three strategies are supported:

**a) Last-Write-Wins (Default)**
```dart
if (localNote.updatedAt > remoteNote.updatedAt) {
  uploadLocal();
} else {
  downloadRemote();
}
```

**b) Manual Resolution**
```dart
showConflictDialog(localNote, remoteNote);
// User chooses which version to keep
```

**c) Duplicate Strategy**
```dart
keepBoth(localNote, remoteNote);
// Create two separate notes
```

#### 3. Sync Queue Priority

Priority levels (1-5, where 1 is highest):
1. **Pinned notes** - Highest priority
2. **Favorite notes or recent changes (< 5 mins)**
3. **Recent changes (< 1 hour)**
4. **Today's changes**
5. **Older changes** - Lowest priority

#### 4. Retry Mechanism

Uses exponential backoff:
```
Attempt 1: Wait 2 seconds
Attempt 2: Wait 4 seconds
Attempt 3: Wait 8 seconds
Max attempts: 3

If all attempts fail: Mark as error, notify user
```

## Database Schema

### Hive Boxes

```dart
// Notes Box
Box<NoteModel> notes
- Key: Note ID (String)
- Value: NoteModel

// Categories Box
Box<CategoryModel> categories
- Key: Category ID (String)
- Value: CategoryModel

// User Box
Box<UserModel> user
- Key: 'current_user'
- Value: UserModel

// Settings Box
Box<SettingsModel> settings
- Key: 'app_settings'
- Value: SettingsModel

// Sync Queue Box
Box<SyncQueueModel> syncQueue
- Key: Queue ID (String)
- Value: SyncQueueModel

// Sync Status Box
Box<SyncStatusModel> syncStatus
- Key: Note ID (String)
- Value: SyncStatusModel
```

### Note Model Structure

```dart
class NoteModel {
  String id;                // UUID
  String title;             // Note title
  String content;           // Note body
  String categoryId;        // Foreign key
  List<String> tags;        // Tags array
  String colorCode;         // Hex color
  bool isPinned;            // Pin status
  bool isFavorite;          // Favorite status
  bool isArchived;          // Archive status
  bool isDeleted;           // Soft delete
  DateTime createdAt;       // Creation timestamp
  DateTime updatedAt;       // Last update
  DateTime? deletedAt;      // Deletion timestamp
  String inputMethod;       // 'text' or 'voice'
  int version;              // Version for conflict resolution
  String? googleDriveId;    // Google Drive file ID
  bool needsSync;           // Sync flag
  String? lastSyncHash;     // MD5 hash for change detection
  DateTime? lastSyncAt;     // Last sync timestamp
}
```

## Google Drive Integration

### Storage Structure

```
Google Drive (appDataFolder)
│
├── notes/
│   ├── {uuid-1}.json
│   ├── {uuid-2}.json
│   └── ...
│
├── categories/
│   └── categories.json
│
└── metadata/
    └── sync_metadata.json
```

### API Operations

```dart
// Upload Note
Future<String> uploadNote(Note note) async {
  final drive = await getDriveApi();
  final jsonData = jsonEncode(note.toJson());
  final media = Media(Stream.value(utf8.encode(jsonData)), jsonData.length);

  final file = drive_api.File()
    ..name = '${note.id}.json'
    ..parents = ['appDataFolder']
    ..mimeType = 'application/json';

  final uploadedFile = await drive.files.create(file, uploadMedia: media);
  return uploadedFile.id!;
}

// Download Note
Future<Note> downloadNote(String fileId) async {
  final drive = await getDriveApi();
  final response = await drive.files.get(
    fileId,
    downloadOptions: DownloadOptions.fullMedia,
  ) as Media;

  final dataBytes = await response.stream.toBytes();
  final jsonString = utf8.decode(dataBytes);
  return Note.fromJson(jsonDecode(jsonString));
}
```

## Error Handling

### Error Hierarchy

```
Exception
├── AppException (base)
    ├── ServerException
    ├── NetworkException
    ├── CacheException
    ├── AuthException
    ├── SyncException
    ├── PermissionException
    └── ValidationException

Failure (domain)
├── ServerFailure
├── NetworkFailure
├── CacheFailure
├── AuthFailure
├── SyncFailure
├── PermissionFailure
└── ValidationFailure
```

### Error Handling Pattern

```dart
try {
  final result = await repository.operation();
  result.fold(
    (failure) => handleFailure(failure),
    (data) => handleSuccess(data),
  );
} catch (e) {
  handleException(e);
}
```

## Testing Strategy

### Test Pyramid

```
     ╱╲
    ╱  ╲      E2E Tests (10%)
   ╱────╲     Integration Tests (20%)
  ╱──────╲    Unit Tests (70%)
 ╱────────╲
```

### Unit Tests

- Repository tests
- Provider tests
- Utility function tests
- Business logic tests

### Widget Tests

- Widget rendering tests
- User interaction tests
- State management tests

### Integration Tests

- Complete user flows
- Sync operations
- Auth flows

## Performance Optimization

### Strategies

1. **Lazy Loading**: Paginate note list
2. **Debouncing**: Search input (300ms)
3. **Throttling**: Sync operations
4. **Caching**: Cache Google Drive API responses
5. **Batch Operations**: Group sync operations
6. **Efficient Queries**: Hive is fast, but use indexes
7. **Minimal Rebuilds**: Use Riverpod selectors
8. **Background Sync**: Non-blocking sync operations

### Benchmarks

- App startup: < 2 seconds
- Note creation: < 100ms
- Search: < 200ms
- Sync (10 notes): < 3 seconds
- UI: 60fps consistently

## Security Considerations

1. **Secure Storage**: Use `flutter_secure_storage` for tokens
2. **Encryption**: Encrypt sensitive data at rest
3. **HTTPS Only**: All network calls use HTTPS
4. **Input Validation**: Validate all user inputs
5. **Token Refresh**: Automatic token refresh before expiry
6. **Biometric Auth**: Optional biometric lock (future)

## Future Enhancements

1. **Collaborative Editing**: Real-time collaboration
2. **Version History**: Track all note versions
3. **Attachments**: Support images and files
4. **Desktop Apps**: Windows, macOS, Linux
5. **Web App**: Progressive Web App
6. **AI Features**: Auto-categorization, smart suggestions

---

**Last Updated**: November 2024
**Version**: 1.0.0
