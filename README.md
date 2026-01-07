# jayce_app

A Flutter project demonstrating:

- Pagination with Bloc
- Search with debounce
- Unit testing using bloc_test

---

## Project Overview

This project is a Flutter application that implements a paginated list of items using the **Bloc pattern**. Users can:

- Scroll infinitely to load more items
- Search items with debounce to reduce unnecessary API calls
- Refresh the list to reload data
- Run unit tests to validate Bloc logic
- Able to retry if error returned

### Project Structure

**lib/bloc**
Containes Bloc files for state management:
- /pagination - Hanlde pagination logic, reusable among the project by passing <T> data type
- /item - extends PaginationBloc specifically for Item data.

**lib/data/data_sources/**
- Dummy data

**lib/data/repositories/**  
 Handles data fetching:
- `item_repository.dart` – Fetches data from from dummy data sources.

**lib/config/define.dart**
- The config for testing, can change the value to test different cases.

**lib/presentation**
  UI pages of the APP
- /pages - app screens
- /widgets - widget that can use among the project

**test**

- `item/fake_item_repository.dart` – Used for testing.
- `item_bloc_test.dart` – Contains unit tests for Bloc:
  - Tests ensure pagination, search debounce, and stale responses behave correctly.
