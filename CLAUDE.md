# Project Guide

## Project Overview

- **Flutter app**, SDK `^3.8.0`
- **Architecture**: Clean Architecture + BLoC pattern
- **Environments**: dev / prod via flavor + `main_dev.dart` / `main_prod.dart`
- **Lint**: `very_good_analysis` v5.1.0 + `bloc_lint`

## Common Commands

```bash
make init                      # Install deps + code gen
make build_runner              # Run build_runner (freezed, json_serializable, retrofit, slang, envied)
make format                    # dart format ./lib
make fix                       # dart fix --apply
make analyze_lint              # dart analyze
make check_all_before_commit   # fix + format + analyze_lint
make run_dev_debug             # Run dev flavor in debug mode
make slang                     # Generate i18n files
make run_unit_test             # flutter test
```

## Architecture

### Feature Module Structure

```
lib/features/{feature_name}/
├── bloc/
│   ├── {feature}_bloc.dart
│   ├── {feature}_event.dart      # part of bloc
│   └── {feature}_state.dart      # part of bloc
├── models/
│   └── {model_name}.dart
├── view/
│   ├── {feature}_page.dart
│   └── {feature}_{section}_view.dart
└── {feature}.dart                # barrel export
```

### BLoC Conventions

- **Event**: Use `sealed class` (Dart 3+). Each concrete event is a `final class`. No Equatable needed.
  ```dart
  sealed class FeatureEvent {
    const FeatureEvent();
  }
  final class FeatureDoSomething extends FeatureEvent { ... }
  ```
- **State**: Use `Equatable` + manual `copyWith()`. Do NOT use Freezed for state.
  ```dart
  class FeatureState extends Equatable {
    const FeatureState({ this.status = Status.initial, ... });
    final Status status;
    FeatureState copyWith({ Status? status }) => FeatureState(status: status ?? this.status);
    @override
    List<Object?> get props => [status];
  }
  ```
- **BLoC**: Constructor receives repositories via named params. Register handlers with `on<Event>`. Handler naming: `_on{EventName}`.
- **Status tracking**: Use a status enum (`initial`, `loading`, `success`, `failure`).
- **Error handling in state**: Use error type enum (e.g., `ExampleError.network`), NOT string messages. UI layer maps enum to i18n strings via `context.t`.
- Event and state files use `part of '{feature}_bloc.dart';`.

### Model / DTO Conventions

- **Remote DTO** (`core/http_service/remote_dto_models/`): Use `@freezed` + `@JsonKey` for JSON serialization.
- **Domain Model** (`features/{feature}/models/`): Use `Equatable`, include `fromDto()` factory constructor.
- **View Model**: Use `Equatable` + manual `copyWith()`.

### API Integration

- **API definition** (`core/http_service/api/app_api.dart`): Retrofit `@RestApi()` abstract class.
- **Repository** (`core/repositorys/`): Wraps API calls. Catches `DioException` → `handleDioError()` → throws `ApiException`.
- **DI registration** (`core/di/repository_provider.dart`): `RepositoryProvider` + `BlocProvider`.

### Error Handling

- **Repository layer**: `catch DioException` → `handleDioError()` → `throw ApiException`
- **BLoC layer**: `catch ApiException` → `logger.severe()` → emit failure state with error type enum
- Always separate `catch (ApiException)` from generic `catch (e)`
- Use status enum to track state transitions (`loading` → `success` / `failure`)

### Routing

- GoRouter. Each Page class defines `static const path`.
- Shell route for bottom navigation.
- Path params: `/:param`. Query params via `state.uri.queryParameters`.
- Router config: `core/routes/app_router.dart`

### i18n (Slang)

- Base locale: `zh`. String files: `lib/core/l10n/strings/`
- Access: `context.t.{page}.{key}`
- After modifying JSON files, run `make slang`

## Naming Conventions

| Element    | Pattern                              | Example                  |
| ---------- | ------------------------------------ | ------------------------ |
| BLoC       | `{Feature}Bloc`                      | `HomeBloc`               |
| Event      | `sealed class {Feature}Event`        | `HomeEvent`              |
| State      | `{Feature}State`                     | `HomeState`              |
| Repository | `{Feature}Repository`                | `DeviceRepository`       |
| DTO        | `{Model}Dto`                         | `ExampleDto`             |
| Page       | `{Feature}Page` + `static const path`| `HomePage`               |
| Files      | `snake_case`                         | `home_bloc.dart`         |

## Code Generation

- After modifying models/DTOs: run `make build_runner`
- After modifying i18n JSON: run `make slang`
- **Never** manually edit `*.g.dart`, `*.freezed.dart`, `*.gen.dart` files

## Testing

- Tests in `/test/`, structure mirrors `lib/`
- Use `bloc_test` + `mocktail`
- Run: `make run_unit_test`

## Key Reference Files

- `Makefile` — All dev commands
- `lib/core/di/repository_provider.dart` — DI setup
- `lib/core/http_service/api/app_api.dart` — API definitions
- `lib/core/exceptions/dio_error_handler.dart` — Error handling
- `lib/core/routes/app_router.dart` — Router config
- `lib/features/_example/` — Complete feature example (BLoC, model, view, test)
- `lib/core/http_service/remote_dto_models/example_dto.dart` — Freezed DTO example
