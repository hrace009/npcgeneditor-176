# ⚠️ DevIL.dll Missing - Quick Fix Guide

## The Error
```
Unable to load DLL 'DevIL.dll': The specified module could not be found.
```

## What You Need
**DevIL (Developer's Image Library)** - Used to load DDS texture files for map display.

---

## 🚀 Quick Fix (3 Steps)

### Step 1: Download DevIL SDK

**Option A: SourceForge (Official)**
- URL: http://openil.sourceforge.net/download.php
- File: `DevIL-Windows-SDK-1.8.0.zip`
- Click "Download" button

**Option B: Direct Link (if available)**
- https://sourceforge.net/projects/openil/files/DevIL%20Windows%20SDK/1.8.0/

### Step 2: Extract and Locate DLLs

After downloading and extracting, navigate to:
```
DevIL-SDK-x86-1.8.0\
└── lib\
    └── x86\
        └── Release\
            ├── DevIL.dll   ✓ NEEDED
            ├── ILU.dll     ✓ NEEDED  
            └── ILUT.dll    (optional)
```

### Step 3: Copy DLLs

Copy `DevIL.dll` and `ILU.dll` to these locations:

**Location 1: Project Root**
```
C:\Users\hrace009\source\repos\hrace009\npcgeneditor-176\npcgen\
```

**Location 2: Debug Output**
```
C:\Users\hrace009\source\repos\hrace009\npcgeneditor-176\npcgen\bin\Debug\net481\
```

**Location 3: Release Output** (if exists)
```
C:\Users\hrace009\source\repos\hrace009\npcgeneditor-176\npcgen\bin\Release\net481\
```

---

## 🤖 Automatic Installation

Run this PowerShell script to automate the process:
```powershell
.\Install-DevIL.ps1
```

The script will:
1. Guide you to download DevIL
2. Help locate the DLLs
3. Copy them to all required locations
4. Configure auto-copy in the project

---

## ⚙️ Make It Permanent (Auto-Copy on Build)

Add this to `Npcgen-Editor.csproj` (before `</Project>`):

```xml
<ItemGroup>
  <None Update="DevIL.dll">
    <CopyToOutputDirectory>PreserveNewest</CopyToOutputDirectory>
  </None>
  <None Update="ILU.dll">
    <CopyToOutputDirectory>PreserveNewest</CopyToOutputDirectory>
  </None>
</ItemGroup>
```

This ensures DevIL.dll is copied automatically on every build.

---

## ✅ Verification

### Check Files Exist
```powershell
Test-Path "C:\Users\hrace009\source\repos\hrace009\npcgeneditor-176\npcgen\bin\Debug\net481\DevIL.dll"
Test-Path "C:\Users\hrace009\source\repos\hrace009\npcgeneditor-176\npcgen\bin\Debug\net481\ILU.dll"
```

Both should return `True`.

### Test in Application
1. Rebuild solution (Ctrl+Shift+B)
2. Run application (F5)
3. Load npcgen.data
4. Open surfaces.pck
5. Click "Show Map"
6. ✅ Map should display without DevIL.dll error!

---

## 🛠️ Troubleshooting

### "DevIL.dll is not a valid Win32 application"
**Problem:** Wrong architecture (64-bit vs 32-bit)  
**Solution:** Your project is **x86 (32-bit)**. Use DLLs from `lib\x86\Release\` folder, NOT `x64`.

### "MSVCP140.dll is missing"
**Problem:** Missing Visual C++ Runtime  
**Solution:** Install **Visual C++ Redistributable 2015-2022 (x86)**
- Download: https://aka.ms/vs/17/release/vc_redist.x86.exe

### Still not found after copying
**Problem:** DLL not in the same directory as .exe  
**Solution:** Make sure DevIL.dll is in `bin\Debug\net481\` (same folder as the executable)

---

## 📦 For Distribution

When distributing your application, include these files:

```
YourApp\
├── Npcgen Editor.exe
├── DevIL.dll        ← Include this
├── ILU.dll          ← Include this
├── Maps.conf
└── (other DLLs)
```

---

## 🔗 Resources

- **DevIL Homepage:** http://openil.sourceforge.net/
- **GitHub Mirror:** https://github.com/DentonW/DevIL
- **Documentation:** http://openil.sourceforge.net/docs/

---

## 📋 Summary Checklist

- [ ] Downloaded DevIL SDK
- [ ] Extracted ZIP file
- [ ] Located `DevIL.dll` and `ILU.dll` in `lib\x86\Release\`
- [ ] Copied DLLs to project root
- [ ] Copied DLLs to `bin\Debug\net481\`
- [ ] Added auto-copy configuration to .csproj
- [ ] Rebuilt solution
- [ ] Tested map display

---

**Status After Fix:** ✅ Maps will load and display correctly!

**Important:** DevIL.dll is a **native C++ library**, not a .NET assembly. It must be physically present in the executable's directory.
