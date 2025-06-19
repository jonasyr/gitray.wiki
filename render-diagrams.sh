#!/bin/bash

# Color definitions for beautiful output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
PURPLE='\033[0;35m'
CYAN='\033[0;36m'
WHITE='\033[1;37m'
BOLD='\033[1m'
DIM='\033[2m'
NC='\033[0m' # No Color

#
#   ██████╗ ██╗████████╗██████╗  █████╗ ██╗   ██╗
#  ██╔════╝ ██║╚══██╔══╝██╔══██╗██╔══██╗╚██╗ ██╔╝
#  ██║  ███╗██║   ██║   ██████╔╝███████║ ╚████╔╝ 
#  ██║   ██║██║   ██║   ██╔══██╗██╔══██║  ╚██╔╝  
#  ╚██████╔╝██║   ██║   ██║  ██║██║  ██║   ██║   
#   ╚═════╝ ╚═╝   ╚═╝   ╚═╝  ╚═╝╚═╝  ╚═╝   ╚═╝   
#
# "Git Visualization Development Environment"
# "Professional monorepo orchestration"
#
# PlantUML Diagram Renderer for GitRay Wiki
# Run this script whenever you want to update diagrams

echo ""
echo -e "${CYAN}${BOLD}   ██████╗ ██╗████████╗██████╗  █████╗ ██╗   ██╗${NC}"
echo -e "${CYAN}${BOLD}  ██╔════╝ ██║╚══██╔══╝██╔══██╗██╔══██╗╚██╗ ██╔╝${NC}"
echo -e "${BLUE}${BOLD}  ██║  ███╗██║   ██║   ██████╔╝███████║ ╚████╔╝ ${NC}"
echo -e "${BLUE}${BOLD}  ██║   ██║██║   ██║   ██╔══██╗██╔══██║  ╚██╔╝  ${NC}"
echo -e "${PURPLE}${BOLD}  ╚██████╔╝██║   ██║   ██║  ██║██║  ██║   ██║   ${NC}"
echo -e "${PURPLE}${BOLD}   ╚═════╝ ╚═╝   ╚═╝   ╚═╝  ╚═╝╚═╝  ╚═╝   ╚═╝   ${NC}"
echo ""
echo -e "${WHITE}${BOLD}     Git Visualization Development Environment${NC}"
echo -e "${DIM}     Professional monorepo orchestration${NC}"
echo ""
echo -e "${GREEN}🚀 ${BOLD}GitRay Wiki PlantUML Renderer${NC}"
echo -e "${GREEN}=================================${NC}"

# Function to install Java
install_java() {
    echo -e "${BLUE}📦 Installing Java...${NC}"
    sudo apt update && sudo apt install -y default-jre
    if [ $? -eq 0 ]; then
        echo -e "${GREEN}✅ Java installed successfully!${NC}"
    else
        echo -e "${RED}❌ Failed to install Java. Please try manually.${NC}"
        exit 1
    fi
}

# Function to install Graphviz
install_graphviz() {
    echo -e "${BLUE}📦 Installing Graphviz...${NC}"
    sudo apt update && sudo apt install -y graphviz
    if [ $? -eq 0 ]; then
        echo -e "${GREEN}✅ Graphviz installed successfully!${NC}"
    else
        echo -e "${RED}❌ Failed to install Graphviz. Please try manually.${NC}"
        exit 1
    fi
}

# Check dependencies
missing_deps=()

# Check if Java is installed
if ! command -v java &> /dev/null; then
    missing_deps+=("java")
fi

# Check if Graphviz is installed
if ! command -v dot &> /dev/null; then
    missing_deps+=("graphviz")
fi

