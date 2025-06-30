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

**Overview of `Git Service`:**
- A service component that encapsulates Git operations using `simple-git` library
- Handles repository cloning, commit history retrieval, and cleanup operations
- Isolates Git functionality from the rest of the application
- Provides memory-safe operations for processing large Git repositories
- Implements streaming capabilities for handling repositories with many commits
- Supports intelligent caching to improve performance

## Implementation

**What does this component exactly do:**
- Manages Git repositories in temporary directories
- Clones repositories with limited depth (configurable via `GIT_CLONE_DEPTH`)
- Retrieves and transforms commit history into application-specific objects
- Handles cleanup of temporary repositories
- Provides streaming capabilities for large repositories
- Implements memory protection mechanisms to prevent OOM issues
- Collects performance metrics and error data
- Supports commit filtering and aggregation

**What is the trigger of this component:**
- API calls requesting Git repository information
- Repository operations needing Git functionality
- Automated cleanup processes
- Memory pressure events that require streaming mode

**What happens with the GUI:**
- N/A - Backend service with no direct GUI interaction
- Frontend receives processed Git data (commits, repository info) via API endpoints

**What happens in the background/Backend:**
- Creates temporary directories for Git repositories
- Executes Git commands via `simple-git` library
- Transforms Git data into typed objects for application use
- Manages clean-up of resources after operations complete
- Implements streaming for large repositories to optimize memory usage
- Monitors memory pressure and adjusts operations accordingly
- Records detailed metrics about Git operations for monitoring
- Uses Redis for distributed cache operations when appropriate

## Structure

### Project path and file name

**Git Service:**
- File name: `gitService.ts`
- Project path: `src/services/gitService.ts`

**Unit-Test:**
- File name: `gitService.unit.test.ts`
- Project path: `__tests__/unit/services/gitService.unit.test.ts`

### Related files

1. File name and project path: `src/routes/commitRoutes.ts` - Routes that use Git service to retrieve commit data
2. File name and project path: `src/routes/repositoryRoutes.ts` - Routes that use Git service for repository operations
3. File name and project path: `src/services/repositoryCache.ts` - Caching layer that interacts with Git service
4. File name and project path: `src/services/cache.ts` - Redis cache implementation used by the Git service
5. File name and project path: `src/utils/gitUtils.ts` - Utility functions for Git operations including shallowClone
6. File name and project path: `src/utils/memoryPressureManager.ts` - Memory protection utilities for Git operations
7. File name and project path: `src/config.ts` - Configuration values for Git service including clone depth and concurrency
8. File name and project path: `packages/shared-types/src/index.ts` - Contains Commit and other Git-related type definitions

## UML-Diagrams

### Package diagram

![GitService Package Diagram](images/svg/GitService%20Package%20Diagram.svg)

### Activity diagram

![GitService Activity Diagram](images/svg/GitService%20Activity%20Diagram.svg)

### Object diagram

![GitService Object Diagram](images/svg/GitService%20Object%20Diagram.svg)

### Class diagram

![GitService Class Diagram](images/svg/GitService%20Class%20Diagram.svg)
