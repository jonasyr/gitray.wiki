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

## PlantUML Integration for GitRay Wiki

This wiki uses a simple local script approach to render PlantUML diagrams with enhanced features and colorful output.

### 🚀 Quick Start

1. _Create your PlantUML diagrams_ in the `diagrams/` folder with `.puml` extension
2. _Run the render script:_ `./render-diagrams.sh`
3. _Follow interactive prompts_ to install missing dependencies (Java/Graphviz)
4. _Commit and push_ the generated images
5. _Reference images_ in your wiki pages

### 📁 Directory Structure

```
gitray.wiki/
├── diagrams/           # Your PlantUML source files (.puml)
├── images/            # Generated image files
│   ├── png/          # PNG format images
│   └── svg/          # SVG format images
├── render-diagrams.sh # Enhanced script with colorful output
└── README.md         # This file
```

### 🛠️ Prerequisites

The script will automatically check for and offer to install missing dependencies:

- _Java Runtime Environment_ (for PlantUML)
- _Graphviz_ (for advanced UML diagram rendering)

**Manual installation (if needed):**
```bash
# Java
sudo apt install default-jre

# Graphviz
sudo apt update && sudo apt install -y graphviz
```

### 📝 Usage

#### Step 1: Create PlantUML Files

Create your diagrams in the `diagrams/` folder following the naming convention:

**Example: `diagrams/UserLoginSequenceDiagram.puml`**
```plantuml
@startuml User Login Sequence Diagram
!theme plain
title User Login Process

Alice -> Bob: Authentication Request
Bob -> Database: Validate Credentials
Database -> Bob: Credentials Valid
Bob -> Alice: Authentication Success
@enduml
```

**This will generate:**
- `images/png/User Login Sequence Diagram.png`
- `images/svg/User Login Sequence Diagram.svg`

#### Step 2: Render Diagrams

Run the render script:
```bash
./render-diagrams.sh
```

**Smart Rendering Options:**
```bash
./render-diagrams.sh         # Only render changed/missing files (recommended)
./render-diagrams.sh --force # Force render all files regardless of status
./render-diagrams.sh -f      # Short form of --force
```

**What the script does:**
- Display the GitRay logo with colorful output
- Check for required dependencies (Java & Graphviz)
- Offer interactive installation if dependencies are missing
- Download PlantUML jar (first time only)
- **🧠 Smart Detection**: Find all `.puml` and `.plantuml` files in `diagrams/`
- **⚡ Intelligent Rendering**: Only process files that need updates:
  - Files with missing PNG/SVG outputs
  - Files newer than their generated images
  - Files with uncommitted git changes
- Generate PNG versions in `images/png/`
- Generate SVG versions in `images/svg/`
- **📊 Progress Reports**: Show rendering summary and skip notifications

#### Step 3: Commit Images

```bash
git add images/
git commit -m "Update PlantUML diagrams"
git push
```

#### Step 4: Use in Wiki Pages

Reference the generated images in your markdown using the new organized structure:

**Examples:**
```markdown
# For PNG images (better for screenshots/exports)
![Filename](images/png/Filename.png)

# For SVG images (better for web, scalable)
![Filename](images/svg/Filename.svg)
```

### ✨ Enhanced Features

