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

# Find and render all PlantUML files
echo -e "${PURPLE}🔍 Finding PlantUML files...${NC}"
puml_files=$(find diagrams/ -name "*.puml" -o -name "*.plantuml" 2>/dev/null)

if [ -z "$puml_files" ]; then
    echo -e "${RED}❌ No PlantUML files found in diagrams/ folder!${NC}"
    exit 1
fi

echo -e "${CYAN}📊 Rendering diagrams...${NC}"
for file in $puml_files; do
    echo -e "   ${DIM}Processing: ${WHITE}$file${NC}"
    
    # Get filename without extension
    filename=$(basename "$file" | sed 's/\.[^.]*$//')
    
    # Render to PNG and SVG in separate directories
    java -jar plantuml.jar -tpng "$file" -o "$(pwd)/images/png/"
    java -jar plantuml.jar -tsvg "$file" -o "$(pwd)/images/svg/"
    
    if [ $? -eq 0 ]; then
        echo -e "   ${GREEN}✅ Generated: ${BOLD}images/png/$filename.png${NC}"
        echo -e "   ${GREEN}✅ Generated: ${BOLD}images/svg/$filename.svg${NC}"
    else
        echo -e "   ${RED}❌ Failed to render: $file${NC}"
    fi
done

echo ""
echo -e "${GREEN}🎉 ${BOLD}Diagram rendering complete!${NC}"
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
echo -e "   ${DIM}![Architecture](images/png/architecture.png) ${BOLD}(for PNG)${NC}"
echo -e "   ${DIM}![Architecture](images/svg/architecture.svg) ${BOLD}(for SVG)${NC}"
