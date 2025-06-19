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

**Scripts:**
- **Development**: `dev`, `dev:frontend`, `dev:backend` - Start development servers
- **Building**: `build`, `build:shared-types`, `build:apps` - Compile and build applications
- **Testing**: `test`, `test:ui`, `test:coverage`, `test:watch` - Run test suites with various options
- **Linting**: `lint`, `lint:fix`, `lint:md` - Code quality validation and auto-fixing
- **Formatting**: `format` - Code formatting with Prettier
- **Maintenance**: `clean`, `clean:dist`, `clean:cache`, `rebuild` - Project cleanup and rebuilding
- **Environment**: `env:status`, `env:stop`, `env:clean` - Environment management via start.sh

## Implementation

**What does this component exactly:**
- Defines monorepo structure and workspace configuration via `pnpm-workspace.yaml`
- Configures code quality tools (ESLint, Prettier) with project-wide rules and standards
- Provides comprehensive npm scripts for development, building, testing, and maintenance tasks
- Sets up pre-commit hooks through Husky and lint-staged for automated code quality checks
- Manages shared TypeScript types through the `@gitray/shared-types` package

**What is the trigger of this component:**
- Automatically triggered during development workflows (commit hooks, build processes)
- Manually invoked through npm/pnpm scripts (`lint`, `format`, `build`, `test`, etc.)
- Activated during CI/CD pipelines for code quality validation
- Used by IDE/editors for real-time linting and formatting

**What happens with the GUI:**
- No direct GUI interaction - this is a configuration-only component
- Provides foundation for consistent code formatting and quality across frontend applications
- Enables proper IDE integration for linting and formatting feedback

**What happens in the background/Backend:**
- ESLint validates code quality and enforces coding standards across all TypeScript/JavaScript files
- Prettier automatically formats code according to defined style rules
- Pre-commit hooks run linting and formatting checks before allowing commits
- PNPM workspace manages dependencies and enables cross-package development
- Build processes compile shared types and distribute them across applications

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

### Package diagram RootConfigPackageDiagram.puml

```plantuml
@startuml Root Config Package Diagram
!theme plain
skinparam defaultFontSize 11
skinparam packageStyle rectangle
skinparam linetype ortho

' Root Configuration Package
package "GitRay Root Configuration" as RootConfig {
    
    ' Core Configuration Files
    package "Configuration Files" as ConfigFiles {
        [package.json] as PackageJson
        [eslint.config.mjs] as EslintConfig
        [prettier.config.js] as PrettierConfig
        [pnpm-workspace.yaml] as PnpmWorkspace
        [tsconfig.json] as TsConfig
        [vitest.config.ts] as VitestConfig
    }
    
    ' Build and Development Tools
    package "Development Tools" as DevTools {
        [ESLint] as ESLintTool
        [Prettier] as PrettierTool
        [TypeScript] as TypeScriptTool
        [Vitest] as VitestTool
        [Husky] as HuskyTool
        [Lint-Staged] as LintStagedTool
    }
    
    ' Scripts and Automation
    package "NPM Scripts" as Scripts {
        [Development Scripts] as DevScripts
        [Build Scripts] as BuildScripts
        [Test Scripts] as TestScripts
        [Lint Scripts] as LintScripts
        [Clean Scripts] as CleanScripts
        [Environment Scripts] as EnvScripts
    }
}

' Workspace Structure
package "PNPM Workspace" as Workspace {
    
    package "Applications" as Apps {
        [Frontend App] as Frontend
        [Backend App] as Backend
    }
    
    package "Shared Packages" as SharedPkgs {
        [@gitray/shared-types] as SharedTypes
    }
}

' External Dependencies
package "External Tools" as External {
    [Node.js Runtime] as NodeJS
    [PNPM Package Manager] as PNPM
    [Git Version Control] as Git
    [Java Runtime (PlantUML)] as Java
    [Graphviz] as Graphviz
}

' Configuration Relationships
PackageJson --> PnpmWorkspace : "defines workspace"
PackageJson --> Scripts : "contains scripts"
EslintConfig --> ESLintTool : "configures"
PrettierConfig --> PrettierTool : "configures"
TsConfig --> TypeScriptTool : "configures"
VitestConfig --> VitestTool : "configures"

' Tool Dependencies
ESLintTool --> HuskyTool : "pre-commit hooks"
PrettierTool --> LintStagedTool : "staged files"
ESLintTool --> LintStagedTool : "staged files"

' Script Categories
DevScripts --> Frontend : "dev:frontend"
DevScripts --> Backend : "dev:backend"
DevScripts --> SharedTypes : "build:shared-types"
BuildScripts --> Apps : "build:apps"
BuildScripts --> SharedTypes : "build:shared-types"
TestScripts --> Apps : "test suites"
LintScripts --> ConfigFiles : "lint rules"
CleanScripts --> Apps : "cleanup"
EnvScripts --> External : "environment mgmt"

' Workspace Dependencies
Workspace --> Apps : "contains"
Workspace --> SharedPkgs : "contains"
Frontend --> SharedTypes : "workspace:*"
Backend --> SharedTypes : "workspace:*"

' External Tool Dependencies
RootConfig --> NodeJS : "runtime"
RootConfig --> PNPM : "package manager"
RootConfig --> Git : "version control"
DevTools --> NodeJS : "execution"
Scripts --> PNPM : "workspace commands"

' CI/CD and Quality Gates
package "Quality Gates" as QualityGates {
    [Pre-commit Hooks] as PreCommit
    [Code Formatting] as Formatting
    [Linting Rules] as LintingRules
    [Test Coverage] as TestCoverage
}

HuskyTool --> PreCommit : "triggers"
PreCommit --> LintStagedTool : "runs"
LintStagedTool --> Formatting : "prettier"
LintStagedTool --> LintingRules : "eslint"
TestScripts --> TestCoverage : "generates"

' Documentation and Maintenance
package "Documentation & Maintenance" as Docs {
    [Project Documentation] as ProjectDocs
    [Code Quality Standards] as QualityStds
    [Development Workflows] as DevWorkflows
}

ConfigFiles --> QualityStds : "enforces"
QualityGates --> QualityStds : "validates"
Scripts --> DevWorkflows : "automates"

' Color coding for better visualization
RootConfig #LightBlue
Workspace #LightGreen
External #LightYellow
QualityGates #LightPink
Docs #LightGray

@enduml
```

