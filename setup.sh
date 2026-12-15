#!/usr/bin/env bash
set -euo pipefail

SETUP_DIR=/opt/autowall

# Build autowall
cargo build --manifest-path Cargo.toml 2>&1 | tee build.log

# Create Required Directories And Files
echo "Creating Directories.."
sudo mkdir -p "$SETUP_DIR/wallpapers"
sudo touch "$SETUP_DIR/autowall.log"

# Ensure an env file exists to copy (runtime reads autowall.env)
if [ ! -f autowall.env ]; then
    cp autowall.env.template autowall.env
    echo "Created autowall.env from autowall.env.template - edit $SETUP_DIR/autowall.env with your Unsplash API key"
fi

# Copy autowall executable, environment and scripts
echo "Copying Required Files and Directories.."
cp -f -r target/debug/autowall autowall.env scripts/ "$SETUP_DIR/"

# Grant permissions
echo "Setting Up Permissions.."
sudo chown -R "$(id -un):$(id -gn)" "$SETUP_DIR"
sudo chmod +x "$SETUP_DIR/autowall"

echo "Setup is complete"
