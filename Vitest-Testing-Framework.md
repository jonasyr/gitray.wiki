```
   ██████╗ ██╗████████╗██████╗  █████╗ ██╗   ██╗
  ██╔════╝ ██║╚══██╔══╝██╔══██╗██╔══██╗╚██╗ ██╔╝
  ██║  ███╗██║   ██║   ██████╔╝███████║ ╚████╔╝ 
  ██║   ██║██║   ██║   ██╔══██╗██╔══██║  ╚██╔╝  
  ╚██████╔╝██║   ██║   ██║  ██║██║  ██║   ██║   
   ╚═════╝ ╚═╝   ╚═╝   ╚═╝  ╚═╝╚═╝  ╚═╝   ╚═╝   
    Official Wiki of the GitRay Repository!
```

---

## Table of Contents

- [Description](#description)
- [Implementation](#implementation)
- [Structure](#structure)
    - [Project path and file name](#project-path-and-file-name)
    - [Related files](#related-files)
    - [Technology](#technology)
- [UML-Diagrams](#uml-diagrams)
    - [Package diagram](#package-diagram)
    - [Activity diagram](#activity-diagram)
    - [Object diagram](#object-diagram)
    - [Class diagram](#class-diagram)

## Description

**Overview of the Vitest Testing Framework:**
- Modern testing framework built on top of Vite for fast unit and integration testing.
- Provides Jest-compatible API with better performance and ES modules support.
- Configured for both frontend and backend testing in the monorepo.
- Includes test coverage reporting and watch mode capabilities.
- Supports TypeScript out of the box with proper type checking.

## Implementation

**What does this feature exactly do:**
- `Vitest` serves as the primary testing framework for the entire GitRay project.
- It runs unit tests, integration tests, and generates coverage reports for both frontend and backend applications.

**What is the trigger of this feature:**
- Triggered via `npm/pnpm` scripts (`test`, `test:watch`, `test:coverage`).
- Can be executed manually through command line.
- Integrated into CI/CD pipelines for automated testing.
- Watch mode triggers on file changes during development.

**What happens with the GUI:**
- Terminal-based interface showing test results, pass/fail status, and coverage metrics.
- In watch mode, provides interactive interface for filtering and re-running tests.
- No graphical user interface, but integrates with VS Code testing extensions.

**What happens in the background/Backend:**
- Compiles TypeScript files on-the-fly using Vite's transformer.
- Executes test suites in parallel for better performance.
- Collects code coverage data using built-in coverage providers.
- Manages test environment setup and teardown.
- Handles mocking and stubbing of dependencies.

## Structure

### Project path and file name

**Vitest Testing Framework:**
- File name: `vitest.config.ts`
- Project path: `gitray/vitest.config.ts`
    - root
- Project path: `gitray/apps/backend/vitest.config.ts`
    - Backend
- Project path: `gitray/apps/frontend/vitest.config.ts`
    - Frontend

### Related files

1. File name and project path: `gitray/tsconfig.json`
2. File name and project path: `gitray/package.json`
3. File name and project path: `gitray/apps/frontend/src/test-setup.ts`
4. File name and project path: `gitray/apps/backend/__tests__/**/*.test.ts`
5. File name and project path: `gitray/apps/frontend/__tests__/**/*.test.tsx`

### Technology

**List of Technologies:**
- `Vitest` - Testing framework
- TypeScript - Type-safe testing
- Vite - Build tool and dev server
- `Node.js` - Runtime environment
- `JSDOM` - DOM environment simulation (frontend tests)
- Coverage providers (c8/v8) - Code coverage analysis
- ESM - ES Modules support

## UML-Diagrams

### Package diagram

```plantuml
```

### Activity diagram

```plantuml
```

### Object diagram

```plantuml
```

### Class diagram

```plantuml
```