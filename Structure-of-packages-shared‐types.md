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
- [Explanation](#explanation)

## Description

This is a structure of the `shared-types` package that centrally defines interfaces, types, and constants used in both frontend and backend parts of the application. The package provides a common type system for Git-related data structures such as commits, authors, and aggregated commit data for visualizations. It also includes utility constants for HTTP status codes and time measurements.

## Structure

```
packages/shared-types/
├── src/
│   └── index.ts           # Defines interfaces, types, and constants
├── package.json          # Contains build scripts 
├── tsconfig.json         # TypeScript configuration for CommonJS output
├── tsconfig.esm.json     # TypeScript configuration for ES modules output
└── dist/
    ├── cjs/              # CommonJS output (.js & .d.ts files)
    └── esm/              # ES Modules output (.js & .d.ts files)
```

Key interface definitions:
- `interface Author { name: string; email: string; }`
- `interface Commit { sha: string; message: string; date: string; authorName: string; authorEmail: string; }`
- `type TimePeriod = 'day' | 'week' | 'month' | 'year';`
- `interface CommitFilterOptions { author?: string; authors?: string[]; fileExtension?: string; fromDate?: string; toDate?: string; }`
- `interface CommitAggregation { periodStart: string; commitCount: number; authors?: string[]; filesChanged?: number; linesAdded?: number; linesDeleted?: number; }`
- `interface CommitHeatmapData { timePeriod: TimePeriod; data: CommitAggregation[]; metadata?: {...}; }`

Constants:
- `HTTP_STATUS` - HTTP status code constants
- `TIME` - Time constants in milliseconds

Build command:
```bash
pnpm –r run build
```

Actual build script in package.json:
```json
"build": "rimraf dist && tsc -p tsconfig.json && tsc -p tsconfig.esm.json"
```

## Explanation

We chose this structure to maintain type consistency across the entire application. By centralizing shared interfaces in a single package, we ensure that both frontend and backend use the same data structures, which reduces bugs caused by mismatched types and improves development experience. 

The package uses a dual-module configuration that supports both CommonJS and ES Modules formats:
- CommonJS output goes to `dist/cjs/` directory
- ES Modules output goes to `dist/esm/` directory

This approach allows our package to be imported in both Node.js environments that use require() and in modern JavaScript applications that use ES imports. The package.json is configured with proper "exports" field to direct imports to the correct version based on the consumer's environment.

TypeScript declaration files (.d.ts) are generated for both formats to provide proper type hints when imported by other packages.