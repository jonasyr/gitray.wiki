MainPage Component
Table of Contents
Description
Implementation
Structure
Project path and file name
Related files
Technology
Description
Overview of the MainPage component:

Main application page that serves as the central hub for GitRay's repository visualization functionality
Orchestrates repository input and displays commit information with interactive visualizations
Provides a responsive layout with header, main content area, and footer
Features dynamic switching between commit list and activity heatmap views
Handles loading states, error management, and user interactions for repository data visualization
Implementation
What does this component exactly do? The MainPage component serves as the primary interface for users to analyze Git repositories. When a user enters a repository URL and triggers the visualization, the component:

Trigger: User input of a repository URL through the RepoInput component, followed by clicking the "Visualize" button.

What happens with the GUI:

Displays a loading animation (RiveLoader) while fetching data
Shows error messages in red-bordered containers if requests fail
Renders navigation buttons to switch between "Commit List" and "Activity Heatmap" views
Dynamically displays either the CommitList or ActivityHeatmap component based on user selection
Shows placeholder explanation buttons when no repository data is loaded
What happens in the background/Backend:

Calls the [getRepositoryFullData](vscode-file://vscode-app/c:/Users/Skull/AppData/Local/Programs/Microsoft%20VS%20Code/resources/app/out/vs/code/electron-sandbox/workbench/workbench.html) API endpoint with the repository URL and 'day' time period
Fetches comprehensive repository data including commits and heatmap information in a single optimized request
Updates component state with received commit data
Handles error cases and displays appropriate user feedback
Structure
Project path and file name
MainPage Component:

File name: [MainPage.tsx](vscode-file://vscode-app/c:/Users/Skull/AppData/Local/Programs/Microsoft%20VS%20Code/resources/app/out/vs/code/electron-sandbox/workbench/workbench.html)
Project path: [MainPage.tsx](vscode-file://vscode-app/c:/Users/Skull/AppData/Local/Programs/Microsoft%20VS%20Code/resources/app/out/vs/code/electron-sandbox/workbench/workbench.html)
Unit-Test:

File name: [MainPage.test.tsx](vscode-file://vscode-app/c:/Users/Skull/AppData/Local/Programs/Microsoft%20VS%20Code/resources/app/out/vs/code/electron-sandbox/workbench/workbench.html)
Project path: [MainPage.test.tsx](vscode-file://vscode-app/c:/Users/Skull/AppData/Local/Programs/Microsoft%20VS%20Code/resources/app/out/vs/code/electron-sandbox/workbench/workbench.html)
Related files
RepoInput Component: [RepoInput.tsx](vscode-file://vscode-app/c:/Users/Skull/AppData/Local/Programs/Microsoft%20VS%20Code/resources/app/out/vs/code/electron-sandbox/workbench/workbench.html) - Handles repository URL input form
CommitList Component: [CommitList.tsx](vscode-file://vscode-app/c:/Users/Skull/AppData/Local/Programs/Microsoft%20VS%20Code/resources/app/out/vs/code/electron-sandbox/workbench/workbench.html) - Displays commits in list format
ActivityHeatmap Component: [ActivityHeatmap.tsx](vscode-file://vscode-app/c:/Users/Skull/AppData/Local/Programs/Microsoft%20VS%20Code/resources/app/out/vs/code/electron-sandbox/workbench/workbench.html) - Visualizes commit activity as heatmap
RiveLoader Component: [RiveLoader.tsx](vscode-file://vscode-app/c:/Users/Skull/AppData/Local/Programs/Microsoft%20VS%20Code/resources/app/out/vs/code/electron-sandbox/workbench/workbench.html) - Animated loading indicator
RiveLogo Component: [RiveLogo.tsx](vscode-file://vscode-app/c:/Users/Skull/AppData/Local/Programs/Microsoft%20VS%20Code/resources/app/out/vs/code/electron-sandbox/workbench/workbench.html) - Animated logo component
API Service: [api.ts](vscode-file://vscode-app/c:/Users/Skull/AppData/Local/Programs/Microsoft%20VS%20Code/resources/app/out/vs/code/electron-sandbox/workbench/workbench.html) - Contains [getRepositoryFullData](vscode-file://vscode-app/c:/Users/Skull/AppData/Local/Programs/Microsoft%20VS%20Code/resources/app/out/vs/code/electron-sandbox/workbench/workbench.html) function
Shared Types: [index.ts](vscode-file://vscode-app/c:/Users/Skull/AppData/Local/Programs/Microsoft%20VS%20Code/resources/app/out/vs/code/electron-sandbox/workbench/workbench.html) - Defines [Commit](vscode-file://vscode-app/c:/Users/Skull/AppData/Local/Programs/Microsoft%20VS%20Code/resources/app/out/vs/code/electron-sandbox/workbench/workbench.html) interface and related types
Technology
List of Technologies:

React (Functional Component with Hooks)
TypeScript
Tailwind CSS (for styling and responsive design)
React State Management (useState hooks)
Axios (for API calls via api service)
Rive (for animated logo and loader components)
Vitest (for unit testing)
React Testing Library (for component testing)