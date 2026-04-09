# API Integration

## Overview
The API layer uses `Dio` as the network client with a centralized configuration and interceptors for auth and errors.

## Base Client
Located at `lib/core/network/api_client.dart`.
Supports:
- Automatic base URL configuration via `EnvConfig`.
- Timeout settings (10 seconds default).
- Auth token injection (Interceptor ready).
- Mock mode for development.

## Mock Mode
When `APP_USE_MOCK=true` is set:
- Requests do not reach the real server.
- The `ApiClient` returns a simulated response with a 500ms delay.
- The response data is a basic map with a success status.

## Standard Error Handling
Implement the `DioException` mapping to a local `AppError` model for consistent error messages in the UI.

## Adding New APIs
1. Create a service in `lib/services/api/`.
2. Define its interface and implementation.
3. Use the `apiClientProvider` to perform requests.
4. Add the service to a Riverpod provider for UI consumption.