### Activity diagram RootConfigActivityDiagram.puml

```plantuml
@startuml Root Config Activity Diagram
!theme plain
skinparam defaultFontSize 11
skinparam activityDiagramTitleFontSize 14

title Root Config Activity Diagram - GitRay Development Workflow

start

:Developer starts development;

if (First time setup?) then (yes)
  :Install dependencies;
  :Run **pnpm install**;
  :Setup Husky hooks;
  :Run **pnpm prepare**;
else (no)
endif

:Choose development mode;

if (Development target?) then (Full stack)
  :Run **pnpm dev**;
  :Build shared types;
  :Start frontend & backend;
elseif (Frontend only) then
  :Run **pnpm dev:frontend**;
  :Start Vite dev server;
elseif (Backend only) then
  :Run **pnpm dev:backend**;
  :Start Node.js server;
elseif (Quick start) then
  :Run **pnpm quick**;
  :Execute start.sh quick;
endif

:Developer writes code;

note right
  Code changes trigger:
  - TypeScript compilation
  - Hot module replacement
  - Real-time linting
end note

if (Code formatting needed?) then (yes)
  :Run **pnpm format**;
  :Prettier formats all files;
endif

if (Linting issues?) then (yes)
  :Run **pnpm lint**;
  if (Auto-fixable?) then (yes)
    :Run **pnpm lint:fix**;
    :ESLint fixes issues;
  else (no)
    :Manual fix required;
    :Developer fixes issues;
  endif
endif

:Developer commits changes;

note right
  Pre-commit hooks trigger:
  1. Husky validation
  2. Lint-staged execution
  3. ESLint on changed files
  4. Prettier on changed files
end note

if (Pre-commit checks pass?) then (no)
  :Fix linting/formatting issues;
  goto "Developer writes code"
else (yes)
endif

:Commit successful;

if (Run tests?) then (yes)
  if (Test scope?) then (All)
    :Run **pnpm test**;
    :Execute Vitest across workspace;
  elseif (Frontend) then
    :Run **pnpm test:frontend**;
  elseif (Backend) then
    :Run **pnpm test:backend**;
  elseif (Watch mode) then
    :Run **pnpm test:watch**;
    :Continuous testing;
  elseif (Coverage) then
    :Run **pnpm test:coverage**;
    :Generate coverage reports;
    :Merge frontend & backend coverage;
  endif
  
  if (Tests pass?) then (no)
    :Fix failing tests;
    goto "Developer writes code"
  else (yes)
  endif
endif

if (Ready for production?) then (yes)
  :Clean previous builds;
  :Run **pnpm clean**;
  :Remove dist folders;
  :Clear caches;
  
  :Build applications;
  :Run **pnpm build**;
  :Build shared types first;
  :Build frontend & backend;
  
  if (Build successful?) then (no)
    :Fix build errors;
    goto "Developer writes code"
  else (yes)
  endif
endif

if (Environment management?) then (Status check)
  :Run **pnpm env:status**;
  :Check running processes;
elseif (Stop services) then
  :Run **pnpm env:stop**;
  :Stop all services;
elseif (Clean environment) then
  :Run **pnpm env:clean**;
  :Clean environment state;
endif

if (Project maintenance?) then (yes)
  if (Maintenance type?) then (Clean all)
    :Run **pnpm clean:all**;
    :Remove all generated files;
  elseif (Rebuild) then
    :Run **pnpm rebuild**;
    :Clean + install + build;
  elseif (Clean modules) then
    :Run **pnpm clean:node_modules**;
    :Remove all node_modules;
  endif
endif

:Development cycle complete;

if (Continue development?) then (yes)
  goto "Developer writes code"
else (no)
endif

stop

' Parallel processes
fork
  :ESLint validation;
  :Check code quality;
fork again
  :Prettier formatting;
  :Format code style;
fork again
  :TypeScript compilation;
  :Type checking;
fork again
  :Vitest execution;
  :Run test suites;
end fork

note bottom
  **Key Features:**
  - Monorepo workspace management
  - Automated code quality gates
  - Shared type distribution
  - Parallel build processes
  - Environment lifecycle management
end note

@enduml
```

