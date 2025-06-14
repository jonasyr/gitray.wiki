## PlantUML Integration for GitRay Wiki

This wiki uses a simple local script approach to render PlantUML diagrams.

### 🚀 Quick Start

1. _Create your PlantUML diagrams_ in the `diagrams/` folder with `.puml` extension
2. _Run the render script:_ `./render-diagrams.sh`
3. _Commit and push_ the generated images
4. _Reference images_ in your wiki pages

### 📁 Directory Structure

```
gitray.wiki/
├── diagrams/           # Your PlantUML source files (.puml)
├── images/            # Generated PNG/SVG images
├── render-diagrams.sh # Script to render all diagrams
└── README-PlantUML.md # This file
```

### 🛠️ Prerequisites

- _Java Runtime Environment_ (for PlantUML)
  ```bash
  sudo apt install default-jre
  ```

### 📝 Usage

#### Step 1: Create PlantUML Files

Create your diagrams in the `diagrams/` folder:

```plantuml
@startuml
title My Diagram
Alice -> Bob: Hello
Bob -> Alice: Hi!
@enduml
```

#### Step 2: Render Diagrams

Run the render script:
```bash
./render-diagrams.sh
```

This will:
- Download PlantUML jar (first time only)
- Find all `.puml` files in `diagrams/`
- Generate PNG and SVG versions in `images/`

#### Step 3: Commit Images

```bash
git add images/
git commit -m "Update PlantUML diagrams"
git push
```

#### Step 4: Use in Wiki Pages

Reference the generated images in your markdown:

**Examples:**
```markdown
![Architecture Diagram](images/architecture.png)
![Workflow Diagram](images/workflow.svg)
```

### 🎨 PlantUML Tips

- Use `!theme plain` for consistent styling
- Keep diagrams reasonably sized for web display
- Use descriptive filenames
- Comment complex diagrams in the source

### 🔧 Troubleshooting

**Java not found:**
- Install Java with `sudo apt install default-jre`

**No diagrams found:**
- Make sure your `.puml` files are in the `diagrams/` folder

**Rendering failed:**
- Check PlantUML syntax in your diagrams

### 📚 Resources

- [PlantUML Documentation](https://plantuml.com/)
- [PlantUML Language Reference](https://plantuml.com/guide)
- [Online PlantUML Editor](https://www.plantuml.com/plantuml/uml/)
