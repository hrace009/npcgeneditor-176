# 🧪 Map Display Testing Guide

## ✅ Pre-Test Checklist - ALL COMPLETE

- [x] Maps.conf generated with 43 maps
- [x] Case-insensitive map lookup implemented
- [x] Maps.conf auto-deployed to output directory
- [x] DevIL SDK located in project (DevIL.1.8.0)
- [x] DevIL DLLs configured for auto-copy
- [x] Solution rebuilt successfully
- [x] DevIL.dll verified in bin\Debug\net481\ (1,482,240 bytes)
- [x] ILU.dll verified in bin\Debug\net481\ (100,352 bytes)
- [x] ILUT.dll verified in bin\Debug\net481\ (29,696 bytes)

**Everything is ready for testing!** 🚀

---

## Test Procedure

### Test 1: World Map (Large Map Test)
**Purpose:** Verify large map rendering (11264×8192 pixels)

#### Steps:
1. **Launch Application**
   - Press `F5` in Visual Studio, or
   - Run `bin\Debug\net481\Npcgen Editor By Luka and Updated by Haly.exe`

2. **Load Game Data**
   - Click "Open" or use menu to load `npcgen.data`
   - Wait for data to load

3. **Open Surface Pack**
   - Click "Open surfaces.pck" button
   - Navigate to your PW client folder: `D:\PW Data\00.PWZENITH\00.CLIENT\PW_Zenith\element\surfaces`
   - Select `surfaces.pck`
   - Wait for PCK file to be parsed

4. **Select World Map**
   - Locate map selection dropdown (should show loaded maps)
   - Select "world" from the list

5. **Display Map**
   - Click "Show Map" button
   - A worker thread should start

#### Expected Results:
✅ **No DllNotFoundException**
✅ **ShowLocationWindow opens**
✅ **World map renders (11264×8192 pixels)**
✅ **Map tiles properly assembled**
✅ **Zoom/pan controls work**

#### If Successful:
🎉 **Test 1 PASSED!** World map rendering works!

#### If Failed:
See Troubleshooting section below.

---

### Test 2: Instance Map - Cube of Fate (Medium Map Test)
**Purpose:** Verify medium-sized map (4096×4096 pixels)

#### Steps:
1. Select "a21" from map dropdown
2. Click "Show Map"

#### Expected Results:
✅ **Map renders (4096×4096 pixels)**
✅ **Faster loading than world map**
✅ **16 tiles assembled (4×4 grid)**

---

### Test 3: Small Instance - FB19 (Small Map Test)
**Purpose:** Verify small map rendering (1024×1024 pixels)

#### Steps:
1. Select "a01" from map dropdown
2. Click "Show Map"

#### Expected Results:
✅ **Map renders (1024×1024 pixels)**
✅ **Very fast loading**
✅ **Single tile or 2×2 grid**

---

### Test 4: Case Sensitivity (Fixed Issue Verification)
**Purpose:** Verify case-insensitive lookup works

#### Steps:
1. Try selecting maps with different case variations if dropdown allows
2. Verify "world" (lowercase) matches successfully

#### Expected Results:
✅ **No "Map options not found" error**
✅ **Maps load regardless of case**

---

### Test 5: All Available Maps
**Purpose:** Comprehensive test of all 43 maps

#### Maps to Test:
**Small Instances (1024×1024):**
- a01 (FB19)
- a02 (FB29)
- a05 to a20 (various FBs)

**Medium Instances (2048×2048 to 4096×4096):**
- a21 (Cube of Fate)
- a22 to a99 (if available)
- b01 to b05 (if available)

**Large World Map:**
- world (11264×8192)

#### Procedure:
1. Select each map from dropdown
2. Click "Show Map"
3. Verify it loads without errors
4. Close the map window
5. Repeat for next map

#### Expected Results:
✅ **All 43 maps load successfully**
✅ **No DLL errors**
✅ **Proper dimensions for each map**

---

## Success Criteria