### Object diagram RootConfigObjectDiagram.puml

```plantuml
@startuml Root Config Object Diagram
!theme plain
skinparam defaultFontSize 11
skinparam objectBorderColor Black
skinparam objectBackgroundColor LightBlue

title Root Config Object Diagram - GitRay Configuration Instance

' Root Package Configuration Object
object "gitray:PackageJson" as RootPackage {
  name = "gitray"
  version = "1.0.0"
  type = "module"
  packageManager = "pnpm@10.8.1"
  main = "index.js"
  description = "Git visualization tool"
}

' PNPM Workspace Configuration
object "workspace:PnpmWorkspace" as Workspace {
  packages = ["apps/*", "packages/*"]
  strategy = "monorepo"
  hoisting = true
}

' ESLint Configuration Object
object "eslint:EslintConfig" as EslintConf {
  extends = ["@eslint/js", "prettier"]
  parser = "@typescript-eslint/parser"
  plugins = ["react", "jsx-a11y", "react-hooks"]
  rules = "typescript-eslint/recommended"
}

' Prettier Configuration Object
object "prettier:PrettierConfig" as PrettierConf {
  semi = true
  singleQuote = true
  tabWidth = 2
  trailingComma = "es5"
  printWidth = 80
}

' TypeScript Configuration Object
object "typescript:TsConfig" as TsConf {
  target = "ES2022"
  module = "ESNext"
  moduleResolution = "bundler"
  strict = true
  skipLibCheck = true
}

' Vitest Configuration Object
object "vitest:VitestConfig" as VitestConf {
  environment = "jsdom"
  coverage = "v8"
  globals = true
  setupFiles = ["src/test-setup.ts"]
}

' Script Collections
object "scripts:DevScripts" as DevScripts {
  dev = "pnpm run build:shared-types && pnpm -r run dev"
  "dev:frontend" = "pnpm --filter frontend run dev"
  "dev:backend" = "pnpm --filter backend run dev"
  start = "./start.sh dev"
  quick = "./start.sh quick"
}

object "scripts:BuildScripts" as BuildScripts {
  build = "pnpm run build:shared-types && pnpm run build:apps"
  "build:shared-types" = "pnpm --filter @gitray/shared-types build"
  "build:apps" = "pnpm --filter backend build && pnpm --filter frontend build"
}

object "scripts:TestScripts" as TestScripts {
  test = "vitest run"
  "test:ui" = "vitest --ui"
  "test:frontend" = "vitest run --project frontend"
  "test:backend" = "vitest run --project backend"
  "test:coverage" = "coverage pipeline"
}

object "scripts:LintScripts" as LintScripts {
  lint = "eslint . --ext .js,.ts,.jsx,.tsx,.cjs,.mjs"
  "lint:fix" = "eslint --fix"
  "lint:md" = "markdownlint-cli2"
  format = "prettier --write ."
}

object "scripts:CleanScripts" as CleanScripts {
  clean = "pnpm run clean:dist && pnpm run clean:cache"
  "clean:dist" = "rimraf packages/*/dist apps/*/dist"
  "clean:node_modules" = "find . -type d -name 'node_modules' -exec rm -rf {} +"
  rebuild = "pnpm run clean && pnpm install && pnpm build"
}

' Lint-Staged Configuration
object "husky:LintStaged" as LintStaged {
  "*.{ts,tsx,js,jsx}" = ["eslint --fix", "prettier --write"]
  "*.{md,markdown}" = ["markdownlint-cli2 --fix"]
  "*.{json,yml,yaml}" = ["prettier --write"]
}

' Workspace Applications
object "frontend:App" as Frontend {
  name = "frontend"
  private = true
  type = "module"
  framework = "React + Vite"
  dependencies = "@gitray/shared-types: workspace:*"
}

object "backend:App" as Backend {
  name = "backend"
  type = "module"
  runtime = "Node.js + Express"
  dependencies = "@gitray/shared-types: workspace:*"
}

' Shared Package
object "shared:SharedTypes" as SharedTypes {
  name = "@gitray/shared-types"
  version = "1.0.0"
  type = "module"
  main = "./dist/cjs/index.js"
  module = "./dist/esm/index.js"
  exports = "dual package (CJS/ESM)"
}

' Development Dependencies
object "devDeps:EslintStack" as EslintStack {
  "@eslint/js" = "^9.27.0"
  "eslint" = "^9.27.0"
  "eslint-config-prettier" = "^10.1.5"
  "typescript-eslint" = "^8.32.1"
}

object "devDeps:TestingStack" as TestingStack {
  "vitest" = "^3.2.3"
  "@vitest/ui" = "^3.2.3"
  "@vitest/coverage-v8" = "^3.2.3"
  "nyc" = "^17.1.0"
}

object "devDeps:QualityStack" as QualityStack {
  "prettier" = "^3.5.3"
  "husky" = "^8.0.0"
  "lint-staged" = "^15.5.2"
  "markdownlint-cli2" = "^0.17.2"
}

' Environment Management
object "env:StartScript" as StartScript {
  file = "./start.sh"
  commands = ["dev", "quick", "status", "stop", "clean"]
  purpose = "Environment lifecycle management"
}

' Relationships
RootPackage ||--|| Workspace : "defines"
RootPackage ||--|| DevScripts : "contains"
RootPackage ||--|| BuildScripts : "contains"
RootPackage ||--|| TestScripts : "contains"
RootPackage ||--|| LintScripts : "contains"
RootPackage ||--|| CleanScripts : "contains"
RootPackage ||--|| LintStaged : "configures"

EslintConf ||--|| EslintStack : "uses"
VitestConf ||--|| TestingStack : "uses"
PrettierConf ||--|| QualityStack : "uses"

Workspace ||--|| Frontend : "includes"
Workspace ||--|| Backend : "includes"
Workspace ||--|| SharedTypes : "includes"

Frontend ||--|| SharedTypes : "depends on"
Backend ||--|| SharedTypes : "depends on"

DevScripts ||--|| StartScript : "uses"
DevScripts ||--|| Frontend : "targets"
DevScripts ||--|| Backend : "targets"
BuildScripts ||--|| SharedTypes : "builds first"

LintScripts ||--|| EslintConf : "executes"
LintScripts ||--|| PrettierConf : "executes"
LintStaged ||--|| EslintConf : "triggers"
LintStaged ||--|| PrettierConf : "triggers"

' Color coding
RootPackage #LightBlue
Workspace #LightGreen
EslintConf #LightYellow
PrettierConf #LightYellow
TsConf #LightYellow
VitestConf #LightYellow
SharedTypes #LightCyan
Frontend #LightCyan
Backend #LightCyan

@enduml
```

