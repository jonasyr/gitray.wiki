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
- Configured for both frontend and backend testing in the monorepo using project-based configuration.
- Includes comprehensive test coverage reporting with v8 provider and coverage merging across projects.
- Supports TypeScript out of the box with proper type checking and path aliases.
- Features UI mode for interactive test running and debugging.

## Implementation

**What does this feature exactly do:**
- `Vitest` serves as the primary testing framework for the entire GitRay project.
- It runs unit tests, integration tests, and generates coverage reports for both frontend and backend applications.
- Uses a multi-project setup with separate configurations for frontend (React/JSDOM) and backend (Node.js) environments.
- Provides coverage merging capabilities to generate unified coverage reports across the monorepo.

**What is the trigger of this feature:**
- Triggered via pnpm scripts with granular control:
  - `test` - Run all tests across projects
  - `test:frontend` / `test:backend` - Run tests for specific projects
  - `test:watch` - Watch mode for development
  - `test:ui` - Interactive UI mode
  - `test:coverage` - Full coverage workflow with merging and reporting
- Can be executed manually through command line.
- Integrated into CI/CD pipelines for automated testing.
- Watch mode triggers on file changes during development.

**What happens with the GUI:**
- Terminal-based interface showing test results, pass/fail status, and coverage metrics.
- Interactive UI mode available via `@vitest/ui` for visual test management and debugging.
- In watch mode, provides interactive interface for filtering and re-running tests.
- Integrates with VS Code testing extensions for in-editor test running.

**What happens in the background/Backend:**
- Compiles TypeScript files on-the-fly using Vite's transformer with path alias resolution.
- Executes test suites in parallel for better performance across multiple projects.
- Collects code coverage data using v8 provider with comprehensive exclusion patterns.
- Manages separate test environments (Node.js for backend, JSDOM for frontend).
- Handles mocking and stubbing of dependencies including DOM APIs.
- Merges coverage reports from multiple projects using nyc for unified reporting.

## Structure

### Project path and file name

**Vitest Testing Framework:**
- File name: `vitest.config.ts`
- Project path: `gitray/vitest.config.ts`
  - Root workspace configuration managing multi-project setup
- Project path: `gitray/apps/backend/vitest.config.ts`
  - Backend-specific configuration with Node.js environment
- Project path: `gitray/apps/frontend/vitest.config.ts`
  - Frontend-specific configuration with JSDOM environment and React support

### Related files

1. File name and project path: `gitray/tsconfig.json` - Root TypeScript configuration
2. File name and project path: `gitray/package.json` - Root package with test scripts and dependencies
3. File name and project path: `gitray/apps/frontend/src/test-setup.ts` - Frontend test setup with DOM mocking
4. File name and project path: `gitray/apps/backend/__tests__/**/*.test.ts` - Backend test files
5. File name and project path: `gitray/apps/frontend/__tests__/**/*.test.tsx` - Frontend test files with React components
6. File name and project path: `gitray/apps/backend/package.json` - Backend-specific dependencies
7. File name and project path: `gitray/apps/frontend/package.json` - Frontend-specific dependencies
8. File name and project path: `gitray/packages/shared-types/src/index.ts` - Shared types package with alias resolution

### Technology

**List of Technologies:**
- `Vitest` ^3.2.3 - Testing framework with multi-project support
- `@vitest/ui` ^3.2.3 - Interactive UI for test management
- `@vitest/coverage-v8` ^3.2.3 - Code coverage provider
- TypeScript ~5.7.3 - Type-safe testing with full ES modules support
- Vite - Build tool and dev server with fast HMR
- `Node.js` - Runtime environment for backend tests
- `JSDOM` - DOM environment simulation for frontend tests
- `@testing-library/react` - React component testing utilities
- `@testing-library/jest-dom` - Additional DOM matchers
- `@vitejs/plugin-react` - React support in Vite
- `nyc` ^17.1.0 - Coverage report merging and formatting
- ESM - ES Modules support throughout the project
- Path aliases - @gitray/shared-types for cross-package imports

## UML-Diagrams

### Package diagram VitestTestingFrameworkPackageDiagram.puml