# If dependencies are missing, offer installation
if [ ${#missing_deps[@]} -gt 0 ]; then
    echo ""
    echo -e "${YELLOW}⚠️  Missing dependencies detected:${NC}"
    for dep in "${missing_deps[@]}"; do
        if [ "$dep" = "java" ]; then
            echo -e "   ${RED}❌ Java ${DIM}(required for PlantUML)${NC}"
        elif [ "$dep" = "graphviz" ]; then
            echo -e "   ${RED}❌ Graphviz ${DIM}(required for UML diagram rendering)${NC}"
        fi
    done
    echo ""
    echo -e "${CYAN}📋 Installation options:${NC}"
    
    if [[ " ${missing_deps[@]} " =~ " java " ]]; then
        echo -e "   ${WHITE}[${BOLD}j${NC}${WHITE}] Install Java${NC}"
    fi
    if [[ " ${missing_deps[@]} " =~ " graphviz " ]]; then
        echo -e "   ${WHITE}[${BOLD}g${NC}${WHITE}] Install Graphviz${NC}"
    fi
    if [ ${#missing_deps[@]} -gt 1 ]; then
        echo -e "   ${WHITE}[${BOLD}a${NC}${WHITE}] Install all missing dependencies${NC}"
    fi
    echo -e "   ${DIM}[Ctrl+C] Exit script${NC}"
    echo ""
    
    while true; do
        echo -ne "${BOLD}Choose an option: ${NC}"
        read -n 1 -r choice
        echo ""
        
        case $choice in
            [jJ])
                if [[ " ${missing_deps[@]} " =~ " java " ]]; then
                    install_java
                    # Remove java from missing deps
                    missing_deps=("${missing_deps[@]/java}")
                else
                    echo -e "${RED}❌ Java is already installed or not in missing dependencies.${NC}"
                fi
                ;;
            [gG])
                if [[ " ${missing_deps[@]} " =~ " graphviz " ]]; then
                    install_graphviz
                    # Remove graphviz from missing deps
                    missing_deps=("${missing_deps[@]/graphviz}")
                else
                    echo -e "${RED}❌ Graphviz is already installed or not in missing dependencies.${NC}"
                fi
                ;;
            [aA])
                if [ ${#missing_deps[@]} -gt 1 ]; then
                    for dep in "${missing_deps[@]}"; do
                        if [ "$dep" = "java" ]; then
                            install_java
                        elif [ "$dep" = "graphviz" ]; then
                            install_graphviz
                        fi
                    done
                    missing_deps=()
                else
                    echo -e "${RED}❌ Not enough missing dependencies for 'install all' option.${NC}"
                fi
                ;;
            *)
                echo -e "${RED}❌ Invalid option. Please choose ${BOLD}j${NC}${RED}, ${BOLD}g${NC}${RED}, ${BOLD}a${NC}${RED}, or press Ctrl+C to exit.${NC}"
                continue
                ;;
        esac
        
        # Check if all dependencies are now satisfied
        if [ ${#missing_deps[@]} -eq 0 ]; then
            echo -e "${GREEN}✅ All dependencies are now installed!${NC}"
            echo ""
            break
        else
            echo ""
            echo -e "${YELLOW}📋 Remaining missing dependencies:${NC}"
            for dep in "${missing_deps[@]}"; do
                if [ "$dep" = "java" ]; then
                    echo -e "   ${RED}❌ Java${NC}"
                elif [ "$dep" = "graphviz" ]; then
                    echo -e "   ${RED}❌ Graphviz${NC}"
                fi
            done
            echo ""
            echo -e "${CYAN}Continue installing? ${WHITE}[j/g/a/Ctrl+C]${NC}"
        fi
    done
fi

# Download PlantUML if not exists
if [ ! -f "plantuml.jar" ]; then
    echo -e "${BLUE}📥 Downloading PlantUML...${NC}"
    wget -O plantuml.jar https://github.com/plantuml/plantuml/releases/latest/download/plantuml.jar
    if [ $? -ne 0 ]; then
        echo -e "${RED}❌ Failed to download PlantUML${NC}"
        exit 1
    fi
fi

# Create images directory structure if it doesn't exist
mkdir -p images/png
mkdir -p images/svg

# Check for command line arguments
FORCE_RENDER=false
if [ "$1" = "--force" ] || [ "$1" = "-f" ]; then
    FORCE_RENDER=true
    echo -e "${YELLOW}⚡ Force mode enabled - will render all diagrams${NC}"
fi

# Function to validate PlantUML syntax
validate_plantuml_file() {
    local file="$1"
    local issues=()
    
    # Check if file exists and is readable
    if [ ! -f "$file" ] || [ ! -r "$file" ]; then
        echo "File not found or not readable"
        return 1
    fi
    
    # Check for @startuml and @enduml tags
    if ! grep -q "^@startuml" "$file"; then
        issues+=("Missing @startuml tag")
    fi
    
    if ! grep -q "^@enduml" "$file"; then
        issues+=("Missing @enduml tag")
    fi
    
    # Check for basic structure issues
    local startuml_count=$(grep -c "^@startuml" "$file")
    local enduml_count=$(grep -c "^@enduml" "$file")
    
    if [ "$startuml_count" -ne "$enduml_count" ]; then
        issues+=("Unmatched @startuml/@enduml tags (found $startuml_count start, $enduml_count end)")
    fi
    
    # Check if file is empty or only contains whitespace
    if [ ! -s "$file" ] || ! grep -q "[^[:space:]]" "$file"; then
        issues+=("File is empty or contains only whitespace")
    fi
    
    # Return validation results
    if [ ${#issues[@]} -eq 0 ]; then
        return 0
    else
        for issue in "${issues[@]}"; do
            echo "  ⚠️  $issue"
        done
        return 1
    fi
}

# Function to get the actual output filename from PlantUML file
get_output_filename() {
    local puml_file="$1"
    
    # Try to extract the title from @startuml directive
    local title=$(grep -m1 "^@startuml" "$puml_file" | sed 's/^@startuml[[:space:]]*//')
    
    if [ -n "$title" ] && [ "$title" != "@startuml" ]; then
        # Use the title from @startuml
        echo "$title"
    else
        # Fallback to filename without extension
        basename "$puml_file" | sed 's/\.[^.]*$//'
    fi
}

# Function to check if file needs rendering
needs_rendering() {
    local puml_file="$1"
    local filename=$(get_output_filename "$puml_file")
    local png_file="images/png/$filename.png"
    local svg_file="images/svg/$filename.svg"
    
    # Force render if --force flag is used
    if [ "$FORCE_RENDER" = true ]; then
        return 0
    fi
    
    # Check if output files exist
    if [ ! -f "$png_file" ] || [ ! -f "$svg_file" ]; then
        echo -e "   ${YELLOW}📄 Missing output files${NC}"
        return 0
    fi
    
    # Check if source file is newer than output files
    if [ "$puml_file" -nt "$png_file" ] || [ "$puml_file" -nt "$svg_file" ]; then
        echo -e "   ${YELLOW}🕒 Source file is newer than outputs${NC}"
        return 0
    fi
    
    # Check if file is modified in git (if we're in a git repository)
    if command -v git &> /dev/null && git rev-parse --git-dir > /dev/null 2>&1; then
        # Check if file is in git status (modified, added, or untracked)
        if git status --porcelain "$puml_file" 2>/dev/null | grep -q "^[AM?]"; then
            echo -e "   ${YELLOW}📝 File has git changes${NC}"
            return 0
        fi
    fi
    
    # No rendering needed
    return 1
}

# Find and render PlantUML files
echo -e "${PURPLE}🔍 Finding PlantUML files...${NC}"
puml_files=$(find diagrams/ -name "*.puml" -o -name "*.plantuml" 2>/dev/null)

if [ -z "$puml_files" ]; then
    echo -e "${RED}❌ No PlantUML files found in diagrams/ folder!${NC}"
    exit 1
fi

echo -e "${CYAN}📊 Checking which diagrams need rendering...${NC}"
files_to_render=()
skipped_files=()

for file in $puml_files; do
    echo -e "   ${DIM}Checking: ${WHITE}$file${NC}"
    
    if needs_rendering "$file"; then
        files_to_render+=("$file")
        echo -e "   ${GREEN}✓ Will render${NC}"
    else
        skipped_files+=("$file")
        echo -e "   ${DIM}⏭ Skipping (up to date)${NC}"
    fi
done

# Show summary
total_files=$(echo "$puml_files" | wc -l)
render_count=${#files_to_render[@]}
skip_count=${#skipped_files[@]}

echo ""
echo -e "${BLUE}📋 Rendering Summary:${NC}"
echo -e "   ${WHITE}Total files found: ${BOLD}$total_files${NC}"
echo -e "   ${GREEN}Files to render: ${BOLD}$render_count${NC}"
echo -e "   ${DIM}Files to skip: ${BOLD}$skip_count${NC}"

if [ $render_count -eq 0 ]; then
    echo ""
    echo -e "${GREEN}🎉 ${BOLD}All diagrams are up to date!${NC}"
    echo -e "${DIM}Use ${BOLD}--force${NC}${DIM} or ${BOLD}-f${NC}${DIM} to force render all files${NC}"
    exit 0
fi

echo ""
echo -e "${CYAN}🚀 Rendering $render_count diagram(s)...${NC}"

# Track rendering results
successful_renders=0
failed_renders=0
partial_renders=0

for file in "${files_to_render[@]}"; do
    echo -e "   ${DIM}Processing: ${WHITE}$file${NC}"
    
    # Validate PlantUML file first
    echo -e "      ${DIM}Validating syntax...${NC}"
    if ! validate_plantuml_file "$file"; then
        echo -e "      ${RED}❌ Syntax validation failed${NC}"
        echo -e "   ${RED}❌ Skipping render due to validation errors: ${BOLD}$file${NC}"
        ((failed_renders++))
        echo ""
        continue
    fi
    echo -e "      ${GREEN}✅ Syntax validation passed${NC}"
    
    # Get the actual output filename that PlantUML will use
    filename=$(get_output_filename "$file")
    
    # Create temporary files for capturing error output
    png_error_file=$(mktemp)
    svg_error_file=$(mktemp)
    
    # Render to PNG with error capture
    echo -e "      ${DIM}Generating PNG...${NC}"
    if java -jar plantuml.jar -tpng "$file" -o "$(pwd)/images/png/" 2>"$png_error_file"; then
        echo -e "      ${GREEN}✅ PNG: ${BOLD}images/png/$filename.png${NC}"
        png_success=true
    else
        echo -e "      ${RED}❌ PNG generation failed${NC}"
        if [ -s "$png_error_file" ]; then
            echo -e "      ${RED}PNG Error details:${NC}"
            while IFS= read -r line; do
                echo -e "         ${RED}$line${NC}"
            done < "$png_error_file"
        fi
        png_success=false
    fi
    
    # Render to SVG with error capture
    echo -e "      ${DIM}Generating SVG...${NC}"
    if java -jar plantuml.jar -tsvg "$file" -o "$(pwd)/images/svg/" 2>"$svg_error_file"; then
        echo -e "      ${GREEN}✅ SVG: ${BOLD}images/svg/$filename.svg${NC}"
        svg_success=true
    else
        echo -e "      ${RED}❌ SVG generation failed${NC}"
        if [ -s "$svg_error_file" ]; then
            echo -e "      ${RED}SVG Error details:${NC}"
            while IFS= read -r line; do
                echo -e "         ${RED}$line${NC}"
            done < "$svg_error_file"
        fi
        svg_success=false
    fi
    
    # Clean up temporary files
    rm -f "$png_error_file" "$svg_error_file"
    
    # Summary for this file
    if [ "$png_success" = true ] && [ "$svg_success" = true ]; then
        echo -e "   ${GREEN}✅ Successfully rendered: ${BOLD}$file${NC}"
        ((successful_renders++))
    elif [ "$png_success" = true ] || [ "$svg_success" = true ]; then
        echo -e "   ${YELLOW}⚠️  Partially rendered: ${BOLD}$file${NC}"
        echo -e "      ${DIM}(check error messages above for details)${NC}"
        ((partial_renders++))
    else
        echo -e "   ${RED}❌ Failed to render: ${BOLD}$file${NC}"
        echo -e "      ${RED}💡 Common issues:${NC}"
        echo -e "         ${DIM}• Check PlantUML syntax in the file${NC}"
        echo -e "         ${DIM}• Verify @startuml and @enduml tags${NC}"
        echo -e "         ${DIM}• Ensure proper diagram type declaration${NC}"
        echo -e "         ${DIM}• Check for missing dependencies or components${NC}"
        ((failed_renders++))
    fi
    echo ""
done

echo ""
if [ $render_count -gt 0 ]; then
    if [ $failed_renders -eq 0 ] && [ $partial_renders -eq 0 ]; then
        echo -e "${GREEN}🎉 ${BOLD}All diagrams rendered successfully!${NC}"
    elif [ $successful_renders -gt 0 ]; then
        echo -e "${YELLOW}⚠️  ${BOLD}Diagram rendering completed with issues${NC}"
    else
        echo -e "${RED}❌ ${BOLD}Diagram rendering failed${NC}"
    fi
    
    echo -e "${WHITE}📊 Rendering Results:${NC}"
    echo -e "   ${GREEN}✅ Successful: ${BOLD}$successful_renders${NC}${GREEN} file(s)${NC}"
    if [ $partial_renders -gt 0 ]; then
        echo -e "   ${YELLOW}⚠️  Partial: ${BOLD}$partial_renders${NC}${YELLOW} file(s)${NC}"
    fi
    if [ $failed_renders -gt 0 ]; then
        echo -e "   ${RED}❌ Failed: ${BOLD}$failed_renders${NC}${RED} file(s)${NC}"
    fi
    if [ $skip_count -gt 0 ]; then
        echo -e "   ${DIM}⏭ Skipped: ${BOLD}$skip_count${NC}${DIM} file(s) (up to date)${NC}"
    fi
    
    # Exit with non-zero status if there were failures
    if [ $failed_renders -gt 0 ]; then
        echo ""
        echo -e "${RED}⚠️  ${BOLD}Warning: Some diagrams failed to render.${NC}"
        echo -e "${RED}Please review the error messages above and fix the issues.${NC}"
    fi
else
    echo -e "${GREEN}🎉 ${BOLD}All diagrams are already up to date!${NC}"
fi

echo ""
echo -e "${YELLOW}📝 Next steps:${NC}"
echo -e "${WHITE}1. Review the generated images:${NC}"
echo -e "   ${DIM}• PNG files in: ${BOLD}images/png/${NC}"
echo -e "   ${DIM}• SVG files in: ${BOLD}images/svg/${NC}"
echo -e "${WHITE}2. Commit and push to update your wiki:${NC}"
echo -e "   ${CYAN}git add images/${NC}"
echo -e "   ${CYAN}git commit -m 'Update PlantUML diagrams'${NC}"
echo -e "   ${CYAN}git push${NC}"
echo ""
echo -e "${WHITE}3. Reference them in your wiki pages:${NC}"
echo -e "   ${DIM}![Filename](images/png/Filename.png) ${BOLD}(for PNG)${NC}"
echo -e "   ${DIM}![Filename](images/svg/Filename.svg) ${BOLD}(for SVG)${NC}"
echo ""
echo -e "${DIM}💡 Tip: Use ${BOLD}./render-diagrams.sh --force${NC}${DIM} to render all files regardless of status${NC}"

# Exit with appropriate code
if [ $failed_renders -gt 0 ]; then
    exit 1
else
    exit 0
fi
