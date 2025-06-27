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

**Overview of Git Service:**
- A service component that encapsulates Git operations using `simple-git` library
- Handles repository cloning, commit history retrieval, and cleanup operations
- Isolates Git functionality from the rest of the application
- Provides memory-safe operations for processing large Git repositories
- Implements streaming capabilities for handling repositories with many commits
- Supports intelligent caching to improve performance

## Implementation

**What does this component exactly:**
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

```plantuml
@startuml GitService Package Diagram
!theme plain
skinparam packageStyle rectangle
skinparam linetype ortho
skinparam defaultFontSize 12
skinparam packageFontSize 14
skinparam componentFontSize 11

package "Backend Application" #LightBlue {
    package "API Routes" #LightYellow {
        component [CommitRoutes] #White
        component [RepositoryRoutes] #White
        component [HealthRoutes] #White
    }
    
    package "Services" #LightGreen {
        component [GitService] #White
        component [RepositoryCache] #White
        component [Cache] #White
        component [RepositoryCoordinator] #White
    }
    
    package "Utils" #LightCyan {
        component [GitUtils] #White
        component [MemoryPressureManager] #White
        component [LockManager] #White
        component [CleanupScheduler] #White
    }
    
    package "Config" #Wheat {
        component [Configuration] #White
    }
}

package "External Dependencies" #LightGray {
    component [SimpleGitLibrary] #White
    component [Redis] #White
    component [FileSystem] #White
}

package "Shared Types" #Lavender {
    component [CommitTypes] #White
    component [RepositoryTypes] #White
}

' Relationships
[CommitRoutes] --> [GitService] : uses
[RepositoryRoutes] --> [GitService] : uses
[GitService] --> [SimpleGitLibrary] : wraps
[GitService] --> [GitUtils] : uses
[GitService] --> [MemoryPressureManager] : monitors
[GitService] --> [CommitTypes] : returns
[GitService] --> [RepositoryTypes] : returns
[GitService] --> [Cache] : leverages
[RepositoryCache] --> [GitService] : encapsulates
[RepositoryCache] --> [Cache] : uses
[Cache] --> [Redis] : connects to
[GitService] --> [FileSystem] : manages repos
[GitService] --> [Configuration] : reads settings
[CleanupScheduler] --> [GitService] : cleanup
@enduml
```

### Activity diagram

```plantuml
@startuml GitService Activity Diagram
!theme plain
skinparam defaultFontSize 11
skinparam activityFontSize 10
skinparam backgroundColor white
skinparam activityBackgroundColor #E6F3FF
skinparam activityBorderColor #4A90E2
skinparam activityStartColor #5CB85C
skinparam activityEndColor #D9534F

start

#LightBlue:API receives repository request;
#LightYellow:Check cache for repository data;

if (Cache hit?) then (yes)
    #LightGreen:Retrieve from cache;
else (no)
    if (Repository already cloned?) then (yes)
        #LightCyan:Use existing repository;
    else (no)
        #Wheat:Create temporary directory;
        #LightYellow:Clone repository with depth limit;
        
        note right
          GIT_CLONE_DEPTH from config
          determines clone depth
        end note
    endif
    
    #LightGreen:Execute Git operations;
    
    if (Memory pressure detected?) then (yes)
        #LightPink:Switch to streaming mode;
    else (no)
        #LightGreen:Load all commits;
    endif
    
    #LightGreen:Transform Git data to app objects;
    #LightCyan:Store in cache;
    
    fork
        #Wheat:Schedule repository cleanup;
    fork again 
        #Wheat:Collect operation metrics;
    end fork
endif

#LightBlue:Return processed Git data;

stop
@enduml
```

### Object diagram

