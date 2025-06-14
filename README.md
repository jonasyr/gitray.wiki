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
- Display the GitRay logo with colorful output
- Check for required dependencies (Java & Graphviz)
- Offer interactive installation if dependencies are missing
- Download PlantUML jar (first time only)
- Find all `.puml` files in `diagrams/`
- Generate PNG versions in `images/png/`
- Generate SVG versions in `images/svg/`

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
- **🚀 Professional UI**: Progress indicators and clear status messages

### 🎨 PlantUML Tips

- Use `!theme plain` for consistent styling
- Keep diagrams reasonably sized for web display
- Use descriptive filenames
- Comment complex diagrams in the source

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

**Rendering failed:**
- Check PlantUML syntax in your diagrams
- Ensure both Java and Graphviz are properly installed

### 📚 Resources

- [PlantUML Documentation](https://plantuml.com/)
- [PlantUML Language Reference](https://plantuml.com/guide)
- [Online PlantUML Editor](https://www.plantuml.com/plantuml/uml/)
