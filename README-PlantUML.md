# PlantUML Integration for GitRay Wiki

This repository is configured to automatically render PlantUML diagrams using GitHub Actions.

## How it Works

1. **Create PlantUML files**: Add `.puml` or `.plantuml` files anywhere in the repository
2. **Automatic rendering**: When you push changes, GitHub Actions will automatically:
   - Detect changed PlantUML files
   - Render them to PNG and SVG formats
   - Save rendered images to `images/diagrams/`
   - Commit the images back to the repository

## Directory Structure

```
.
├── diagrams/                 # Source PlantUML files (.puml)
├── images/diagrams/          # Auto-generated images (PNG/SVG)
├── .github/workflows/        # GitHub Actions configuration
└── README-PlantUML.md       # This documentation
```

## Usage

### 1. Creating Diagrams

Create your PlantUML files with `.puml` extension in the `diagrams/` folder (or any subfolder):

```plantuml
@startuml
Alice -> Bob: Hello
Bob -> Alice: Hi there!
@enduml
```

### 2. Referencing in Wiki Pages

After the GitHub Action runs, you can reference the generated images in your wiki pages:

```markdown
![Architecture Diagram](images/diagrams/architecture.png)
```

Or for SVG (scalable):

```markdown
![Architecture Diagram](images/diagrams/architecture.svg)
```

### 3. Manual Triggering

You can manually trigger the PlantUML rendering workflow:
1. Go to the "Actions" tab in your GitHub repository
2. Select "Render PlantUML Diagrams"
3. Click "Run workflow"

## Supported File Extensions

- `.puml`
- `.plantuml`

## Generated Formats

For each PlantUML file, the system generates:
- **PNG**: Bitmap format, good for web display
- **SVG**: Vector format, scalable and crisp at any size

## Example Files

This repository includes example diagrams:
- `diagrams/architecture.puml` - GitRay Wiki architecture overview
- `diagrams/workflow.puml` - PlantUML rendering workflow

## Troubleshooting

### GitHub Actions Not Running
- Check that the workflow file exists: `.github/workflows/plantuml-render.yml`
- Ensure you're pushing to the `main` or `master` branch
- Verify that PlantUML files have the correct extensions (`.puml` or `.plantuml`)

### Images Not Generated
- Check the Actions tab for workflow execution logs
- Ensure PlantUML syntax is valid
- Verify write permissions for the repository

### Manual Local Rendering (Optional)

If you want to test diagrams locally before pushing:

```bash
# Install PlantUML (requires Java)
wget https://github.com/plantuml/plantuml/releases/latest/download/plantuml.jar

# Render a diagram
java -jar plantuml.jar -tpng your-diagram.puml
java -jar plantuml.jar -tsvg your-diagram.puml
```

## Best Practices

1. **Organization**: Keep PlantUML files organized in the `diagrams/` folder
2. **Naming**: Use descriptive filenames that match your documentation topics
3. **Themes**: Consider using PlantUML themes for consistent styling
4. **Size**: Keep diagrams reasonably sized for web display
5. **Documentation**: Document complex diagrams with comments in the PlantUML source

## PlantUML Resources

- [PlantUML Official Site](https://plantuml.com/)
- [PlantUML Language Reference](https://plantuml.com/guide)
- [PlantUML Online Editor](https://www.plantuml.com/plantuml/uml/)
- [PlantUML Themes](https://the-lum.github.io/puml-themes-gallery/)
