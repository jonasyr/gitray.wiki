```
   ██████╗ ██╗████████╗██████╗  █████╗ ██╗   ██╗
  ██╔════╝ ██║╚══██╔══╝██╔══██╗██╔══██╗╚██╗ ██╔╝
  ██║  ███╗██║   ██║   ██████╔╝███████║ ╚████╔╝ 
  ██║   ██║██║   ██║   ██╔══██╗██╔══██║  ╚██╔╝  
  ╚██████╔╝██║   ██║   ██║  ██║██║  ██║   ██║   
   ╚═════╝ ╚═╝   ╚═╝   ╚═╝  ╚═╝╚═╝  ╚═╝   ╚═╝   
    Official Wiki of the GitRay Repository!
```
>**Back to [Home](https://github.com/jonasyr/gitray/wiki)**
---

## Table of Contents

- [Description](#description)
- [Implementation](#implementation)
- [Structure](#structure)
    - [Project path and file name](#project-path-and-file-name)
    - [Related files](#related-files)
- [UML-Diagrams](#uml-diagrams)
    - [Package diagram](#package-diagram)
    - [Activity diagram](#activity-diagram)
    - [Object diagram](#object-diagram)
    - [Class diagram](#class-diagram)

## Description

**Overview of the root-config component:**
- Centralized configuration system for the GitRay monorepo that manages ESLint, Prettier, TypeScript, and PNPM workspace settings
- Provides consistent code quality standards, formatting rules, and build processes across all packages and applications
- Enables shared development workflows through unified linting, testing, and build scripts
- Includes professional service orchestration through the start.sh script for environment management

**Scripts:**
- **Environment Management**: `app`, `start`, `quick`
    - Professional service orchestration via start.sh script
- **Development**: `dev`, `dev:frontend`, `dev:backend`
    - Start development servers with shared-types building
- **Building**: `build`, `build:shared-types`, `build:apps`
    - Compile and build applications with proper dependency order
- **Testing**: `test`, `test:ui`, `test:frontend`, `test:backend`, `test:watch`, `test:watch:changed`
    - Comprehensive test suites with Vitest
- **Coverage**: `test:coverage`, `test:coverage:frontend`, `test:coverage:backend`, `test:coverage:merge`, `test:coverage:report`
    - Advanced coverage reporting with merged results
- **Linting**: `lint`, `lint:fix`, `lint:md`
    - Modern ESLint 9.x with TypeScript, React, and SonarJS rules
- **Formatting**: `format`
    - Code formatting with Prettier 3.x
- **Maintenance**: `clean`, `clean:dist`, `clean:cache`, `clean:node_modules`, `clean:all`, `rebuild`
    - Comprehensive cleanup utilities
- **Environment Control**: `env:status`, `env:stop`, `env:clean`
    - Environment state management via `start.sh`

## Implementation

**What does this component exactly:**
- Defines monorepo structure and workspace configuration via `pnpm-workspace.yaml`
- Configures modern code quality tools with ESLint 9.x flat config, Prettier 3.x, and TypeScript 5.7.x
- Provides comprehensive npm scripts for development, building, testing, and maintenance tasks
- Sets up pre-commit hooks through Husky and lint-staged for automated code quality checks
- Manages shared TypeScript types through the `@gitray/shared-types` package with dual CJS/ESM builds
- Orchestrates development environment through professional `start.sh` script with service management
- Implements advanced test coverage merging with NYC for unified coverage reports across apps

**What is the trigger of this component:**
- Automatically triggered during development workflows (commit hooks, build processes)
- Manually invoked through npm/pnpm scripts (`lint`, `format`, `build`, `test`, etc.)
- Activated during CI/CD pipelines for code quality validation
- Used by IDE/editors for real-time linting and formatting with modern ESLint flat config
- Environment orchestration triggered via `start.sh` script commands

**What happens with the GUI:**
- No direct GUI interaction - this is a configuration-only component
- Provides foundation for consistent code formatting and quality across frontend applications
- Enables proper IDE integration for linting and formatting feedback with TypeScript project references
- Supports Vitest UI for interactive testing experience

**What happens in the background/Backend:**
- ESLint 9.x validates code quality with flat config system, TypeScript rules, React hooks, JSX accessibility, and SonarJS complexity analysis
- Prettier 3.x automatically formats code according to defined style rules
- Pre-commit hooks run linting and formatting checks before allowing commits via lint-staged
- PNPM workspace manages dependencies with lockfile version 10.12.2 and enables cross-package development
- Build processes compile shared types with dual output (CJS/ESM) and distribute them across applications
- TypeScript project references enable efficient incremental compilation
- Vitest provides modern testing with coverage reporting and project-based configuration

## Structure

### Project path and file name

**root-config component:**
- File name: `package.json`
- File name: `eslint.config.mjs`
- File name: `prettier.config.js`
- File name: `pnpm-workspace.yaml`
- Project path: `/` (root directory)

### Related files

1. File name and project path: `package.json` - `/package.json`
2. File name and project path: `eslint.config.mjs` - `/eslint.config.mjs`
3. File name and project path: `prettier.config.js` - `/prettier.config.js`
4. File name and project path: `pnpm-workspace.yaml` - `/pnpm-workspace.yaml`
5. File name and project path: `pnpm-lock.yaml` - `/pnpm-lock.yaml`
6. File name and project path: `tsconfig.json` - `/tsconfig.json`
7. File name and project path: `vitest.config.ts` - `/vitest.config.ts`
8. File name and project path: `@gitray/shared-types` - `/packages/shared-types/`

## UML-Diagrams

### Package diagram

![Root Config Package Diagram](images/svg/Root%20Config%20Package%20Diagram.svg)

### Activity diagram

![Root Config Activity Diagram](images/svg/Root%20Config%20Activity%20Diagram.svg)

### Object diagram

![Root Config Object Diagram](images/svg/Root%20Config%20Object%20Diagram.svg)

### Class diagram

![Root Config Class Diagram](images/svg/Root%20Config%20Class%20Diagram.svg)