```plantuml
@startuml Vitest Testing Framework Package Diagram
!theme plain
skinparam defaultFontSize 11
skinparam packageStyle rectangle
skinparam linetype ortho

' Color scheme for different package types
skinparam package<<root>> {
    BackgroundColor LightBlue
    BorderColor DarkBlue
}

skinparam package<<app>> {
    BackgroundColor LightGreen
    BorderColor DarkGreen
}

skinparam package<<config>> {
    BackgroundColor LightYellow
    BorderColor Orange
}

skinparam package<<test>> {
    BackgroundColor LightPink
    BorderColor Red
}

skinparam package<<shared>> {
    BackgroundColor LightGray
    BorderColor DarkGray
}

' Root workspace package
package "GitRay Workspace" <<root>> {
    
    ' Root configuration files
    package "Root Configuration" <<config>> {
        artifact "vitest.config.ts\n(Multi-project setup)" as rootVitest
        artifact "package.json\n(Test scripts & deps)" as rootPackage
        artifact "tsconfig.json" as rootTsconfig
    }
    
    ' Shared types package
    package "packages/shared-types" <<shared>> {
        artifact "@gitray/shared-types\nindex.ts" as sharedTypes
    }
    
    ' Backend application
    package "apps/backend" <<app>> {
        
        package "Backend Config" <<config>> {
            artifact "vitest.config.ts\n(Node.js env)" as backendVitest
            artifact "package.json" as backendPackage
        }
        
        package "Backend Tests" <<test>> {
            artifact "__tests__/\nindex.test.ts" as backendIndexTest
            artifact "__tests__/\naggregateCommits.test.ts" as backendAggregateTest
            
            package "Middleware Tests" <<test>> {
                artifact "middlewares/\nerrorHandler.test.ts" as middlewareTests
            }
            
            package "Route Tests" <<test>> {
                artifact "routes/\ncommitRoutes.test.ts" as routeTests
                artifact "routes/\nhealthRoutes.test.ts" as healthTests
                artifact "routes/\nrepositoryRoutes.test.ts" as repoTests
                artifact "routes/\nindex.test.ts" as routeIndexTests
            }
            
            package "Service Tests" <<test>> {
                artifact "services/\ngitService.test.ts" as serviceTests
                artifact "services/\ncache.test.ts" as cacheTests
            }
            
            package "Utility Tests" <<test>> {
                artifact "utils/\ncleanupScheduler.test.ts" as utilTests
                artifact "utils/\ngracefulShutdown.test.ts" as shutdownTests
            }
        }
    }
    
    ' Frontend application
    package "apps/frontend" <<app>> {
        
        package "Frontend Config" <<config>> {
            artifact "vitest.config.ts\n(JSDOM + React)" as frontendVitest
            artifact "package.json" as frontendPackage
            artifact "src/test-setup.ts\n(DOM mocking)" as testSetup
        }
        
        package "Frontend Tests" <<test>> {
            artifact "__tests__/\nApp.test.tsx" as appTest
            artifact "__tests__/\nmain.test.tsx" as mainTest
            
            package "Component Tests" <<test>> {
                artifact "components/\nActivityHeatmap.test.tsx" as heatmapTest
                artifact "components/\nCommitList.test.tsx" as commitListTest
                artifact "components/\nRiveLoader.test.tsx" as riveLoaderTest
                artifact "components/\nRiveLogo.test.tsx" as riveLogoTest
            }
            
            package "Page Tests" <<test>> {
                artifact "pages/\nMainPage.test.tsx" as pageTests
            }
            
            package "Service Tests" <<test>> {
                artifact "services/\napi.test.tsx" as apiTests
                artifact "services/\napiExtended.test.tsx" as apiExtendedTests
            }
            
            package "Utility Tests" <<test>> {
                artifact "utils/\ndateUtils.test.tsx" as utilityTests
            }
        }
    }
    
    ' External dependencies
    package "External Dependencies" <<shared>> {
        artifact "vitest ^3.2.3\n(Test framework)" as vitestDep
        artifact "@vitest/ui ^3.2.3\n(Interactive UI)" as vitestUI
        artifact "@vitest/coverage-v8 ^3.2.3\n(Coverage provider)" as coverageDep
        artifact "nyc ^17.1.0\n(Coverage merging)" as nycDep
        artifact "@testing-library/react\n(React testing)" as testingLibrary
        artifact "@testing-library/jest-dom\n(DOM matchers)" as jestDom
    }
}

' Relationships
rootVitest --> backendVitest : "projects"
rootVitest --> frontendVitest : "projects"

backendVitest --> backendIndexTest : "runs"
backendVitest --> middlewareTests : "runs"
backendVitest --> routeTests : "runs"
backendVitest --> serviceTests : "runs"
backendVitest --> utilTests : "runs"

frontendVitest --> appTest : "runs"
frontendVitest --> heatmapTest : "runs"
frontendVitest --> pageTests : "runs"
frontendVitest --> apiTests : "runs"

frontendVitest --> testSetup : "setupFiles"

backendVitest --> sharedTypes : "alias resolve"
frontendVitest --> sharedTypes : "alias resolve"

rootPackage --> vitestDep : "dependency"
rootPackage --> vitestUI : "dependency"
rootPackage --> coverageDep : "dependency"
rootPackage --> nycDep : "dependency"

frontendVitest --> testingLibrary : "uses"
frontendVitest --> jestDom : "uses"

' Coverage flow
backendVitest -.-> nycDep : "coverage merge"
frontendVitest -.-> nycDep : "coverage merge"

note top of rootVitest
Multi-project configuration
manages frontend & backend
test execution
end note

note right of testSetup
DOM API mocking
@testing-library/jest-dom
cleanup after each test
end note

note bottom of nycDep
Merges coverage from
frontend & backend
Generates unified reports
end note

@enduml
```

