#!/bin/bash

# PlantUML Diagram Renderer for GitRay Wiki
# Run this script whenever you want to update diagrams

echo "🚀 GitRay Wiki PlantUML Renderer"
echo "================================="

# Check if Java is installed
if ! command -v java &> /dev/null; then
    echo "❌ Java is not installed. Please install Java first:"
    echo "   sudo apt install default-jre"
    exit 1
fi

# Download PlantUML if not exists
if [ ! -f "plantuml.jar" ]; then
    echo "📥 Downloading PlantUML..."
    wget -O plantuml.jar https://github.com/plantuml/plantuml/releases/latest/download/plantuml.jar
    if [ $? -ne 0 ]; then
        echo "❌ Failed to download PlantUML"
        exit 1
    fi
fi

# Create images directory if it doesn't exist
mkdir -p images

# Find and render all PlantUML files
echo "🔍 Finding PlantUML files..."
puml_files=$(find diagrams/ -name "*.puml" -o -name "*.plantuml" 2>/dev/null)

if [ -z "$puml_files" ]; then
    echo "❌ No PlantUML files found in diagrams/ folder!"
    exit 1
fi

echo "📊 Rendering diagrams..."
for file in $puml_files; do
    echo "   Processing: $file"
    
    # Get filename without extension
    filename=$(basename "$file" | sed 's/\.[^.]*$//')
    
    # Render to PNG and SVG
    java -jar plantuml.jar -tpng "$file" -o "$(pwd)/images/"
    java -jar plantuml.jar -tsvg "$file" -o "$(pwd)/images/"
    
    if [ $? -eq 0 ]; then
        echo "   ✅ Generated: images/$filename.png"
        echo "   ✅ Generated: images/$filename.svg"
    else
        echo "   ❌ Failed to render: $file"
    fi
done

echo ""
echo "🎉 Diagram rendering complete!"
echo ""
echo "📝 Next steps:"
echo "1. Review the generated images in the 'images/' folder"
echo "2. Commit and push to update your wiki:"
echo "   git add images/"
echo "   git commit -m 'Update PlantUML diagrams'"
echo "   git push"
echo ""
echo "3. Reference them in your wiki pages:"
echo "   ![Architecture](images/architecture.png)"
echo "   ![Workflow](images/workflow.png)"