- **🎨 Colorful Output**: GitRay logo and color-coded messages
- **🔧 Interactive Setup**: Automatic dependency checking and installation
- **📁 Organized Structure**: PNG and SVG files in separate directories
- **⚡ Smart Detection**: Finds all `.puml` and `.plantuml` files
- **🧠 Intelligent Rendering**: Only renders files when needed:
  - Missing output files (PNG/SVG don't exist)
  - Source files newer than outputs (timestamp comparison)
  - Files with git changes (modified, added, untracked)
- **🚀 Force Mode**: `--force` flag to render all files regardless of status
- **📊 Progress Indicators**: Clear status messages and rendering summaries
- **🎯 Smart Filename Detection**: Handles PlantUML `@startuml` titles correctly
- **⏭️ Skip Notifications**: Shows which files are up-to-date and skipped
- **🔄 Git Integration**: Checks repository status for change detection

### 🎨 PlantUML Tips

- Use `!theme plain` for consistent styling
- Keep diagrams reasonably sized for web display
- Use descriptive filenames
- Comment complex diagrams in the source
- **PlantUML Naming**: The script automatically detects output filenames from `@startuml Title` directives

### 📝 File Naming Best Practices

**Follow the established naming convention for consistency:**

#### 🗂️ **Source File Naming Pattern:**
```
[ComponentName][DiagramType]Diagram.puml
```

**Examples from this project:**
- `MainPageActivityDiagram.puml`
- `MainPageClassDiagram.puml`
- `MainPageObjectDiagram.puml`
- `MainPagePackageDiagram.puml`

#### 🏷️ **@startuml Title Pattern:**
```plantuml
@startuml [Component Name] [Diagram Type] Diagram
```

**Examples from this project:**
```plantuml
@startuml MainPage Activity Diagram
@startuml MainPage Class Diagram
@startuml MainPage Object Diagram
@startuml MainPage Package Diagram
```

#### 🎯 **Complete Example:**
```plantuml
# File: UserAuthenticationClassDiagram.puml
@startuml User Authentication Class Diagram
!theme plain
skinparam defaultFontSize 11

class User {
  +username: String
  +password: String
  +login(): boolean
}

class AuthService {
  +authenticate(User): boolean
}

User --> AuthService
@enduml
```

**This creates:**
- 📁 **Source:** `diagrams/UserAuthenticationClassDiagram.puml`
- 🖼️ **Output:** `images/png/User Authentication Class Diagram.png`
- 🖼️ **Output:** `images/svg/User Authentication Class Diagram.svg`

#### ✅ **Naming Rules:**
1. **Source filename**: PascalCase, no spaces, descriptive
2. **@startuml title**: Human-readable with spaces
3. **Component name**: What the diagram describes (MainPage, UserAuth, etc.)
4. **Diagram type**: Activity, Class, Object, Package, Sequence, etc.
5. **Always end source files with**: `Diagram.puml`

#### ❌ **Avoid:**
- Spaces in source filenames
- Special characters in filenames (`/`, `\`, `:`, `*`, `?`, `"`, `<`, `>`, `|`)
- Inconsistent casing patterns
- Generic names like `diagram1.puml`

### 🧠 Smart Rendering Behavior

The script is designed for **efficiency** and only renders diagrams when necessary:

**Files will be rendered when:**
- ✅ PNG or SVG output files are missing
- ✅ Source `.puml` file is newer than existing outputs
- ✅ Source file has uncommitted changes in git
- ✅ Using `--force` flag

**Files will be skipped when:**
- ⏭️ Both PNG and SVG files exist and are up-to-date
- ⏭️ No git changes detected
- ⏭️ Source file is older than output files

**Example output:**
```
📋 Rendering Summary:
   Total files found: 4
   Files to render: 1
   Files to skip: 3
```

### 🔧 Troubleshooting

**Dependencies missing:**
- The script will automatically detect missing Java or Graphviz
- Choose `[j]` to install Java, `[g]` to install Graphviz, or `[a]` for both
- Press `Ctrl+C` to exit if you prefer manual installation

**Java not found:**
- Install Java with `sudo apt install default-jre`
- Or use the script's interactive installation

**Graphviz not found:**
- Install Graphviz with `sudo apt update && sudo apt install -y graphviz`
- Or use the script's interactive installation

**No diagrams found:**
- Make sure your `.puml` or `.plantuml` files are in the `diagrams/` folder

**All diagrams are skipped:**
- This is normal! It means all your diagrams are up-to-date
- Use `./render-diagrams.sh --force` to render all files anyway
- Check the summary to see which files were skipped and why

**Rendering failed:**
- Check PlantUML syntax in your diagrams
- Ensure both Java and Graphviz are properly installed

**Wrong output filenames:**
- The script uses the title from `@startuml Title` in your PlantUML files
- Make sure your `@startuml` directive has the correct title
- Follow the naming convention: `@startuml Component Name Diagram Type Diagram`
- Example: `@startuml My Diagram Name` → `My Diagram Name.png`
- See the **File Naming Best Practices** section for detailed guidelines

### 📚 Resources

- [PlantUML Documentation](https://plantuml.com/)
- [PlantUML Language Reference](https://plantuml.com/guide)
- [Online PlantUML Editor](https://www.plantuml.com/plantuml/uml/)