### Activity diagram VitestTestingFrameworkActivityDiagram.puml

```plantuml
@startuml Vitest Testing Framework Activity Diagram
!theme plain
skinparam defaultFontSize 11
skinparam activityFontSize 10
skinparam noteFontSize 9

' Color scheme for different activity types
skinparam activity {
    BackgroundColor LightBlue
    BorderColor DarkBlue
    FontColor Black
}

skinparam activity<<config>> {
    BackgroundColor LightYellow
    BorderColor Orange
}

skinparam activity<<test>> {
    BackgroundColor LightGreen
    BorderColor DarkGreen
}

skinparam activity<<coverage>> {
    BackgroundColor LightPink
    BorderColor Red
}

skinparam activity<<background>> {
    BackgroundColor LightGray
    BorderColor DarkGray
}

title Vitest Testing Framework Execution Flow

start

:Developer triggers test command;
note right: pnpm test, pnpm test:watch, etc.

:Load root vitest.config.ts<<config>>;
note right
Multi-project configuration
References frontend & backend configs
end note

fork
    :Load backend/vitest.config.ts<<config>>;
    note right
    Node.js environment
    Include backend test patterns
    Configure v8 coverage
    Set up shared-types alias
    end note
fork again
    :Load frontend/vitest.config.ts<<config>>;
    note right
    JSDOM environment
    React plugin enabled
    Load test-setup.ts
    Configure DOM mocking
    end note
end fork

:Parse project configurations<<config>>;

if (Coverage requested?) then (yes)
    :Initialize coverage providers<<coverage>>;
    note right: v8 provider for both projects
else (no)
endif

fork
    :Scan backend test files<<test>>;
    note right
    **/*.{test,spec}.{ts,js}
    __tests__/**/*.test.ts
    end note
    
    :Execute backend tests<<test>>;
    fork
        :Run unit tests<<test>>;
        :Test services (gitService, cache)<<test>>;
    fork again
        :Test routes (commit, health, repository)<<test>>;
    fork again
        :Test middlewares (errorHandler)<<test>>;
    fork again
        :Test utilities (cleanup, shutdown)<<test>>;
    end fork
    
    if (Backend tests pass?) then (yes)
        if (Coverage enabled?) then (yes)
            :Generate backend coverage<<coverage>>;
            :Save coverage-final.json<<coverage>>;
        else (no)
        endif
    else (no)
        :Report backend test failures;
        stop
    endif

fork again
    :Scan frontend test files<<test>>;
    note right
    **/*.{test,spec}.{ts,tsx}
    __tests__/**/*.test.tsx
    end note
    
    :Setup test environment<<background>>;
    :Load test-setup.ts<<background>>;
    note right
    Initialize @testing-library/jest-dom
    Mock window.matchMedia
    Setup cleanup after each test
    end note
    
    :Execute frontend tests<<test>>;
    fork
        :Test React components<<test>>;
        :Test ActivityHeatmap, CommitList, etc.<<test>>;
    fork again
        :Test pages (MainPage)<<test>>;
    fork again
        :Test services (api, apiExtended)<<test>>;
    fork again
        :Test utilities (dateUtils)<<test>>;
    fork again
        :Test main App component<<test>>;
    end fork
    
    if (Frontend tests pass?) then (yes)
        if (Coverage enabled?) then (yes)
            :Generate frontend coverage<<coverage>>;
            :Save coverage-final.json<<coverage>>;
        else (no)
        endif
    else (no)
        :Report frontend test failures;
        stop
    endif
end fork

:Aggregate test results;

if (All tests pass?) then (yes)
    if (Coverage workflow requested?) then (yes)
        :Clean previous coverage output<<coverage>>;
        :Copy frontend coverage to .nyc_output<<coverage>>;
        :Copy backend coverage to .nyc_output<<coverage>>;
        :Merge coverage files with nyc<<coverage>>;
        note right
        nyc merge .nyc_output .nyc_output/out.json
        end note
        :Generate unified coverage report<<coverage>>;
        note right
        HTML, LCOV, and text formats
        Output to ./coverage directory
        end note
    else (no)
    endif
    
    if (Watch mode active?) then (yes)
        :Watch for file changes<<background>>;
        note right
        Monitor test files and source files
        Re-run affected tests on changes
        end note
        :File changed?;
        if (yes) then
            :Re-run affected tests<<test>>;
            goto :Aggregate test results;
        else (no)
            goto :Watch for file changes<<background>>;
        endif
    else (no)
    endif
    
    :Display test summary;
    note right
    Pass/fail counts
    Execution time
    Coverage percentages (if enabled)
    end note
    
else (no)
    :Display test failures;
    :Exit with error code;
    stop
endif

if (UI mode active?) then (yes)
    :Launch interactive UI<<background>>;
    note right
    @vitest/ui provides web interface
    Test filtering and debugging
    Real-time test execution
    end note
else (no)
endif

:Clean up test environment<<background>>;
stop

note bottom
**Available Commands:**
• pnpm test - Run all tests
• pnpm test:frontend - Frontend only
• pnpm test:backend - Backend only  
• pnpm test:watch - Watch mode
• pnpm test:ui - Interactive UI
• pnpm test:coverage - Full coverage workflow
end note

@enduml
```