### Must Pass:
- ✅ No `DllNotFoundException` for DevIL.dll
- ✅ Maps.conf loads successfully
- ✅ At least world map displays correctly
- ✅ Application doesn't crash

### Should Pass:
- ✅ All 43 maps render
- ✅ Correct dimensions for each map
- ✅ DDS textures decode properly
- ✅ Tiles assemble correctly

### Nice to Have:
- ✅ Fast loading times
- ✅ Smooth zoom/pan
- ✅ No memory issues

---

## Troubleshooting

### Issue: Still Getting DllNotFoundException

#### Check 1: DLL Exists
```powershell
Test-Path "bin\Debug\net481\DevIL.dll"
# Should return: True
```

#### Check 2: DLL Size
```powershell
(Get-Item "bin\Debug\net481\DevIL.dll").Length
# Should return: 1482240 (x86 version)
```

#### Check 3: Platform Match
```powershell
# Application should be x86
# DevIL.dll should be x86 (1,482,240 bytes, not 1,762,304 bytes)
```

#### Fix:
1. Clean solution: `dotnet clean`
2. Rebuild: `dotnet build` or `Ctrl+Shift+B`
3. Verify DLLs copied again

---

### Issue: Map Doesn't Display

#### Check 1: Maps.conf Loaded
Look for console/log message about Maps.conf parsing.

#### Check 2: surfaces.pck Valid
Verify PCK file is valid and contains map tiles.

#### Check 3: Map Name Exists
Verify the selected map name exists in Maps.conf.

#### Check 4: Error Messages
Check application Output or exception details.

---

### Issue: Wrong Map Dimensions

#### Symptom:
Map renders but appears stretched or incomplete.

#### Cause:
Maps.conf entry may have wrong dimensions.

#### Fix:
1. Run `.\Generate-MapsConf.ps1` to regenerate
2. Copy new Maps.conf
3. Rebuild and test again

---

### Issue: Performance Problems

#### Symptom:
Map loading is very slow or application hangs.

#### Possible Causes:
- Large map (world is 11264×8192 = ~90MB bitmap)
- Low memory
- Disk I/O bottleneck

#### Recommendations:
- Test on smaller maps first (a01, a02)
- Close other applications
- Ensure adequate free RAM (>2GB recommended for world map)

---

### Issue: Access Violation or Crash

#### Symptom:
Application crashes when loading map.

#### Possible Causes:
- DevIL.dll dependencies missing (VC++ Runtime)
- Memory corruption
- Invalid DDS data

#### Fix:
1. Install Visual C++ Redistributable (x86):
   https://aka.ms/vs/17/release/vc_redist.x86.exe

2. Check Event Viewer for crash details:
   ```powershell
   Get-EventLog -LogName Application -Newest 10 | Where-Object {$_.Source -like "*Application Error*"}
   ```

---

## Performance Benchmarks

### Expected Load Times (SSD, 16GB RAM):
- **Small maps (1024×1024):** < 1 second
- **Medium maps (4096×4096):** 2-5 seconds
- **World map (11264×8192):** 10-30 seconds

### Memory Usage:
- **Application baseline:** ~50-100 MB
- **Small map loaded:** +5-10 MB
- **World map loaded:** +100-200 MB

---

## Verification Commands

### Verify DLL Deployment
```powershell
# Check all DevIL DLLs
Get-ChildItem "bin\Debug\net481\*IL*.dll" | Select-Object Name, Length, LastWriteTime
```

### Expected Output:
```
Name          Length    LastWriteTime
----          ------    -------------
DevIL.dll     1482240   1/2/2017 6:42:44 AM
DevILNet.dll  62976     [recent build time]
ILU.dll       100352    1/2/2017 6:42:48 AM
ILUT.dll      29696     1/2/2017 6:42:53 AM
```