### Class diagram RootConfigClassDiagram.puml

```plantuml
@startuml Root Config Class Diagram
!theme plain
skinparam defaultFontSize 11
skinparam classBorderColor Black
skinparam classBackgroundColor LightBlue

title Root Config Class Diagram - GitRay Configuration Architecture

' Abstract Configuration Base
abstract class ConfigurationFile {
  # filePath: string
  # content: object
  + load(): void
  + validate(): boolean
  + save(): void
  {abstract} + parse(): object
  {abstract} + serialize(): string
}

' Package Configuration
class PackageJson extends ConfigurationFile {
  - name: string
  - version: string
  - type: string
  - scripts: Map<string, string>
  - dependencies: Map<string, string>
  - devDependencies: Map<string, string>
  - packageManager: string
  - lintStaged: object
  --
  + addScript(name: string, command: string): void
  + removeScript(name: string): void
  + addDependency(name: string, version: string): void
  + getScript(name: string): string
  + hasScript(name: string): boolean
  + parse(): object
  + serialize(): string
}

' Workspace Configuration
class PnpmWorkspace extends ConfigurationFile {
  - packages: string[]
  - strategy: string
  --
  + addPackage(pattern: string): void
  + removePackage(pattern: string): void
  + getPackages(): string[]
  + isPackageIncluded(path: string): boolean
  + parse(): object
  + serialize(): string
}

' Linting Configuration
class EslintConfig extends ConfigurationFile {
  - extends: string[]
  - parser: string
  - plugins: string[]
  - rules: Map<string, any>
  - parserOptions: object
  --
  + addRule(rule: string, config: any): void
  + removeRule(rule: string): void
  + addPlugin(plugin: string): void
  + getRules(): Map<string, any>
  + parse(): object
  + serialize(): string
}

' Formatting Configuration
class PrettierConfig extends ConfigurationFile {
  - semi: boolean
  - singleQuote: boolean
  - tabWidth: number
  - trailingComma: string
  - printWidth: number
  --
  + updateOption(key: string, value: any): void
  + getOptions(): object
  + parse(): object
  + serialize(): string
}

' TypeScript Configuration
class TypeScriptConfig extends ConfigurationFile {
  - compilerOptions: object
  - include: string[]
  - exclude: string[]
  - references: object[]
  --
  + addInclude(pattern: string): void
  + addExclude(pattern: string): void
  + updateCompilerOption(key: string, value: any): void
  + getCompilerOptions(): object
  + parse(): object
  + serialize(): string
}

' Test Configuration
class VitestConfig extends ConfigurationFile {
  - test: object
  - coverage: object
  - environment: string
  - setupFiles: string[]
  --
  + addSetupFile(file: string): void
  + updateTestOption(key: string, value: any): void
  + getCoverageConfig(): object
  + parse(): object
  + serialize(): string
}

' Script Management
class ScriptManager {
  - scripts: Map<string, ScriptCommand>
  - packageJson: PackageJson
  --
  + addScript(name: string, command: string, group: string): void
  + removeScript(name: string): void
  + executeScript(name: string): Promise<void>
  + getScriptsByGroup(group: string): ScriptCommand[]
  + listAllScripts(): string[]
}

class ScriptCommand {
  - name: string
  - command: string
  - group: string
  - description: string
  - isBackground: boolean
  --
  + execute(): Promise<ProcessResult>
  + validate(): boolean
  + getFullCommand(): string
}

' Workspace Management
class WorkspaceManager {
  - workspace: PnpmWorkspace
  - packages: Map<string, WorkspacePackage>
  - rootPath: string
  --
  + discoverPackages(): void
  + addPackage(package: WorkspacePackage): void
  + removePackage(name: string): void
  + getPackage(name: string): WorkspacePackage
  + buildDependencyGraph(): DependencyGraph
  + executeInWorkspace(command: string): Promise<void>
}

class WorkspacePackage {
  - name: string
  - path: string
  - packageJson: PackageJson
  - dependencies: string[]
  - devDependencies: string[]
  --
  + load(): void
  + build(): Promise<void>
  + test(): Promise<void>
  + lint(): Promise<void>
  + clean(): Promise<void>
  + getDependencies(): string[]
}

' Quality Gates
class QualityGateManager {
  - eslintConfig: EslintConfig
  - prettierConfig: PrettierConfig
  - huskyConfig: HuskyConfig
  - lintStaged: LintStagedConfig
  --
  + runPreCommitHooks(): Promise<boolean>
  + lintCode(files: string[]): Promise<LintResult>
  + formatCode(files: string[]): Promise<void>
  + validateCommit(message: string): boolean
}

class LintResult {
  - files: string[]
  - errors: LintError[]
  - warnings: LintWarning[]
  - fixableErrors: number
  --
  + hasErrors(): boolean
  + hasWarnings(): boolean
  + getErrorCount(): number
  + getWarningCount(): number
  + canAutoFix(): boolean
}

class HuskyConfig extends ConfigurationFile {
  - hooks: Map<string, string>
  --
  + addHook(name: string, command: string): void
  + removeHook(name: string): void
  + executeHook(name: string): Promise<boolean>
  + parse(): object
  + serialize(): string
}

class LintStagedConfig extends ConfigurationFile {
  - patterns: Map<string, string[]>
  --
  + addPattern(pattern: string, commands: string[]): void
  + removePattern(pattern: string): void
  + getCommandsForFile(file: string): string[]
  + parse(): object
  + serialize(): string
}

' Build Management
class BuildManager {
  - workspace: WorkspaceManager
  - tsConfig: TypeScriptConfig
  - buildOrder: string[]
  --
  + buildAll(): Promise<void>
  + buildPackage(name: string): Promise<void>
  + buildSharedTypes(): Promise<void>
  + buildApplications(): Promise<void>
  + clean(): Promise<void>
  + watch(): void
}

' Environment Management
class EnvironmentManager {
  - processes: Map<string, Process>
  - startScript: string
  --
  + startDevelopment(): Promise<void>
  + startProduction(): Promise<void>
  + stopAll(): Promise<void>
  + getStatus(): ProcessStatus[]
  + cleanEnvironment(): Promise<void>
  + restart(): Promise<void>
}

' Main Root Configuration Controller
class RootConfigManager {
  - packageJson: PackageJson
  - workspace: WorkspaceManager
  - scriptManager: ScriptManager
  - qualityGate: QualityGateManager
  - buildManager: BuildManager
  - environmentManager: EnvironmentManager
  --
  + initialize(): Promise<void>
  + loadConfigurations(): void
  + setupWorkspace(): void
  + validateConfiguration(): boolean
  + executeCommand(command: string): Promise<void>
  + getProjectInfo(): ProjectInfo
}

' Utility Classes
class DependencyGraph {
  - nodes: Map<string, PackageNode>
  - edges: Edge[]
  --
  + addNode(package: WorkspacePackage): void
  + addEdge(from: string, to: string): void
  + getBuildOrder(): string[]
  + detectCircularDependencies(): string[]
  + getTopologicalSort(): string[]
}

class ProcessResult {
  - exitCode: number
  - stdout: string
  - stderr: string
  - duration: number
  --
  + isSuccess(): boolean
  + hasErrors(): boolean
  + getOutput(): string
}

' Relationships
RootConfigManager "1" *-- "1" PackageJson
RootConfigManager "1" *-- "1" WorkspaceManager
RootConfigManager "1" *-- "1" ScriptManager
RootConfigManager "1" *-- "1" QualityGateManager
RootConfigManager "1" *-- "1" BuildManager
RootConfigManager "1" *-- "1" EnvironmentManager

WorkspaceManager "1" *-- "1" PnpmWorkspace
WorkspaceManager "1" *-- "*" WorkspacePackage
WorkspaceManager "1" *-- "1" DependencyGraph

ScriptManager "1" *-- "*" ScriptCommand
ScriptManager "1" o-- "1" PackageJson

QualityGateManager "1" *-- "1" EslintConfig
QualityGateManager "1" *-- "1" PrettierConfig
QualityGateManager "1" *-- "1" HuskyConfig
QualityGateManager "1" *-- "1" LintStagedConfig

BuildManager "1" o-- "1" WorkspaceManager
BuildManager "1" o-- "1" TypeScriptConfig

WorkspacePackage "1" *-- "1" PackageJson
ScriptCommand "1" ..> "1" ProcessResult : creates

' Inheritance
ConfigurationFile <|-- PackageJson
ConfigurationFile <|-- PnpmWorkspace
ConfigurationFile <|-- EslintConfig
ConfigurationFile <|-- PrettierConfig
ConfigurationFile <|-- TypeScriptConfig
ConfigurationFile <|-- VitestConfig
ConfigurationFile <|-- HuskyConfig
ConfigurationFile <|-- LintStagedConfig

@enduml
```
