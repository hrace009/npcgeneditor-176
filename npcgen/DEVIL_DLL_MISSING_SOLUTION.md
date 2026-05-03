# DevIL.dll Missing - Solution Guide

## Error
```
System.DllNotFoundException: Unable to load DLL 'DevIL.dll': 
The specified module could not be found. (Exception from HRESULT: 0x8007007E)
```

## Root Cause

The application uses **DevIL (Developer's Image Library)** to load DDS image files for map rendering. DevIL.dll is a **native C++ library** that must be present in the same directory as the executable.

### What is DevIL?
- **Developer's Image Library** - Open-source image loading library
- Supports DDS, PNG, JPG, BMP, TGA, and many other formats
- Required for loading Perfect World's .t2bk texture files
- Website: http://openil.sourceforge.net/

## Solution

### Required Files

You need these native DLL files in your executable directory:

#### For 32-bit (x86) builds:
- `DevIL.dll` - Main library
- `ILU.dll` - Image utilities (optional but recommended)
- `ILUT.dll` - OpenGL utilities (optional)

#### Dependencies (often needed):
- `msvcp140.dll` - Visual C++ Runtime
- `vcruntime140.dll` - Visual C++ Runtime

### Where to Get DevIL.dll

#### Option 1: Download Official DevIL SDK
1. Visit: http://openil.sourceforge.net/download.php
2. Download: **DevIL 1.8.0 SDK** (Windows)
3. Extract the ZIP file
4. Copy DLLs from `lib/x86/Release/` (for 32-bit) or `lib/x64/Release/` (for 64-bit)

#### Option 2: NuGet Package (Alternative)
The DevIL library is also available through vcpkg or can be built from source.

### Installation Steps

1. **Download DevIL SDK** from the link above

2. **Extract and locate the DLLs:**
   ```
   DevIL-SDK-x86-1.8.0/
   └── lib/
       └── x86/
           └── Release/
               ├── DevIL.dll
               ├── ILU.dll
               └── ILUT.dll
   ```

3. **Copy to your project:**

   **Source location (in npcgen project):**
   ```
   C:\Users\hrace009\source\repos\hrace009\npcgeneditor-176\npcgen\
   ```

   **Output locations (where they need to be):**
   ```
   C:\Users\hrace009\source\repos\hrace009\npcgeneditor-176\npcgen\bin\Debug\net481\
   C:\Users\hrace009\source\repos\hrace009\npcgeneditor-176\npcgen\bin\Release\net481\
   ```

4. **Configure Auto-Copy (Recommended)**

   Add to `Npcgen-Editor.csproj`:
   ```xml
   <ItemGroup>
     <None Update="DevIL.dll">
       <CopyToOutputDirectory>PreserveNewest</CopyToOutputDirectory>
     </None>
     <None Update="ILU.dll">
       <CopyToOutputDirectory>PreserveNewest</CopyToOutputDirectory>
     </None>
     <None Update="ILUT.dll">
       <CopyToOutputDirectory>PreserveNewest</CopyToOutputDirectory>
     </None>
   </ItemGroup>
   ```

## Quick Fix (Manual Copy)

If you already have the DLL files:

### PowerShell Command:
```powershell
# Copy to Debug directory
Copy-Item "path\to\DevIL.dll" "C:\Users\hrace009\source\repos\hrace009\npcgeneditor-176\npcgen\bin\Debug\net481\"
Copy-Item "path\to\ILU.dll" "C:\Users\hrace009\source\repos\hrace009\npcgeneditor-176\npcgen\bin\Debug\net481\"

# Copy to Release directory
Copy-Item "path\to\DevIL.dll" "C:\Users\hrace009\source\repos\hrace009\npcgeneditor-176\npcgen\bin\Release\net481\"
Copy-Item "path\to\ILU.dll" "C:\Users\hrace009\source\repos\hrace009\npcgeneditor-176\npcgen\bin\Release\net481\"
```

## Alternative: Use a Different Image Library

If you cannot obtain DevIL.dll, you could modify the code to use:

### Option A: ImageSharp (Modern .NET)
```csharp
// NuGet: SixLabors.ImageSharp
using SixLabors.ImageSharp;
using SixLabors.ImageSharp.Formats.Dds;
```

### Option B: DirectXTex (Microsoft's DDS loader)
- More complex but fully supports DDS formats
- Good for game development

### Option C: StbImageSharp
```csharp
// NuGet: StbImageSharp
using StbImageSharp;
```

## Troubleshooting

### Error: "DevIL.dll is not a valid Win32 application"
- **Cause:** Architecture mismatch (32-bit vs 64-bit)
- **Solution:** Your project is x86, so use the **x86 (32-bit)** version of DevIL.dll

### Error: "The specified module could not be found" (even after copying)
- **Cause:** Missing Visual C++ Runtime
- **Solution:** Install **Visual C++ Redistributable 2015-2022** (x86)
  - Download: https://aka.ms/vs/17/release/vc_redist.x86.exe

### DLL loads but crashes
- **Cause:** Wrong version or corrupted file
- **Solution:** Re-download DevIL SDK and extract fresh copies

## For Distribution

When distributing your application, include these files in the same folder as the .exe:

```
YourApp/
├── Npcgen Editor.exe
├── DevIL.dll          ← Required
├── ILU.dll            ← Required
├── Maps.conf
└── [other DLLs]
```

## Project Configuration Check

Your project is configured as:
- **Platform:** x86 (32-bit)
- **Target:** .NET Framework 4.8.1
- **Output:** bin\Debug\net481\ or bin\Release\net481\

Make sure you use **32-bit (x86)** versions of all native DLLs.

## References

- **DevIL Official Site:** http://openil.sourceforge.net/
- **GitHub Mirror:** https://github.com/DentonW/DevIL
- **Documentation:** http://openil.sourceforge.net/docs/

## Next Steps

1. ✅ Download DevIL SDK
2. ✅ Copy DevIL.dll and ILU.dll to npcgen project folder
3. ✅ Add auto-copy configuration to .csproj
4. ✅ Rebuild project
5. ✅ Test map display functionality

---

**Important:** DevIL.dll is a **native library**, not a .NET assembly. It must be in the same directory as your executable at runtime.