### Verify Maps.conf
```powershell
# Check Maps.conf deployed
Test-Path "bin\Debug\net481\Maps.conf"

# Count entries
(Get-Content "bin\Debug\net481\Maps.conf" | Where-Object {$_ -match "->.*,.*"}).Count
# Should return: 43
```

### Verify Platform Target
```powershell
# Check project platform
Select-String -Path "Npcgen-Editor.csproj" -Pattern "PlatformTarget"
# Should show: <PlatformTarget>x86</PlatformTarget>
```

---

## Test Log Template

Copy this template to record your test results:

```
========================================
Map Display Test Results
Date: [Fill in date]
Tester: [Your name]
Build: Debug / Release
========================================

PRE-TEST VERIFICATION
[ ] DevIL.dll present (1,482,240 bytes)
[ ] ILU.dll present (100,352 bytes)
[ ] ILUT.dll present (29,696 bytes)
[ ] Maps.conf present (43 entries)
[ ] Application launches

TEST 1: WORLD MAP
[ ] Selected "world" from dropdown
[ ] Clicked "Show Map"
[ ] Map loaded without errors
[ ] Dimensions: 11264×8192
[ ] Load time: ____ seconds
Notes: ____________________

TEST 2: CUBE OF FATE (a21)
[ ] Selected "a21" from dropdown
[ ] Clicked "Show Map"
[ ] Map loaded without errors
[ ] Dimensions: 4096×4096
[ ] Load time: ____ seconds
Notes: ____________________

TEST 3: FB19 (a01)
[ ] Selected "a01" from dropdown
[ ] Clicked "Show Map"
[ ] Map loaded without errors
[ ] Dimensions: 1024×1024
[ ] Load time: ____ seconds
Notes: ____________________

TEST 4: ALL MAPS
Maps tested: ____ / 43
Failed maps: ____________________
Errors encountered: ____________________

OVERALL RESULT
[ ] ALL TESTS PASSED ✅
[ ] SOME ISSUES - See notes
[ ] FAILED - Troubleshooting needed

Notes:
____________________________________
____________________________________
____________________________________
```

---

## Next Steps After Testing

### If All Tests Pass ✅
1. **Mark as resolved** in issue tracker
2. **Update documentation** with success notes
3. **Consider testing in Release build**
4. **Prepare for distribution** (include DevIL DLLs)

### If Tests Fail ⚠️
1. **Document specific failures** using test log
2. **Check troubleshooting section**
3. **Review stack traces** for error details
4. **Verify all prerequisites** met

---

## Distribution Checklist

When packaging for release:

### Required Files
```
Release\
├── Npcgen Editor By Luka and Updated by Haly.exe  ✅
├── Maps.conf                                       ✅ Auto-included
├── DevIL.dll                                       ✅ Auto-included
├── ILU.dll                                         ✅ Auto-included
├── ILUT.dll                                        ✅ Auto-included
├── DevILNet.dll                                    ✅ Auto-included
├── LBLIBRARY.dll                                   ✅
├── DDS.dll                                         ✅
├── PCKLib.dll                                      ✅
└── (other dependency DLLs)                         ✅
```

### Optional Files
- Maps.conf.example (documentation)
- README.txt (user guide)
- LICENSE.txt (if applicable)

### User Requirements
- Windows 7+ (x86 or x64)
- .NET Framework 4.8.1
- Visual C++ 2015-2022 Redistributable (x86) - if not already installed

---

## Support Information

### Documentation References
- **DEVIL_INTEGRATION_COMPLETE.md** - DevIL integration details
- **ALL_ISSUES_SUMMARY.md** - Complete fix overview
- **MAPS_CONF_SETUP_COMPLETE.md** - Maps.conf setup
- **CASE_SENSITIVITY_RESOLVED.md** - Case fix details

### Technical Details
- **DevIL Version:** 1.8.0
- **Platform:** x86 (32-bit)
- **Framework:** .NET Framework 4.8.1
- **Build Tool:** Visual Studio 2026

---

**Ready to test? Press F5 and let's see those maps! 🗺️**
