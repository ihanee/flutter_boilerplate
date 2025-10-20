# API Service Documentation

This document explains how to use the API service layer built with Dio.

## Overview

The API service provides a type-safe, generic interface for making HTTP requests. It's built on top of Dio and includes error handling, logging, and network connectivity checking.

## Architecture

```
DioClient (Core HTTP client with interceptors)
    ↓
ApiService (Generic API methods with error handling)
    ↓
RemoteDataSource (Feature-specific API calls)
```

## Core Components

### 1. DioClient (`lib/core/network/dio_client.dart`)

Handles the core Dio configuration and provides low-level HTTP methods.

**Features:**
- Base URL configuration
- Timeout settings
- Request/Response logging with PrettyDioLogger
- Support for GET, POST, PUT, DELETE requests

**Configuration:**
```dart
BaseOptions(
  baseUrl: ApiConstants.baseUrl,
  connectTimeout: ApiConstants.connectionTimeout,
  receiveTimeout: ApiConstants.connectionTimeout,
  responseType: ResponseType.json,
)
```

### 2. ApiService (`lib/core/network/api_service.dart`)

Provides generic, type-safe API methods with automatic error handling.

**Features:**
- Generic type support
- Automatic JSON parsing
- Centralized error handling
- DioException mapping to custom exceptions

## Usage Examples

### Making a GET Request

```dart
// In your remote data source
class PostRemoteDataSourceImpl implements PostRemoteDataSource {
  final ApiService apiService;

  PostRemoteDataSourceImpl({required this.apiService});

  @override
  Future<List<PostModel>> getPosts() async {
    return await apiService.get<List<PostModel>>(
      ApiConstants.postsEndpoint,
      fromJson: (data) {
        final List<dynamic> jsonList = data as List<dynamic>;
        return jsonList.map((json) => PostModel.fromJson(json)).toList();
      },
    );
  }
}
```

### Making a POST Request

```dart
Future<PostModel> createPost(PostModel post) async {
  return await apiService.post<PostModel>(
    ApiConstants.postsEndpoint,
    data: post.toJson(),
    fromJson: (data) => PostModel.fromJson(data),
  );
}
```

### Making a PUT Request

```dart
Future<PostModel> updatePost(int id, PostModel post) async {
  return await apiService.put<PostModel>(
    '${ApiConstants.postsEndpoint}/$id',
    data: post.toJson(),
    fromJson: (data) => PostModel.fromJson(data),
  );
}
```

### Making a DELETE Request

```dart
Future<void> deletePost(int id) async {
  await apiService.delete(
    '${ApiConstants.postsEndpoint}/$id',
  );
}
```

## Error Handling

The API service automatically converts Dio exceptions to custom exceptions:

| Dio Exception | Custom Exception | Description |
|--------------|------------------|-------------|
| `connectionTimeout` | `NetworkException` | Connection timeout |
| `sendTimeout` | `NetworkException` | Send timeout |
| `receiveTimeout` | `NetworkException` | Receive timeout |
| `badResponse` | `ServerException` | Server returned error status |
| `cancel` | `ServerException` | Request was cancelled |
| `connectionError` | `NetworkException` | No internet connection |
| `badCertificate` | `ServerException` | SSL certificate error |
| `unknown` | `ServerException` | Unexpected error |

### Example Error Handling in Repository

```dart
@override
Future<Either<Failure, List<Post>>> getPosts() async {
  if (await networkInfo.isConnected) {
    try {
      final remotePosts = await remoteDataSource.getPosts();
      return Right(remotePosts);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(e.message));
    }
  } else {
    return const Left(NetworkFailure('No internet connection'));
  }
}
```

## Advanced Usage

### Adding Query Parameters

```dart
Future<List<PostModel>> getPostsByUser(int userId) async {
  return await apiService.get<List<PostModel>>(
    ApiConstants.postsEndpoint,
    queryParameters: {'userId': userId},
    fromJson: (data) {
      final List<dynamic> jsonList = data as List<dynamic>;
      return jsonList.map((json) => PostModel.fromJson(json)).toList();
    },
  );
}
```

### Custom Headers

To add custom headers, modify the `DioClient`:

```dart
_dio.interceptors.add(
  InterceptorsWrapper(
    onRequest: (options, handler) {
      options.headers['Authorization'] = 'Bearer $token';
      return handler.next(options);
    },
  ),
);
```

### Request Cancellation

```dart
final cancelToken = CancelToken();

// Later, to cancel:
cancelToken.cancel('Request cancelled by user');
```

## Logging

The API service uses `PrettyDioLogger` for beautiful request/response logging.

**Logged Information:**
- Request URL
- Request headers
- Request body
- Response status code
- Response body
- Errors

**Configuration:**
```dart
PrettyDioLogger(
  requestHeader: true,
  requestBody: true,
  responseBody: true,
  responseHeader: false,
  error: true,
  compact: true,
  maxWidth: 90,
)
```

**Note:** Disable logging in production by wrapping it with a debug check:

```dart
if (kDebugMode) {
  _dio.interceptors.add(PrettyDioLogger(...));
}
```

## Best Practices

1. **Always use the ApiService**: Don't bypass it and use DioClient directly
2. **Type Safety**: Always specify generic types for better type safety
3. **Error Handling**: Handle all custom exceptions in repositories
4. **Offline Support**: Implement local caching for offline access
5. **Logging**: Disable verbose logging in production
6. **Timeouts**: Configure appropriate timeout values
7. **Cancellation**: Implement cancellation for long-running requests

## Network Connectivity

The `NetworkInfo` class uses `connectivity_plus` to check internet connectivity:

```dart
class NetworkInfoImpl implements NetworkInfo {
  final Connectivity connectivity;

  @override
  Future<bool> get isConnected async {
    final result = await connectivity.checkConnectivity();
    return !result.contains(ConnectivityResult.none);
  }
}
```

## Testing

When writing tests, mock the `ApiService`:

```dart
class MockApiService extends Mock implements ApiService {}

void main() {
  late PostRemoteDataSourceImpl dataSource;
  late MockApiService mockApiService;

  setUp(() {
    mockApiService = MockApiService();
    dataSource = PostRemoteDataSourceImpl(apiService: mockApiService);
  });

  test('should return list of posts when API call is successful', () async {
    // Arrange
    when(() => mockApiService.get<List<PostModel>>(
      any(),
      fromJson: any(named: 'fromJson'),
    )).thenAnswer((_) async => [testPostModel]);

    // Act
    final result = await dataSource.getPosts();

    // Assert
    expect(result, equals([testPostModel]));
  });
}
```

## Troubleshooting

### Common Issues

1. **Connection Timeout**: Increase timeout in `ApiConstants`
2. **SSL Certificate Error**: Check server SSL configuration
3. **JSON Parsing Error**: Verify model `fromJson` implementation
4. **Network Error**: Check internet connectivity

## Additional Resources

- [Dio Documentation](https://pub.dev/packages/dio)
- [Pretty Dio Logger](https://pub.dev/packages/pretty_dio_logger)
- [Connectivity Plus](https://pub.dev/packages/connectivity_plus)

