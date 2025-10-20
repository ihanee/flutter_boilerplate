# Contributing to Flutter Boilerplate

Thank you for your interest in contributing to this Flutter boilerplate project! 🎉

## How to Contribute

1. **Fork the Repository**
   - Click the "Fork" button at the top right of this repository

2. **Clone Your Fork**
   ```bash
   git clone https://github.com/yourusername/flutter_boilerplate.git
   cd flutter_boilerplate
   ```

3. **Create a Branch**
   ```bash
   git checkout -b feature/your-feature-name
   ```

4. **Make Your Changes**
   - Follow the existing code style and architecture patterns
   - Ensure your code follows Clean Architecture principles
   - Add comments where necessary

5. **Test Your Changes**
   ```bash
   flutter test
   flutter analyze
   ```

6. **Commit Your Changes**
   ```bash
   git add .
   git commit -m "Add: your descriptive commit message"
   ```

   Use conventional commit messages:
   - `Add:` for new features
   - `Fix:` for bug fixes
   - `Update:` for updates to existing features
   - `Refactor:` for code refactoring
   - `Docs:` for documentation changes

7. **Push to Your Fork**
   ```bash
   git push origin feature/your-feature-name
   ```

8. **Create a Pull Request**
   - Go to the original repository
   - Click "New Pull Request"
   - Select your fork and branch
   - Provide a clear description of your changes

## Code Guidelines

### Architecture
- Follow Clean Architecture principles
- Maintain separation of concerns between layers
- Keep dependencies pointing inward (Presentation → Domain ← Data)

### Code Style
- Follow Dart style guide
- Use meaningful variable and function names
- Keep functions small and focused
- Add documentation comments for public APIs

### File Organization
- Place files in appropriate directories based on their layer
- Use consistent naming conventions:
  - Files: `snake_case.dart`
  - Classes: `PascalCase`
  - Variables/Functions: `camelCase`
  - Constants: `UPPER_SNAKE_CASE`

### State Management
- Use BLoC/Cubit for state management
- Keep business logic in use cases, not in Cubits
- Emit immutable states

### Testing
- Write unit tests for use cases
- Write widget tests for UI components
- Maintain test coverage above 70%

## Reporting Issues

- Use the GitHub issue tracker
- Provide clear description of the issue
- Include steps to reproduce
- Add screenshots if applicable
- Specify Flutter/Dart version

## Feature Requests

- Check existing issues first
- Describe the feature clearly
- Explain why it would be useful
- Provide examples if possible

## Questions?

Feel free to open an issue for any questions or clarifications.

Thank you for contributing! 🙏

