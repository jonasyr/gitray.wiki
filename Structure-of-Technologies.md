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
- [Structure](#structure)
    - [Frontend Technologies](#frontend-technologies)
    - [Backend Technologies](#backend-technologies)
    - [Unit Testing Technologies](#unit-testing-technologies)
        - [Primary Testing Framework](#primary-testing-framework)
        - [Frontend Testing Stack](#frontend-testing-stack)
        - [Backend Testing Stack](#backend-testing-stack)
        - [Additional Testing Tools](#additional-testing-tools)
        - [Code Coverage](#code-coverage)
        - [Performance Testing](#performance-testing)
    - [Package Manager](#package-manager)
    - [Other Tools and Libraries](#other-tools-and-libraries)
- [Explanation](#explanation)

## Description

This is the structure of the `frontend` and `backend` technologies, as well as the used `package manager` and `other tools and libraries`.

## Structure

### Frontend Technologies

- `React (v19.1)`
	- Component‑based UI library.
	- Chosen for its ecosystem, TypeScript support and seamless HMR via Vite.
- `Vite (v6.3)`
	- Next‑gen build tool with native ES module support and ultra‑fast cold starts.
- `TypeScript (~5.7)`
	- Static typing for early error detection, better refactoring and IDE integration.
- `Tailwind CSS (v4.1)`
	- Utility‑first CSS framework for rapid, consistent styling without leaving markup.
- `ESLint + Prettier`
	- Enforces code quality and consistent formatting across the team.

### Backend Technologies

- `Node.js + Express (v5.1)`
	- Minimal, flexible HTTP server framework.
	- Chosen for low boilerplate and rich middleware ecosystem.
- `TypeScript (~5.7)`
	- Ensures type safety end‑to‑end, aligning with front‑end stack.
- `simple‑git (v3.27)`
	- Programmatic Git operations with familiar API.
- `dotenv (v16.5)`
	- Manages environment variables securely.
- `cors (v2.8)`
	- Enables cross‑origin API access.
- `winston (v3.17)`
	- Professional logging with multiple transports and log rotation.
- `helmet (v8.1)`
	- Security middleware for Express.
- `express-rate-limit (v7.5)`
	- Rate limiting middleware.
- `ioredis (v5.6)`
	- Redis client for caching and distributed operations.

### Unit Testing Technologies

#### Primary Testing Framework

- `Vitest 3.2.3`
- _Configuration_
    - Multi-project setup with separate configurations for frontend and backend.

#### Frontend Testing Stack

- _Test Runner_
    - `Vitest` with `React` support
- _Testing Environment_
    - `jsdom` (v26.1) for DOM simulation
- _React Testing_
    - `@testing-library/react` (v14.3.1) - Component testing utilities
    - `@testing-library/user-event` (v14.6.1) - User interaction simulation
    - `@testing-library/jest-dom` (v6.6.3) - DOM matchers and assertions
- _Test Setup_
    - Custom setup file at `test-setup.ts` with:
        - Automatic cleanup after each test
        - Mock for `window.matchMedia`
    - `React 19` compatibility configuration
- _Performance Optimization_
    - Thread pool with 80% of available CPU cores

#### Backend Testing Stack

- _Test Runner_
    - `Vitest` with `Node.js` environment
- _HTTP Testing_
    - `supertest` (v7.1.0) for API endpoint testing
- _Environment_
    - Pure `Node.js` environment
- _Timeout_
    - 10-second test timeout configuration
- _Performance Optimization_
    - Thread pool with 80% of available CPU cores

#### Additional Testing Tools

- _Mocking_
    - Built-in Vitest mocking capabilities `vi.mock()`
- _UI Testing_
    - Vitest UI for interactive test running.
- `Watch Mode`
    - File watching for continuous testing during development.

#### Code Coverage

- _Provider_
    - V8 coverage provider (`@vitest/coverage-v8`)
- _Multi-project coverage_
    - Separate coverage for frontend and backend
- _Coverage merging_
    - Uses `nyc` (v17.1) to merge coverage reports from both projects
- _Output formats_
    - HTML, LCOV, and text reports
- _Exclusions_
    - Comprehensive exclusion lists to avoid coverage pollution

#### Performance Testing

- _Framework_
    - K6 for load testing    
- _Features_
    - Custom metrics tracking
    - Multiple test scenarios (smoke, stress)
    - HTML reporting capability via `k6-html-reporter`

### Package Manager

- `pnpm (v10.12)`
	- Disk‑efficient installs, strict workspace management and fast CLI.

### Other Tools and Libraries

#### Development Tools
- `nodemon (v3.1)`, `tsx (v4.20)`
	- for live‑reload development with TypeScript support.
- `husky (v8.0)`, `lint-staged (v15.5)`
	- for pre‑commit linting & formatting.

#### Linting and Code Quality
- `@eslint/js (v9.27)`, `eslint-plugin-react-hooks (v5.2)`, `eslint-plugin-jsx-a11y (v6.10)`
	- for advanced lint rules.
- `eslint-plugin-sonarjs (v3.0)`
	- for SonarJS code quality rules.
- `markdownlint-cli2 (v0.17)`
	- for Markdown linting.

#### Frontend Libraries
- `axios (v1.9)`
	- HTTP client for API requests.
- `apexcharts (v4.7)` / `react-apexcharts (v1.7)`
	- for data visualizations and charts.
- `react-calendar-heatmap (v1.10)`
	- for calendar-based data visualization.
- `react-select (v5.10)`
	- enhanced select components.
- `date-fns (v4.1)`
	- date utility library.
- `@rive-app/react-canvas (v4.21)`
	- for interactive animations.

#### Backend Libraries
- `express-validator (v7.2)`
	- request validation middleware.
- `prom-client (v15.1)`
	- Prometheus metrics collection.
- `nanoid (v5.1)`
	- unique ID generation.
- `zod (v3.25)`
	- TypeScript-first schema validation.

#### Shared Packages
- `@gitray/shared-types`
	- workspace package for shared TypeScript types between frontend and backend.

## Explanation

- _Vitest:_ fast, TypeScript-native and Vite-compatible testing framework.
- _Performance & DX:_ `Vite` & `pnpm` speed up feedback loops.
- _Type Safety:_ `TypeScript` prevents a whole class of runtime errors.
- _Ecosystem:_ `React` & `Express` have vast community support.
- _Monitoring:_ Integrated logging, metrics, and performance testing.
- _Security:_ Helmet, rate limiting, and input validation.