### Object diagram VitestTestingFrameworkObjectDiagram.puml

```plantuml
@startuml Vitest Testing Framework Object Diagram
!theme plain
skinparam defaultFontSize 11
skinparam objectFontSize 10
skinparam noteFontSize 9

' Color scheme for different object types
skinparam object {
    BackgroundColor LightBlue
    BorderColor DarkBlue
}

skinparam object<<config>> {
    BackgroundColor LightYellow
    BorderColor Orange
}

skinparam object<<test>> {
    BackgroundColor LightGreen
    BorderColor DarkGreen
}

skinparam object<<coverage>> {
    BackgroundColor LightPink
    BorderColor Red
}

skinparam object<<dependency>> {
    BackgroundColor LightGray
    BorderColor DarkGray
}

skinparam object<<environment>> {
    BackgroundColor LightCyan
    BorderColor DarkCyan
}

title Vitest Testing Framework Runtime Object Instance

' Root configuration object
object "rootConfig: VitestConfig" as rootConfig <<config>> {
    test.projects = ["./apps/frontend/vitest.config.ts", "./apps/backend/vitest.config.ts"]
    configFile = "vitest.config.ts"
    root = "/mnt/d/gitProjekte/gitray"
}

' Backend configuration object
object "backendConfig: VitestConfig" as backendConfig <<config>> {
    test.globals = true
    test.environment = "node"
    test.include = ["**/*.{test,spec}.{ts,js}"]
    test.exclude = ["node_modules", "dist", "coverage"]
    test.testTimeout = 10000
    test.coverage.provider = "v8"
    test.coverage.include = ["src/**"]
    test.coverage.extension = [".ts"]
    resolve.alias["@gitray/shared-types"] = "../../packages/shared-types/src"
}

' Frontend configuration object
object "frontendConfig: VitestConfig" as frontendConfig <<config>> {
    test.globals = true
    test.environment = "jsdom"
    test.setupFiles = ["./src/test-setup.ts"]
    test.include = ["**/*.{test,spec}.{ts,tsx}"]
    test.exclude = ["node_modules", "dist", "coverage"]
    test.css = false
    test.coverage.provider = "v8"
    test.coverage.include = ["src/**"]
    test.coverage.extension = [".ts", ".tsx"]
    plugins = [react()]
    resolve.alias["@gitray/shared-types"] = "../../packages/shared-types/src"
}

' Test environment objects
object "backendEnv: NodeTestEnvironment" as backendEnv <<environment>> {
    name = "node"
    global = NodeJS.Global
    console = console
    setTimeout = setTimeout
    clearTimeout = clearTimeout
}

object "frontendEnv: JSDOMTestEnvironment" as frontendEnv <<environment>> {
    name = "jsdom"
    window = Window
    document = Document
    localStorage = Storage
    sessionStorage = Storage
    navigator = Navigator
    location = Location
}

' Test suite objects
object "backendTestSuite: TestSuite" as backendTestSuite <<test>> {
    name = "backend"
    files = [
        "__tests__/index.test.ts",
        "__tests__/aggregateCommits.test.ts",
        "__tests__/middlewares/errorHandler.test.ts",
        "__tests__/routes/commitRoutes.test.ts",
        "__tests__/routes/healthRoutes.test.ts",
        "__tests__/routes/repositoryRoutes.test.ts",
        "__tests__/services/gitService.test.ts",
        "__tests__/services/cache.test.ts",
        "__tests__/utils/cleanupScheduler.test.ts",
        "__tests__/utils/gracefulShutdown.test.ts"
    ]
    passed = 42
    failed = 0
    skipped = 3
    duration = 2.5s
}

object "frontendTestSuite: TestSuite" as frontendTestSuite <<test>> {
    name = "frontend"
    files = [
        "__tests__/App.test.tsx",
        "__tests__/main.test.tsx",
        "__tests__/components/ActivityHeatmap.test.tsx",
        "__tests__/components/CommitList.test.tsx",
        "__tests__/components/RiveLoader.test.tsx",
        "__tests__/components/RiveLogo.test.tsx",
        "__tests__/pages/MainPage.test.tsx",
        "__tests__/services/api.test.tsx",
        "__tests__/services/apiExtended.test.tsx",
        "__tests__/utils/dateUtils.test.tsx"
    ]
    passed = 38
    failed = 0
    skipped = 2
    duration = 3.1s
}

' Coverage objects
object "backendCoverage: CoverageReport" as backendCoverage <<coverage>> {
    provider = "v8"
    outputFile = "apps/backend/coverage/coverage-final.json"
    lines = { total: 245, covered: 198, pct: 80.8 }
    functions = { total: 87, covered: 74, pct: 85.1 }
    branches = { total: 56, covered: 45, pct: 80.4 }
    statements = { total: 245, covered: 198, pct: 80.8 }
}

object "frontendCoverage: CoverageReport" as frontendCoverage <<coverage>> {
    provider = "v8"
    outputFile = "apps/frontend/coverage/coverage-final.json"
    lines = { total: 189, covered: 156, pct: 82.5 }
    functions = { total: 64, covered: 58, pct: 90.6 }
    branches = { total: 42, covered: 38, pct: 90.5 }
    statements = { total: 189, covered: 156, pct: 82.5 }
}

object "mergedCoverage: CoverageReport" as mergedCoverage <<coverage>> {
    outputFile = ".nyc_output/out.json"
    reportDir = "./coverage"
    formats = ["html", "lcov", "text"]
    lines = { total: 434, covered: 354, pct: 81.6 }
    functions = { total: 151, covered: 132, pct: 87.4 }
    branches = { total: 98, covered: 83, pct: 84.7 }
    statements = { total: 434, covered: 354, pct: 81.6 }
}

' Test setup object
object "testSetup: TestSetup" as testSetup <<test>> {
    setupFile = "apps/frontend/src/test-setup.ts"
    imports = ["@testing-library/jest-dom"]
    cleanup = "afterEach(() => cleanup())"
    mocks = {
        "window.matchMedia" = "vi.fn().mockImplementation(...)",
        "window.ResizeObserver" = "vi.fn().mockImplementation(...)"
    }
}

' External dependency objects
object "vitest: VitestFramework" as vitest <<dependency>> {
    version = "^3.2.3"
    type = "testing-framework"
    features = ["globals", "watch", "coverage", "ui"]
}

object "vitestUI: VitestUI" as vitestUI <<dependency>> {
    version = "^3.2.3"
    type = "ui-interface"
    port = 51204
    url = "http://localhost:51204/__vitest__/"
}

object "coverageV8: CoverageProvider" as coverageV8 <<dependency>> {
    version = "^3.2.3"
    type = "coverage-provider"
    engine = "v8"
    formats = ["json", "html", "lcov", "text"]
}

object "nyc: CoverageMerger" as nyc <<dependency>> {
    version = "^17.1.0"
    type = "coverage-merger"
    inputDir = ".nyc_output"
    outputDir = "./coverage"
}

object "testingLibrary: TestingUtility" as testingLibrary <<dependency>> {
    package = "@testing-library/react"
    features = ["render", "screen", "fireEvent", "waitFor"]
    environment = "jsdom"
}

object "jestDom: DOMMatchers" as jestDom <<dependency>> {
    package = "@testing-library/jest-dom"
    matchers = ["toBeInTheDocument", "toHaveClass", "toBeVisible"]
    extends = "expect"
}

' Package.json script objects
object "testScripts: PackageScripts" as testScripts {
    "test" = "vitest run"
    "test:ui" = "vitest --ui"
    "test:frontend" = "vitest run --project frontend"
    "test:backend" = "vitest run --project backend"
    "test:watch" = "vitest"
    "test:coverage" = "pnpm run clean:coverage-output && ..."
}

' Relationships
rootConfig --> backendConfig : "projects[0]"
rootConfig --> frontendConfig : "projects[1]"

backendConfig --> backendEnv : "environment"
frontendConfig --> frontendEnv : "environment"

backendConfig --> backendTestSuite : "executes"
frontendConfig --> frontendTestSuite : "executes"

frontendConfig --> testSetup : "setupFiles"

backendTestSuite --> backendCoverage : "generates"
frontendTestSuite --> frontendCoverage : "generates"

backendCoverage --> mergedCoverage : "merges into"
frontendCoverage --> mergedCoverage : "merges into"

rootConfig --> vitest : "uses"
frontendConfig --> vitestUI : "provides"
backendConfig --> coverageV8 : "coverage.provider"
frontendConfig --> coverageV8 : "coverage.provider"

mergedCoverage --> nyc : "processed by"

frontendEnv --> testingLibrary : "uses"
testSetup --> jestDom : "imports"

testScripts --> rootConfig : "executes"

note top of rootConfig
Multi-project workspace configuration
Orchestrates frontend & backend testing
end note

note right of testSetup
Configures JSDOM environment
Mocks browser APIs
Sets up cleanup hooks
end note

note bottom of mergedCoverage
Unified coverage across projects
Multiple output formats
Workspace-level reporting
end note

@enduml
```

