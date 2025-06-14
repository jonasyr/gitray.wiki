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

**Overview of `MainPage`:**
- Main application page that serves as the central hub for GitRay's repository visualization functionality.
- Orchestrates repository input and displays commit information with interactive visualizations.
- Provides a responsive layout with header, main content area, and footer.
- Features dynamic switching between commit list and activity heatmap views.
- Handles loading states, error management, and user interactions for repository data visualization.

## Implementation

**What does this component exactly do:**
- The MainPage component serves as the primary interface for users to analyze Git repositories.
- A user can enter a repository URL.

**Trigger:**
- User input of a repository URL through the RepoInput component, followed by clicking the "Visualize" button.

**What happens with the GUI:**
- Displays a loading animation (`RiveLoader`) while fetching data.
- Shows error messages in red-bordered containers if requests fail.
- Renders navigation buttons to switch between "Commit List" and "Activity Heatmap" views.
- Dynamically displays either the `CommitList` or `ActivityHeatmap` component based on user selection.
- Shows placeholder explanation buttons when no repository data is loaded.

**What happens in the background/Backend:**
- Calls the `getRepositoryFullData` API endpoint with the repository URL and 'day' time period.
- Fetches comprehensive repository data including commits and heatmap information in a single optimized request.
- Updates component state with received commit data.
- Handles error cases and displays appropriate user feedback.

## Structure

### Project path and file name

**`MainPage` Component:**
- File name: `MainPage.tsx`
- Project path: `gitray/apps/frontend/src/pages/MainPage.tsx`

**Unit-Test:**
- File name: `MainPage.test.tsx`
- Project path: `gitray/apps/frontend/__tests__/pages/MainPage.test.tsx`

### Related files

1. RepoInput Component: `gitray/apps/frontend/src/components/RepoInput.tsx`
    - Handles repository URL input form
2. CommitList Component: `gitray/apps/frontend/src/components/CommitList.tsx`
    - Displays commits in list format
3. ActivityHeatmap Component: `gitray/apps/frontend/src/components/ActivityHeatmap.tsx`
    - Visualizes commit activity as heatmap
4. RiveLoader Component: `gitray/apps/frontend/src/components/RiveLoader.tsx`
    - Animated loading indicator
5. RiveLogo Component: `gitray/apps/frontend/src/components/RiveLogo.tsx`
    - Animated logo component
6. API Service: `gitray/apps/frontend/src/services/api.ts`
    - Contains `getRepositoryFullData` function
7. Shared Types: `gitray/packages/shared-types/src/index.ts`
    - Defines `Commit` interface and related types

### Technology

**List of Technologies:**
- React (Functional Component with Hooks)
- TypeScript
- Tailwind CSS (for styling and responsive design)
- React State Management (useState hooks)
- Axios (for API calls via api service)
- Rive (for animated logo and loader components)
- Vitest (for unit testing)
- React Testing Library (for component testing)

## UML-Diagrams

### Package diagram

```plantuml
@startuml MainPage Package Diagram
!theme plain

package "Frontend Application" {
  package "Pages" {
    [MainPage]
  }
  
  package "Components" {
    [RepoInput]
    [CommitList]
    [ActivityHeatmap]
    [RiveLoader]
    [RiveLogo]
  }
  
  package "Services" {
    [API Service]
  }
  
  package "Types" {
    [Local Types]
  }
}

package "Shared Packages" {
  package "@gitray/shared-types" {
    [Commit Interface]
    [TimePeriod Type]
    [CommitFilterOptions]
    [CommitHeatmapData]
  }
}

package "External Libraries" {
  [React]
  [React Hooks]
  [Axios]
  [Rive]
}

package "Backend API" {
  [Repository Endpoint]
  [Heatmap Endpoint]
}

' Dependencies
[MainPage] --> [RepoInput] : uses
[MainPage] --> [CommitList] : uses
[MainPage] --> [ActivityHeatmap] : uses
[MainPage] --> [RiveLoader] : uses
[MainPage] --> [RiveLogo] : uses
[MainPage] --> [API Service] : calls getRepositoryFullData
[MainPage] --> [React] : extends React.FC
[MainPage] --> [React Hooks] : useState

[API Service] --> [Axios] : HTTP requests
[API Service] --> [Repository Endpoint] : POST /api/repositories
[API Service] --> [Heatmap Endpoint] : GET /api/heatmap

[MainPage] --> [Commit Interface] : uses for state typing
[CommitList] --> [Commit Interface] : receives as props
[ActivityHeatmap] --> [Commit Interface] : receives as props
[API Service] --> [Commit Interface] : returns in response
[API Service] --> [TimePeriod Type] : uses for parameters
[API Service] --> [CommitHeatmapData] : returns in response

[RiveLoader] --> [Rive] : animation engine
[RiveLogo] --> [Rive] : animation engine

note right of [MainPage]
  Main orchestrator component
  - Manages repository state
  - Handles user interactions
  - Controls view switching
  - Error handling
end note

note right of [API Service]
  Optimized endpoint that fetches
  both commits and heatmap data
  in a single request
end note

@enduml
```

