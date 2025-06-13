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

...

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

- **Performance & DX:** `Vite` & `pnpm` speed up feedback loops.
- **Type Safety:** `TypeScript` prevents a whole class of runtime errors.
- **Ecosystem:** `React` & `Express` have vast community support.