### Class diagram VitestTestingFrameworkClassDiagram.puml

```plantuml
@startuml Vitest Testing Framework Class Diagram
!theme plain
skinparam defaultFontSize 11
skinparam classFontSize 10
skinparam noteFontSize 9

' Color scheme for different class types
skinparam class {
    BackgroundColor LightBlue
    BorderColor DarkBlue
}

skinparam class<<config>> {
    BackgroundColor LightYellow
    BorderColor Orange
}

skinparam class<<test>> {
    BackgroundColor LightGreen
    BorderColor DarkGreen
}

skinparam class<<coverage>> {
    BackgroundColor LightPink
    BorderColor Red
}

skinparam class<<environment>> {
    BackgroundColor LightCyan
    BorderColor DarkCyan
}

skinparam class<<utility>> {
    BackgroundColor LightGray
    BorderColor DarkGray
}

skinparam class<<external>> {
    BackgroundColor Wheat
    BorderColor Brown
}

title Vitest Testing Framework Class Structure

' Core configuration classes
abstract class VitestConfig <<config>> {
    +test: TestOptions
    +resolve: ResolveOptions
    +plugins: Plugin[]
    +root: string
    +configFile: string
    --
    +defineConfig(options: UserConfig): VitestConfig
    +mergeConfig(base: VitestConfig, override: VitestConfig): VitestConfig
    +loadConfigFromFile(path: string): Promise<VitestConfig>
}

class RootVitestConfig <<config>> {
    +test: MultiProjectTestOptions
    --
    +getProjects(): string[]
    +validateProjectPaths(): boolean
}

class BackendVitestConfig <<config>> {
    +test: NodeTestOptions
    +resolve: BackendResolveOptions
    --
    +setupNodeEnvironment(): NodeTestEnvironment
    +configureTypeScriptPaths(): void
    +setupCoverage(): CoverageOptions
}

class FrontendVitestConfig <<config>> {
    +test: JSDOMTestOptions
    +plugins: ReactPlugin[]
    +resolve: FrontendResolveOptions
    --
    +setupJSDOMEnvironment(): JSDOMTestEnvironment
    +configureReactPlugin(): ReactPlugin
    +setupTestFiles(): string[]
}

' Test environment classes
abstract class TestEnvironment <<environment>> {
    +name: string
    +global: any
    +setup(): Promise<void>
    +teardown(): Promise<void>
    --
    +createContext(): TestContext
    +cleanup(): void
}

class NodeTestEnvironment <<environment>> {
    +global: NodeJS.Global
    +process: NodeJS.Process
    +console: Console
    --
    +setupNodeGlobals(): void
    +mockNodeModules(): void
    +createNodeContext(): NodeTestContext
}

class JSDOMTestEnvironment <<environment>> {
    +window: Window
    +document: Document
    +navigator: Navigator
    +location: Location
    --
    +setupDOMGlobals(): void
    +mockBrowserAPIs(): void
    +createDOMContext(): DOMTestContext
    +loadTestSetup(): void
}

' Test execution classes
abstract class TestSuite <<test>> {
    +name: string
    +files: string[]
    +config: VitestConfig
    +environment: TestEnvironment
    +results: TestResult[]
    --
    +run(): Promise<TestResult[]>
    +collectTests(): Promise<TestFile[]>
    +executeTests(): Promise<void>
    +generateReport(): TestReport
}

class BackendTestSuite <<test>> {
    +serviceTests: ServiceTest[]
    +routeTests: RouteTest[]
    +middlewareTests: MiddlewareTest[]
    +utilityTests: UtilityTest[]
    --
    +runUnitTests(): Promise<TestResult[]>
    +runIntegrationTests(): Promise<TestResult[]>
    +setupMockDependencies(): void
}

class FrontendTestSuite <<test>> {
    +componentTests: ComponentTest[]
    +pageTests: PageTest[]
    +serviceTests: ServiceTest[]
    +utilityTests: UtilityTest[]
    --
    +runComponentTests(): Promise<TestResult[]>
    +runRenderTests(): Promise<TestResult[]>
    +setupReactTestingLibrary(): void
    +mockDOMAPIs(): void
}

' Individual test classes
abstract class TestCase <<test>> {
    +name: string
    +filePath: string
    +suite: TestSuite
    +timeout: number
    +status: TestStatus
    --
    +setup(): Promise<void>
    +execute(): Promise<TestResult>
    +teardown(): Promise<void>
    +skip(): void
    +only(): void
}

class ComponentTest <<test>> {
    +component: React.Component
    +props: any
    +wrapper: ReactWrapper
    --
    +render(): ReactWrapper
    +fireEvent(event: Event): void
    +findByTestId(id: string): HTMLElement
    +expectToBeInDocument(): void
}

class ServiceTest <<test>> {
    +service: any
    +dependencies: any[]
    +mocks: Mock[]
    --
    +mockDependencies(): void
    +setupService(): void
    +testServiceMethods(): Promise<void>
    +verifyMockCalls(): void
}

class RouteTest <<test>> {
    +route: string
    +handler: Function
    +request: MockRequest
    +response: MockResponse
    --
    +setupExpressApp(): void
    +sendRequest(): Promise<Response>
    +expectStatusCode(code: number): void
    +expectResponseBody(body: any): void
}

' Coverage classes
abstract class CoverageProvider <<coverage>> {
    +name: string
    +options: CoverageOptions
    +reports: CoverageReport[]
    --
    +initialize(): Promise<void>
    +collect(): Promise<CoverageData>
    +generateReport(): Promise<CoverageReport>
    +cleanup(): Promise<void>
}

class V8CoverageProvider <<coverage>> {
    +inspector: Inspector
    +session: InspectorSession
    --
    +startProfiling(): void
    +stopProfiling(): Promise<CoverageData>
    +takePreciseCoverage(): Promise<CoverageData>
    +convertV8ToIstanbul(): IstanbulCoverage
}

class CoverageReport <<coverage>> {
    +lines: CoverageMetrics
    +functions: CoverageMetrics
    +branches: CoverageMetrics
    +statements: CoverageMetrics
    +files: FileCoverage[]
    --
    +calculatePercentages(): void
    +generateHTML(): string
    +generateLCOV(): string
    +generateJSON(): string
    +merge(other: CoverageReport): CoverageReport
}

class CoverageMerger <<coverage>> {
    +inputFiles: string[]
    +outputFile: string
    +format: string[]
    --
    +loadCoverageFiles(): Promise<CoverageData[]>
    +mergeCoverageData(): Promise<CoverageData>
    +generateReports(): Promise<void>
    +cleanupTempFiles(): void
}

' Test setup and utilities
class TestSetup <<utility>> {
    +setupFiles: string[]
    +globalSetup: Function[]
    +globalTeardown: Function[]
    --
    +loadSetupFiles(): Promise<void>
    +setupGlobalMocks(): void
    +setupDOMMatchers(): void
    +configureCleanup(): void
}

class MockFactory <<utility>> {
    +mocks: Map<string, Mock>
    +spies: Map<string, Spy>
    --
    +createMock(name: string): Mock
    +createSpy(name: string): Spy
    +mockModule(path: string): MockedModule
    +restoreAllMocks(): void
    +clearAllMocks(): void
}

class TestReporter <<utility>> {
    +results: TestResult[]
    +format: string
    +outputPath: string
    --
    +generateSummary(): TestSummary
    +printResults(): void
    +writeToFile(): Promise<void>
    +formatDuration(ms: number): string
}

' External dependencies
class VitestFramework <<external>> {
    +version: string
    +runner: TestRunner
    +reporter: TestReporter
    --
    +run(config: VitestConfig): Promise<void>
    +watch(config: VitestConfig): Promise<void>
    +runUI(config: VitestConfig): Promise<void>
}

class ReactTestingLibrary <<external>> {
    +render: Function
    +screen: Screen
    +fireEvent: FireEvent
    +waitFor: Function
    --
    +cleanup(): void
    +configure(options: RTLOptions): void
}

class JestDOM <<external>> {
    +matchers: CustomMatchers
    --
    +extend(expect: ExpectStatic): void
    +toBeInTheDocument(): boolean
    +toHaveClass(className: string): boolean
    +toBeVisible(): boolean
}

class NYCCoverageMerger <<external>> {
    +configFile: string
    +reportDir: string
    +tempDir: string
    --
    +merge(files: string[]): Promise<void>
    +report(formats: string[]): Promise<void>
    +instrument(code: string): string
}

' Relationships
VitestConfig <|-- RootVitestConfig
VitestConfig <|-- BackendVitestConfig
VitestConfig <|-- FrontendVitestConfig

TestEnvironment <|-- NodeTestEnvironment
TestEnvironment <|-- JSDOMTestEnvironment

TestSuite <|-- BackendTestSuite
TestSuite <|-- FrontendTestSuite

TestCase <|-- ComponentTest
TestCase <|-- ServiceTest
TestCase <|-- RouteTest

CoverageProvider <|-- V8CoverageProvider

RootVitestConfig --> BackendVitestConfig : "manages"
RootVitestConfig --> FrontendVitestConfig : "manages"

BackendVitestConfig --> NodeTestEnvironment : "uses"
FrontendVitestConfig --> JSDOMTestEnvironment : "uses"

BackendTestSuite --> BackendVitestConfig : "configured by"
FrontendTestSuite --> FrontendVitestConfig : "configured by"

TestSuite --> TestCase : "contains"
TestSuite --> CoverageProvider : "uses"

BackendTestSuite --> ServiceTest : "runs"
BackendTestSuite --> RouteTest : "runs"
FrontendTestSuite --> ComponentTest : "runs"

CoverageProvider --> CoverageReport : "generates"
CoverageMerger --> CoverageReport : "merges"

FrontendVitestConfig --> TestSetup : "uses"
TestSuite --> MockFactory : "uses"
TestSuite --> TestReporter : "reports to"

VitestFramework --> VitestConfig : "loads"
VitestFramework --> TestSuite : "executes"

JSDOMTestEnvironment --> ReactTestingLibrary : "uses"
TestSetup --> JestDOM : "extends with"
CoverageMerger --> NYCCoverageMerger : "delegates to"

note top of RootVitestConfig
Multi-project workspace configuration
Orchestrates frontend & backend testing
end note

note right of TestSetup
Configures test environment
Loads setup files and mocks
Extends expect with custom matchers
end note

note bottom of CoverageMerger
Merges coverage from multiple projects
Generates unified HTML/LCOV reports
Uses nyc for Istanbul format compatibility
end note

note left of JSDOMTestEnvironment
Simulates browser environment
Provides DOM APIs for component testing
Integrates with React Testing Library
end note

@enduml
```