### Activity diagram

```plantuml
@startuml MainPage Activity Diagram
!theme plain

start

:User lands on MainPage;

:Display header with logo and login/signup buttons;
:Show RepoInput component;
:Show placeholder explanation buttons;

:User enters repository URL;

if (User clicks "Visualize" button?) then (yes)
  :Set loading state to true;
  :Clear previous errors;
  :Display RiveLoader with "Loading repository data..." message;
  
  :Call getRepositoryFullData API;
  note right: POST to /api/repositories with repoUrl and 'day' period
  
  if (API call successful?) then (yes)
    :Set commits data from response;
    :Set showHeatmap to true (default view);
    :Set loading state to false;
    
    :Hide loader;
    :Show visualization selector buttons;
    note right: "Commit List" and "Activity Heatmap" buttons
    
    if (User selects view?) then (Commit List)
      :Set showHeatmap to false;
      :Display CommitList component;
      :Pass commits array as props;
    else (Activity Heatmap)
      :Set showHeatmap to true;
      :Display ActivityHeatmap component;
      :Pass repoUrl and commits as props;
    endif
    
    :User can switch between views;
    note right: Toggle buttons remain active
    
  else (API call failed)
    :Set error message;
    :Clear commits data;
    :Set showHeatmap to false;
    :Set loading state to false;
    
    :Display error message in red container;
    :Show placeholder explanation buttons;
  endif
  
else (no)
  :Continue showing initial state;
endif

:Display footer with links;

if (User enters new repository URL?) then (yes)
  :Reset all states;
  note right: Ready for new visualization
  goto start
else (no)
  :Maintain current state;
endif

stop

@enduml
```

### Object diagram

```plantuml
@startuml MainPage Object Diagram
!theme plain

object "mainPageInstance : MainPage" as mainPage {
  commits: Commit[]
  isLoading: boolean
  error: string | null
  repoUrl: string
  showHeatmap: boolean
}

object "commitsState : Commit[]" as commits {
  length: 3
}

object "commit1 : Commit" as commit1 {
  sha: "abc123def456"
  message: "Fix authentication bug"
  date: "2025-06-14T10:30:00Z"
  authorName: "John Doe"
  authorEmail: "john.doe@example.com"
}

object "commit2 : Commit" as commit2 {
  sha: "def456ghi789"
  message: "Add new feature X"
  date: "2025-06-13T15:45:00Z"
  authorName: "Jane Smith"
  authorEmail: "jane.smith@example.com"
}

object "commit3 : Commit" as commit3 {
  sha: "ghi789jkl012"
  message: "Update documentation"
  date: "2025-06-12T09:15:00Z"
  authorName: "Bob Johnson"
  authorEmail: "bob.johnson@example.com"
}

object "repoInputInstance : RepoInput" as repoInput {
  onVisualize: handleVisualize
  placeholder: "Enter repository URL..."
}

object "commitListInstance : CommitList" as commitList {
  commits: Commit[]
  visible: !showHeatmap
}

object "activityHeatmapInstance : ActivityHeatmap" as activityHeatmap {
  repoUrl: string
  commits: Commit[]
  visible: showHeatmap
}

object "riveLoaderInstance : RiveLoader" as riveLoader {
  size: 120
  message: "Loading repository data..."
  visible: isLoading
}

object "riveLogoInstance : RiveLogo" as riveLogo {
  size: 50
  className: "hover:scale-110 transition-transform duration-300"
}

object "apiResponse : RepositoryFullData" as apiResponse {
  commits: Commit[]
  heatmapData: CommitHeatmapData
}

object "heatmapData : CommitHeatmapData" as heatmapData {
  timePeriod: "day"
  data: HeatmapEntry[]
  metadata: HeatmapMetadata
}

' Relationships
mainPage ||--|| commits : "state contains"
commits ||--|| commit1 : "contains"
commits ||--|| commit2 : "contains"
commits ||--|| commit3 : "contains"

mainPage ||--|| repoInput : "renders"
mainPage ||--|| commitList : "conditionally renders"
mainPage ||--|| activityHeatmap : "conditionally renders"
mainPage ||--|| riveLoader : "conditionally renders"
mainPage ||--|| riveLogo : "renders"

commitList ||--|| commits : "receives as props"
activityHeatmap ||--|| commits : "receives as props"

apiResponse ||--|| commits : "contains"
apiResponse ||--|| heatmapData : "contains"

note top of mainPage
  Runtime state during active visualization
  repoUrl: "https://github.com/user/repo.git"
  isLoading: false
  error: null
  showHeatmap: true
end note

note right of commits
  Populated after successful
  API call to getRepositoryFullData
end note

note bottom of commitList
  Rendered when showHeatmap = false
  Displays commits in chronological order
end note

note bottom of activityHeatmap
  Rendered when showHeatmap = true
  Visualizes commit activity over time
end note

note left of riveLoader
  Shown during API requests
  Provides visual feedback to user
end note

@enduml
```

