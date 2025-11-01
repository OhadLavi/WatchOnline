# Watch Online

![Watch Online Screenshot](images/WatchOnline.png)

A modern, elegant streaming platform that provides live access to Israeli TV channels with a beautiful dark-themed interface.

## Features

- 🎬 **Live Streaming** - Watch live broadcasts from Channel 11, Channel 12, and Channel 13
- 🎨 **Modern UI** - Beautiful dark theme with purple and blue gradient accents
- 📱 **Responsive Design** - Works seamlessly on desktop, tablet, and mobile devices
- 🔄 **View Modes** - Switch between Tab view and Grid view for different browsing experiences
- ⚡ **Fast & Lightweight** - Clean HTML/CSS/JS implementation, no heavy frameworks
- 🎯 **User-Friendly** - Intuitive interface with smooth animations and transitions

## Screenshot

The interface features:
- Channel selection tabs with logo icons
- Live streaming iframe players
- View toggle between Tabs and Grid modes
- Modern gradient design with glassmorphism effects

## Channels

- **Channel 11** (KAN) - Public broadcasting channel
- **Channel 12** (MAKO) - Commercial broadcasting channel
- **Channel 13** (Channel 13) - Commercial broadcasting channel

## Usage

1. Open `index.html` in your web browser
2. Click on a channel tab to switch between channels
3. Use the "Tabs" or "Grid" buttons to change the viewing layout
4. Enjoy live streaming content

## Technology Stack

- **HTML5** - Semantic markup
- **CSS3** - Modern styling with CSS variables, gradients, and animations
- **JavaScript** - View toggle functionality and console error suppression
- **Google Fonts** - Inter font family

## File Structure

```
WatchOnline/
├── images/
│   ├── 11.png          # Channel 11 logo
│   ├── 12.png          # Channel 12 logo
│   ├── 13.png          # Channel 13 logo
│   └── WatchOnline.png # Project screenshot
├── style/
│   └── style.css       # Main stylesheet
├── index.html          # Main HTML file
└── README.md           # This file
```

## Browser Compatibility

Works on all modern browsers:
- Chrome/Edge (latest)
- Firefox (latest)
- Safari (latest)
- Opera (latest)

## Notes

- The streams are embedded via iframes from the respective channel websites
- Some console errors may appear due to cross-origin restrictions - these are suppressed and don't affect functionality
- Internet connection required for live streaming

## Getting Started

### Local Setup

1. Clone this repository or download the files
2. Open `index.html` in your web browser
3. No build process or dependencies required - it works immediately!

### Publishing to GitHub

If you want to publish this project to GitHub:

1. **Initialize Git repository** (if not already done):
   ```bash
   git init
   ```

2. **Add all files**:
   ```bash
   git add .
   ```

3. **Create initial commit**:
   ```bash
   git commit -m "Initial commit: Watch Online streaming platform"
   ```

4. **Create a new repository on GitHub**:
   - Go to https://github.com/new
   - Create a new repository (don't initialize with README)
   - Copy the repository URL

5. **Connect to GitHub and push**:
   ```bash
   git branch -M main
   git remote add origin https://github.com/YOUR_USERNAME/YOUR_REPO_NAME.git
   git push -u origin main
   ```

Alternatively, you can use the provided `setup-git.ps1` PowerShell script to initialize the repository.

## License

This project is open source and available for personal use.

---

Made with ❤️ for streaming enthusiasts

