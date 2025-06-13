## Table of Contents

- [Description](#description)
- [Structure](#structure)
    - [Conventions](#conventions)
    - [Requirements](#requirements)
    - [Arrange-Act-Assert (AAA) pattern](#arrange-act-assert-AAA-pattern)
    - [Happy Path Method](#happy-path-method)
- [Explanation](#explanation)

## Description

This is the Structure of Unit Testing in GitRay. This documentation shows the best practices used for unit testing.

## Structure

### Technologies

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

### Conventions

**File names:**
- _Frontend tests_
    - `NameOftheRelatedFile.test.tsx` files for React components
- _Backend tests_
    - `NameOftheRelatedFile.test.ts` files for services, routes, and utilities

**Path:**
- _Backend tests_
    - `gitray/apps/backend/__tests__`
- _Frontend tests_
    - `gitray/apps/frontend/__tests__`

### Requirements

**Unit Test should:**
- have a code-coverage of at least 80%.
- include the Arrange-Act-Assert (AAA) pattern
- cover the Happy Path Method

### Arrange-Act-Assert (AAA) pattern

The AAA pattern is a fundamental structuring method for unit tests in test automation, which is particularly widespread in Jasmine and similar test frameworks. This three-step structure follows a clear sequence that significantly increases the readability of the tests and speeds up error analysis.

- _Arrange (prepare)_
    - In this phase, all the necessary test requirements are created:
        - Instantiation of objects.
        - Initialization of test variables.
        - Configuration of mocks and spies.
        - The definition of expected results.
    - This phase often replaces redundant `beforeEach` calls.
- _Act (Execute)_
    - This section should be as short and precise as possible.
    - Only the method to be tested is called here.
    - Ideally, this section should consist of only a single statement to maximize test clarity and focus on the specific functionality.
- _Assert (check)_
    - In the last step, expectations are formulated using `expect()` statements, which check the actual behavior against the expected behavior.
    - Here, return values, method calls or state changes can be validated.
    - Multiple assertions are possible, but should test the same aspect.

### Happy Path Method

- For each service, implement at least tests for valid inputs, null values, empty arrays and incorrect API responses.

## Explanation

- Vitest because its fast, TypeScript-native and Vite-compatible testing framework.
- Having consistent file names and dedicated `__tests__` folders for backend and frontend makes tests easy to find and keeps contexts cleanly separated.
- Enforcing ≥80% coverage ensures critical logic is exercised and signals when new code needs proper tests rather than letting gaps accumulate.
- The Arrange-Act-Assert pattern gives every test a uniform, three-step structure—setup, execution, and verification—so readers immediately understand what’s being tested and why.
- Covering happy-path scenarios and edge cases (nulls, empty arrays, bad API responses) balances confidence in normal operation with resilience against failures.