```plantuml
@startuml GitService Object Diagram
!theme plain
skinparam linetype ortho
skinparam objectBorderThickness 2
skinparam defaultFontSize 10
skinparam objectFontSize 9
skinparam backgroundColor white
skinparam objectBackgroundColor #F8F9FA

object "gitService : GitService" as gitService #LightBlue {
    simpleGit: SimpleGit
    cloneDepth: 100
    streamingThreshold: 5000
    maxConcurrency: 4
}

object "repositoryCache : RepositoryCache" as repoCache #LightCyan {
    ttl: 3600
    maxEntries: 50
    activeCacheHits: 143
    activeCacheMisses: 17
}

object "memoryManager : MemoryPressureManager" as memManager #LightYellow {
    thresholdMB: 512
    currentPressure: "LOW"
    isUnderPressure: false
}

object "gitRepoInstance : GitRepository" as gitRepo #Wheat {
    url: "https://github.com/org/repo.git"
    path: "/tmp/gitray-123456"
    isTemporary: true
    lastAccessed: "2025-06-27T10:15:30Z"
}

object "commit : Commit" as commit #LightGreen {
    hash: "a1b2c3d4e5f6..."
    message: "Fix memory leak in cache service"
    authorName: "Jane Developer"
    authorEmail: "jane@example.com"
    date: "2025-06-15T22:30:45Z"
    stats: { insertions: 45, deletions: 12 }
}

object "cacheService : Cache" as cache #Lavender {
    redisConnected: true
    localCacheEnabled: true
    distributedInvalidationEnabled: true
}

' Relationships
gitService ||--o gitRepo : manages
gitService ||--o memManager : monitors
gitService ||--o cache : uses
repoCache ||--o gitService : wraps
gitService ||..> commit : produces
cache ||--o repoCache : serves

note top of gitRepo #E8F5E8
  **Runtime Repository Instance**
  Temporary cloned repository
  being processed by GitService
end note

note bottom of commit #E8F5E8
  **Sample Commit Object**
  Transformed from Git data
  into application domain object
end note
@enduml
```

### Class diagram

```plantuml
@startuml GitService Class Diagram
!theme plain
skinparam linetype ortho
skinparam defaultFontSize 10
skinparam classFontSize 11
skinparam backgroundColor white
skinparam classBackgroundColor #F8F9FA
skinparam classBorderColor #6C757D

package "Service Layer" #LightBlue {
    class GitService {
        - simpleGit: SimpleGit
        - logger: Logger
        - metrics: MetricsService
        - memoryPressureManager: MemoryPressureManager
        - lockManager: LockManager
        - cacheService: Cache
        - repositoryCoordinator: RepositoryCoordinator
        --
        + cloneRepository(url: string): Promise<string>
        + getCommits(url: string, options?: CommitOptions): Promise<Commit[]>
        + getCommitStream(url: string, options?: CommitOptions): ReadableStream<Commit>
        + cleanup(olderThan?: Date): Promise<void>
        - transformCommitData(rawCommit: any): Commit
        - handleMemoryPressure(): void
    }
    
    class RepositoryCache {
        - cache: Cache
        - ttl: number
        - gitService: GitService
        --
        + getCachedCommits(url: string): Promise<Commit[] | null>
        + setCachedCommits(url: string, commits: Commit[]): Promise<void>
        + invalidateCache(url: string): Promise<void>
        + getRepositoryInfo(url: string): Promise<RepositoryInfo | null>
    }

    class Cache {
        - redisClient: RedisClient
        - localCache: Map<string, any>
        --
        + get<T>(key: string): Promise<T | null>
        + set<T>(key: string, value: T, ttl?: number): Promise<void>
        + invalidate(pattern: string): Promise<void>
        + publishInvalidation(key: string): Promise<void>
    }
}

package "Utils" #LightCyan {
    class GitUtils {
        + {static} shallowClone(url: string, dir: string, depth: number): Promise<void>
        + {static} parseGitUrl(url: string): GitUrlInfo
        + {static} cleanupRepo(dir: string): Promise<void>
    }
    
    class MemoryPressureManager {
        - threshold: number
        - checkInterval: number
        - isUnderPressure: boolean
        --
        + checkMemoryPressure(): boolean
        + onPressureChange(callback: (isUnderPressure: boolean) => void): void
        + startMonitoring(): void
        + stopMonitoring(): void
    }
    
    class LockManager {
        - locks: Map<string, Semaphore>
        --
        + acquireLock(resourceId: string): Promise<void>
        + releaseLock(resourceId: string): void
        + isLocked(resourceId: string): boolean
    }
}

package "Shared Types" #LightYellow {
    class Commit {
        + hash: string
        + message: string
        + authorName: string
        + authorEmail: string
        + date: Date
        + stats: CommitStats
        + files: CommitFile[]
    }
    
    class RepositoryInfo {
        + url: string
        + name: string
        + description: string
        + defaultBranch: string
        + lastUpdated: Date
        + size: number
    }
    
    interface CommitOptions {
        + branch?: string
        + since?: Date
        + until?: Date
        + author?: string
        + maxCount?: number
        + path?: string
    }
}

package "External" #Gainsboro {
    class SimpleGit {
    }
    
    class RedisClient {
    }
    
    class Logger {
    }
}

' Relationships
GitService --> SimpleGit : uses
GitService --> MemoryPressureManager : monitors
GitService --> LockManager : manages concurrency
GitService --> Logger : logs activity
GitService --> GitUtils : uses
GitService --> "Commit[]" : produces
GitService --> Cache : uses

RepositoryCache --> GitService : encapsulates
RepositoryCache --> Cache : uses
Cache --> RedisClient : connects to

@enduml
````