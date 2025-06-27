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

- `React (v19)`
	- Component‑based UI library.
	- Chosen for its ecosystem, TypeScript support and seamless HMR via Vite.
- `Vite (v6)`
	- Next‑gen build tool with native ES module support and ultra‑fast cold starts.
- `TypeScript (~5.7)`
	- Static typing for early error detection, better refactoring and IDE integration.
- `Tailwind CSS (v4)`
	- Utility‑first CSS framework for rapid, consistent styling without leaving markup.
- `ESLint + Prettier`
	- Enforces code quality and consistent formatting across the team.

### Backend Technologies

- `Node.js + Express (v5)`
	- Minimal, flexible HTTP server framework.
	- Chosen for low boilerplate and rich middleware ecosystem.
- `TypeScript`
	- Ensures type safety end‑to‑end, aligning with front‑end stack.
- `simple‑git`
	- Programmatic Git operations with familiar API.
- `dotenv`
	- Manages environment variables securely.
- `cors`
	- Enables cross‑origin API access.

### Unit Testing Technologies

#### Primary Testing Framework

- `Vitest 3.2.3`
- _Configuration_
    - Multi-project setup with separate configurations for frontend and backend.

#### Frontend Testing Stack

- _Test Runner_
    - `Vitest` with `React` support
- _Testing Environment_
    - `jsdom` for DOM simulation
- _React Testing_
    - `@testing-library/react` (v14.3.1) - Component testing utilities
    - `@testing-library/user-event` (v14.6.1) - User interaction simulation
    - `@testing-library/jest-dom` (v6.6.3) - DOM matchers and assertions
- _Test Setup_
    - Custom setup file at `test-setup.ts` with:
        - Automatic cleanup after each test
        - Mock for `window.matchMedia`
    - `React 19` compatibility configuration

#### Backend Testing Stack

- _Test Runner_
    - `Vitest` with `Node.js` environment
- _HTTP Testing_
    - `supertest` (v7.1.0) for API endpoint testing
- _Environment_
    - Pure `Node.js` environment
- _Timeout_
    - 10-second test timeout configuration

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
    - Uses `nyc` to merge coverage reports from both projects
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
    - HTML reporting capability

### Package Manager

- `pnpm (v10)`
	- Disk‑efficient installs, strict workspace management and fast CLI.

### Other Tools and Libraries

- `nodemon`, `ts-node`
	- for live‑reload development.
- `husky`, `lint-staged`
	- for pre‑commit linting & formatting.
- `@eslint/js`, `eslint-plugin-react-hooks`, `jsx-a11y`
	- for advanced lint rules.
- `D3.js` / `visx` (planned)
	- for data visualizations.

## Explanation

- _Vitest:_ fast, TypeScript-native and Vite-compatible testing framework.
- _Performance & DX:_ `Vite` & `pnpm` speed up feedback loops.
- _Type Safety:_ `TypeScript` prevents a whole class of runtime errors.
- _Ecosystem:_ `React` & `Express` have vast community support.