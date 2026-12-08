# Coding Standards

## Language and layout

- JavaScript (ES modules) on Node.js >= 20; no build step and no compiler-specific extensions.
- Implementations live in `src/<module>/`, one module per file, named after the module.
- Two-space indentation, semicolons, single quotes, 100-column soft limit.
- Every file carries a short JSDoc `@file`/`@brief` header; shared types are JSDoc typedefs.
- No magic numbers: named constants go in `src/common/constants.js`.

## Naming

- Functions and variables: `camelCase`.
- Classes and typedefs: `PascalCase`.
- Constants: `UPPER_SNAKE_CASE`.
- File names match the existing module names (`snake_case.js`).

## Safety and testing

- Report errors via the helpers in `src/common/error.js`; never throw bare strings.
- Every new function gets a unit test in `tests/` (`node:test`).
- CI installs with `npm ci`, syntax-checks with `npm run build`, and runs `npm test`.

*TODO: agree on a formatter (e.g. Prettier) and commit hook.*