### Class diagram

```plantuml
@startuml MainPage Class Diagram
!theme plain

' React base classes
abstract class React.FC<T> {
  +props: T
  +render(): JSX.Element
}

' Main component
class MainPage {
  -commits: Commit[]
  -isLoading: boolean
  -error: string | null
  -repoUrl: string
  -showHeatmap: boolean
  +handleVisualize(inputRepoUrl: string): Promise<void>
  +render(): JSX.Element
}

' Child components
class RepoInput {
  +onVisualize: (url: string) => void
  +render(): JSX.Element
}

class CommitList {
  +commits: Commit[]
  +render(): JSX.Element
}

class ActivityHeatmap {
  +repoUrl: string
  +commits: Commit[]
  +render(): JSX.Element
}

class RiveLoader {
  +size: number
  +message: string
  +className?: string
  +render(): JSX.Element
}

class RiveLogo {
  +size: number
  +className?: string
  +render(): JSX.Element
}

' Data interfaces
interface Commit {
  +sha: string
  +message: string
  +date: string
  +authorName: string
  +authorEmail: string
}

interface CommitHeatmapData {
  +timePeriod: TimePeriod
  +data: HeatmapEntry[]
  +metadata: HeatmapMetadata
}

interface RepositoryFullData {
  +commits: Commit[]
  +heatmapData: CommitHeatmapData
}

interface HeatmapMetadata {
  +maxCommitCount: number
  +totalCommits: number
}

interface HeatmapEntry {
  +date: string
  +commitCount: number
}

' Enums and types
enum TimePeriod {
  DAY = "day"
  WEEK = "week"
  MONTH = "month"
  YEAR = "year"
}

' Service classes
class ApiService {
  -apiClient: AxiosInstance
  +getRepositoryFullData(repoUrl: string, timePeriod: TimePeriod): Promise<RepositoryFullData>
  +getWorkspaceCommits(repoUrl: string): Promise<Commit[]>
  +getHeatmapData(repoUrl: string, timePeriod: TimePeriod): Promise<CommitHeatmapData>
}

' Hook interfaces
interface UseStateHook<T> {
  +state: T
  +setState: (value: T) => void
}

' External dependencies
class AxiosInstance {
  +post(url: string, data: any): Promise<any>
  +get(url: string, config?: any): Promise<any>
}

' Relationships
React.FC ||-- MainPage : extends
React.FC ||-- RepoInput : extends
React.FC ||-- CommitList : extends
React.FC ||-- ActivityHeatmap : extends
React.FC ||-- RiveLoader : extends
React.FC ||-- RiveLogo : extends

MainPage *-- RepoInput : renders
MainPage *-- CommitList : conditionally renders
MainPage *-- ActivityHeatmap : conditionally renders
MainPage *-- RiveLoader : conditionally renders
MainPage *-- RiveLogo : renders

MainPage --> ApiService : uses
MainPage --> Commit : manages array of
MainPage --> UseStateHook : uses for state management

CommitList --> Commit : displays array of
ActivityHeatmap --> Commit : visualizes array of

ApiService --> AxiosInstance : uses
ApiService --> RepositoryFullData : returns
ApiService --> Commit : returns array of
ApiService --> CommitHeatmapData : returns

RepositoryFullData *-- Commit : contains array of
RepositoryFullData *-- CommitHeatmapData : contains

CommitHeatmapData --> TimePeriod : uses
CommitHeatmapData *-- HeatmapEntry : contains array of
CommitHeatmapData *-- HeatmapMetadata : contains

RepoInput --> MainPage : calls handleVisualize

note top of MainPage
  Main orchestrator component
  Manages all state and coordinates
  between child components
end note

note right of ApiService
  Singleton service for API calls
  Handles HTTP communication
  with backend endpoints
end note

note bottom of Commit
  Shared type from @gitray/shared-types
  Used across frontend and backend
end note

@enduml
```