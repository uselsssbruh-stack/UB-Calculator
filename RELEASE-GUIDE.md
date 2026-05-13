# 🚀 GitHub Release Guide for UB Calculator

## 📋 Quick Release Checklist

### 1. 🏗️ Build Release Files

Option A: **Automated (Recommended)**
```bash
# Run the release builder script
build-release.bat
```

Option B: **Manual Build**
```bash
# Clean previous builds
rmdir /s /q dist

# Build portable version
npm run build:portable

# Build installer version (may need to run separately)
npm run build:installer
```

### 2. 📦 Prepare Release Assets

After building, you should have these files in `dist/`:

- `UB Calculator 1.0.0.exe` - Portable executable
- `UB Calculator Setup 1.0.0.exe` - NSIS installer (if successful)
- `win-unpacked/` - Unpacked application files

**Rename for clarity:**
- Rename `UB Calculator 1.0.0.exe` to `UB-Calculator-1.0.0-Portable.exe`

**Create ZIP package:**
```powershell
# Create ZIP of portable version
Compress-Archive -Path "dist\UB-Calculator-1.0.0-Portable.exe" -DestinationPath "dist\UB-Calculator-1.0.0-Portable.zip"
```

## 🌐 GitHub Release Process

### Method 1: 🔄 Automated with GitHub Actions

1. **Push a tag** to trigger automated release:
```bash
git tag v1.0.0
git push origin v1.0.0
```

2. **GitHub Actions will automatically:**
   - Build both versions
   - Create release
   - Upload assets
   - Generate release notes

### Method 2: 📝 Manual Release

1. **Go to your GitHub repository**
   - Navigate to `https://github.com/uselessbruh/ub-calculator`

2. **Create a new release**
   - Click "Releases" tab
   - Click "Create a new release"

3. **Fill in release details**
   ```
   Tag: v1.0.0
   Title: UB Calculator v1.0.0
   Description: [Use the template below]
   ```

4. **Upload release assets**
   - Drag and drop these files:
     - `UB-Calculator-1.0.0-Portable.exe`
     - `UB-Calculator-1.0.0-Portable.zip`
     - `UB Calculator Setup 1.0.0.exe` (if available)

## 📝 Release Notes Template

```markdown
## 🧮 UB Calculator v1.0.0

A beautiful, modern desktop calculator built with Electron.

### 📦 Download Options:

- **🔧 Portable Version** (`UB-Calculator-1.0.0-Portable.exe`) - No installation required, run directly
- **📦 ZIP Package** (`UB-Calculator-1.0.0-Portable.zip`) - Portable version in ZIP format  
- **💾 Installer** (`UB Calculator Setup 1.0.0.exe`) - Full installer with shortcuts and uninstaller

### ✨ Features:
- 🧮 Basic and scientific calculator modes
- 🌙 Beautiful dark theme with glass morphism effects
- 📚 Calculation history with timestamps
- 💾 Memory operations (MC, MR, MS, M+, M-)
- ⌨️ Full keyboard support with shortcuts
- 🪟 Custom frameless window design
- 📱 Responsive button layout
- ⚡ Real-time calculations
- 🎨 Smooth animations and hover effects

### 🔧 System Requirements:
- Windows 10/11
- 64-bit architecture
- ~70MB disk space

### 🚀 Installation:

**Portable Version:**
1. Download `UB-Calculator-1.0.0-Portable.exe`
2. Run the file directly - no installation needed!

**Full Installer:**
1. Download `UB Calculator Setup 1.0.0.exe`
2. Run the installer
3. Follow installation wizard
4. Launch from Start Menu or Desktop shortcut

Choose the download that works best for you!
```

## 🔍 File Details

| File | Size | Type | Description |
|------|------|------|-------------|
| `UB-Calculator-1.0.0-Portable.exe` | ~68MB | Portable | Single executable, no installation |
| `UB-Calculator-1.0.0-Portable.zip` | ~68MB | Archive | Portable version in ZIP |
| `UB Calculator Setup 1.0.0.exe` | ~68MB | Installer | Full installer with uninstaller |

## 🎯 Best Practices

- **Always test** both versions before release
- **Use semantic versioning** (v1.0.0, v1.1.0, etc.)
- **Include checksums** for security (optional)
- **Create release notes** highlighting new features
- **Tag releases** for easy tracking

## 🔧 Troubleshooting

**Build fails with file lock error:**
```bash
# Kill any running instances
taskkill /f /im "UB Calculator.exe"
# Clean and rebuild
rmdir /s /q dist
npm run build:portable
```

**Installer build fails:**
- Build portable version first
- Ensure no instances are running
- Try building installer separately

## 📈 Release Automation

The included GitHub Actions workflow (`.github/workflows/release.yml`) will automatically:
- ✅ Build both portable and installer versions
- ✅ Create release with proper naming
- ✅ Upload all assets
- ✅ Generate release notes
- ✅ Trigger on version tags

Simply push a tag to trigger automated release!
