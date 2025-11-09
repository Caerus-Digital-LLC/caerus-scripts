# Caerus Digital Scripts

A curated collection of powerful utility scripts and automation tools for iOS development, screenshot generation, and repository management. Designed to streamline development workflows and increase productivity.

**Quick Links:** [GitHub](https://github.com/Caerus-Digital-LLC/caerus-scripts) | [ScreenshotsTemplate](ScreenshotsTemplate/) | [ReadmeDeployment](ReadmeDeployment/)

## 🛠️ Scripts

### 📱 ScreenshotsTemplate

Automated iOS screenshot generation system using Fastlane and Xcode simulators.

**Features:**
- Automatically detects and configures App Store screenshot simulators
- Supports multiple device sizes (iPhone and iPad)
- Organizes screenshots by device type
- Portable - works with any iOS project
- Minimal configuration required (just 2 lines to edit per project)

**Quick Start:**
```bash
cd ScreenshotsTemplate
# See SETUP_GUIDE.md for detailed instructions
```

For complete setup instructions, see [ScreenshotsTemplate/SETUP_GUIDE.md](ScreenshotsTemplate/SETUP_GUIDE.md)

---

### 📝 ReadmeDeployment

Automated README deployment system for Caerus Digital LLC repositories.

**Location:** `ReadmeDeployment/`

**Features:**
- Deploy READMEs to multiple repositories automatically
- Handles git operations (clone, commit, push)
- Colorized output with status indicators
- Can deploy all pending READMEs or target specific repositories
- Error handling and validation
- Organized storage in Dropbox (synced and backed up)

**Usage:**

Deploy all pending READMEs:
```bash
cd ReadmeDeployment
./deploy-readmes.sh
```

Deploy to a specific repository:
```bash
./deploy-readmes.sh [repo-name] [readme-file-path]
```

**Examples:**
```bash
# Deploy all pending READMEs
./deploy-readmes.sh

# Deploy specific README
./deploy-readmes.sh DiscoTime ./DiscoTime-README.md
```

**How it works:**
1. Scans ReadmeDeployment folder for README files
2. Clones the target repository
3. Copies the README file
4. Commits changes with standardized message
5. Pushes to GitHub
6. Cleans up temporary files

For complete documentation, see [ReadmeDeployment/README.md](ReadmeDeployment/README.md)

---

## 📋 Table of Scripts

| Script | Purpose | Location |
|--------|---------|----------|
| ScreenshotsTemplate | Automated iOS screenshot generation | `ScreenshotsTemplate/` |
| ReadmeDeployment | Batch README deployment to repos | `ReadmeDeployment/` |
| deploy-readmes.sh | Main deployment wrapper script | Root directory |
| update_simulators.sh | iOS simulator configuration utility | `ScreenshotsTemplate/` |

## 🚀 Getting Started

### Prerequisites

- **Git** - For repository management
- **macOS** - Required for Xcode tools
- **Xcode** - For iOS development and simulators
- **Fastlane** - For iOS automation (for ScreenshotsTemplate)
- **Bash** - Shell scripting environment

### Quick Installation

1. Clone this repository:
   ```bash
   git clone https://github.com/Caerus-Digital-LLC/caerus-scripts.git
   cd caerus-scripts
   ```

2. Make scripts executable:
   ```bash
   chmod +x deploy-readmes.sh
   chmod +x ScreenshotsTemplate/update_simulators.sh
   chmod +x ReadmeDeployment/deploy-readmes.sh
   ```

3. Verify installation:
   ```bash
   ./deploy-readmes.sh --help
   ```

### Configuration

Each script has its own configuration:

- **ScreenshotsTemplate** - Edit project paths in Fastlane configuration
- **ReadmeDeployment** - Add repository mappings in deploy-readmes.sh
- **deploy-readmes.sh** - Configure target repositories and paths

See individual README files for detailed configuration.

## 📖 Detailed Documentation

### ScreenshotsTemplate

Automates the tedious task of generating screenshots for App Store submission.

**Key Benefits:**
- Saves hours of manual screenshot work
- Generates screenshots for all required device sizes
- Automatically organizes screenshots by device type
- Works with any iOS project (minimal setup required)

**Supported Devices:**
- iPhone (various sizes and generations)
- iPad (standard and Pro)
- Custom device configurations

For step-by-step setup and usage, see [ScreenshotsTemplate/SETUP_GUIDE.md](ScreenshotsTemplate/SETUP_GUIDE.md)

### ReadmeDeployment

Manages README files across multiple GitHub repositories with a single command.

**Capabilities:**
- **Batch Operations** - Deploy multiple READMEs simultaneously
- **Selective Deployment** - Target specific repositories
- **Version Control** - Maintains git history for all changes
- **Error Recovery** - Graceful handling of deployment failures
- **Colorized Output** - Clear visual feedback on operations

**Workflow:**
```
Create/Edit README → Place in ReadmeDeployment/ → Run script → Automatic git operations
```

For complete details, see [ReadmeDeployment/README.md](ReadmeDeployment/README.md)

## 💻 System Requirements

- **OS:** macOS 11 or later
- **Xcode:** 13.0 or later
- **Bash:** 4.0 or later
- **GitHub CLI (gh):** Latest version (optional, for advanced features)

## 🔧 Troubleshooting

### Scripts Not Executable
```bash
chmod +x deploy-readmes.sh
chmod +x ScreenshotsTemplate/*.sh
chmod +x ReadmeDeployment/*.sh
```

### Permission Denied Errors
Ensure all scripts have execute permissions and your user account has write access to the directories.

### GitHub Authentication Issues
- Verify `gh` CLI is configured: `gh auth status`
- Or ensure SSH keys are properly set up for git operations
- Check that you have access to target repositories

### Fastlane Issues (ScreenshotsTemplate)
- Update Fastlane: `sudo gem install fastlane`
- Verify Xcode Command Line Tools are installed
- Check project configuration in Fastfile

## 🤝 Contributing

This is a private repository for Caerus Digital LLC. For feature requests, bug reports, or suggestions, please contact the development team.

**Areas for Enhancement:**
- Additional script tools for iOS development
- Integration with CI/CD systems
- Expanded platform support (Android, web projects)
- Enhanced error handling and logging

## 📝 License

Copyright © 2024 Caerus Digital LLC. All rights reserved.

---

## 🌐 Related Resources

- [Caerus Digital Website](https://caerus.digital/)
- [GitHub Organization](https://github.com/Caerus-Digital-LLC)
- [iOS Development Resources](#)

---

*Developed and maintained by Caerus Digital LLC*

**Last Updated:** November 2024
**Version:** 1.0
