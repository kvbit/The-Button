#!/usr/bin/env python3
"""Generate a valid Xcode project for The Button iOS app.

Critical: PBX object IDs must be 24 uppercase hex chars and must NOT start
with '0' — the OpenStep plist parser treats leading-zero tokens as octal.
"""
import os
import random
import uuid

PROJECT_DIR = "/Users/jsofi/Projects/the-button"
SOURCE_ROOT = "TheButton"

HEX = "123456789ABCDEF"  # no zero — safe first character
HEX_ALL = "0123456789ABCDEF"


def gen_id() -> str:
    """Generate a 24-char hex ID safe for OpenStep plist parsing."""
    while True:
        first = random.choice(HEX)
        rest = "".join(random.choice(HEX_ALL) for _ in range(23))
        candidate = first + rest
        if candidate[0] != "0":
            return candidate


# Fixed core IDs — exactly 24 hex chars, never start with 0
IDS = {
    "project":          "A10000000000000000000001",
    "target":           "A10000000000000000000002",
    "sources_phase":    "A10000000000000000000003",
    "resources_phase":  "A10000000000000000000004",
    "frameworks_phase": "A10000000000000000000005",
    "proj_config_list": "A10000000000000000000006",
    "target_config_list": "A10000000000000000000007",
    "debug_proj":       "A10000000000000000000008",
    "release_proj":     "A10000000000000000000009",
    "debug_target":     "A1000000000000000000000A",
    "release_target":   "A1000000000000000000000B",
    "main_group":       "A1000000000000000000000C",
    "products_group":   "A1000000000000000000000D",
    "source_group":     "A1000000000000000000000E",
    "product_ref":      "A1000000000000000000000F",
    "assets_ref":       "A10000000000000000000010",
    "assets_build":     "A10000000000000000000011",
}


swift_files = []
for root, _, files in os.walk(os.path.join(PROJECT_DIR, SOURCE_ROOT)):
    for f in sorted(files):
        if f.endswith(".swift"):
            rel = os.path.relpath(os.path.join(root, f), PROJECT_DIR)
            swift_files.append(rel)

file_ref_ids = {sf: gen_id() for sf in swift_files}
build_file_ids = {sf: gen_id() for sf in swift_files}

group_paths = set()
for sf in swift_files:
    parts = sf.split("/")
    for i in range(1, len(parts)):
        group_paths.add("/".join(parts[:i]))

group_ids = {gp: gen_id() for gp in sorted(group_paths)}

lines: list[str] = []


def add(text: str = "") -> None:
    lines.append(text)


# PBXBuildFile
add("/* Begin PBXBuildFile section */")
for sf in swift_files:
    bid, fid = build_file_ids[sf], file_ref_ids[sf]
    name = os.path.basename(sf)
    add(f"\t{bid} /* {name} in Sources */ = {{isa = PBXBuildFile; fileRef = {fid} /* {name} */; }};")
add(f"\t{IDS['assets_build']} /* Assets.xcassets in Resources */ = {{isa = PBXBuildFile; fileRef = {IDS['assets_ref']} /* Assets.xcassets */; }};")
add("/* End PBXBuildFile section */")

# PBXFileReference
add("\n/* Begin PBXFileReference section */")
add(
    f"\t{IDS['product_ref']} /* TheButton.app */ = {{isa = PBXFileReference; "
    f"explicitFileType = wrapper.application; includeInIndex = 0; path = TheButton.app; "
    f"sourceTree = BUILT_PRODUCTS_DIR; }};"
)
for sf, fid in file_ref_ids.items():
    name = os.path.basename(sf)
    add(
        f"\t{fid} /* {name} */ = {{isa = PBXFileReference; lastKnownFileType = sourcecode.swift; "
        f"path = {name}; sourceTree = \"<group>\"; }};"
    )
add(
    f"\t{IDS['assets_ref']} /* Assets.xcassets */ = {{isa = PBXFileReference; "
    f"lastKnownFileType = folder.assetcatalog; path = Assets.xcassets; sourceTree = \"<group>\"; }};"
)
add("/* End PBXFileReference section */")

# PBXFrameworksBuildPhase
add("\n/* Begin PBXFrameworksBuildPhase section */")
add(f"\t{IDS['frameworks_phase']} /* Frameworks */ = {{")
add("\t\tisa = PBXFrameworksBuildPhase;")
add("\t\tbuildActionMask = 2147483647;")
add("\t\tfiles = (")
add("\t\t);")
add("\t\trunOnlyForDeploymentPostprocessing = 0;")
add("\t};")
add("/* End PBXFrameworksBuildPhase section */")

# PBXGroup
add("\n/* Begin PBXGroup section */")
add(f"\t{IDS['main_group']} = {{")
add("\t\tisa = PBXGroup;")
add("\t\tchildren = (")
add(f"\t\t\t{IDS['source_group']} /* TheButton */,")
add(f"\t\t\t{IDS['products_group']} /* Products */,")
add("\t\t);")
add("\t\tsourceTree = \"<group>\";")
add("\t};")

add(f"\t{IDS['products_group']} /* Products */ = {{")
add("\t\tisa = PBXGroup;")
add("\t\tchildren = (")
add(f"\t\t\t{IDS['product_ref']} /* TheButton.app */,")
add("\t\t);")
add("\t\tname = Products;")
add("\t\tsourceTree = \"<group>\";")
add("\t};")

for gp in sorted(group_paths, key=lambda x: (-x.count("/"), x)):
    if gp == SOURCE_ROOT:
        continue
    children: list[str] = []
    for other in sorted(group_paths):
        if other.startswith(gp + "/") and other.count("/") == gp.count("/") + 1:
            children.append(group_ids[other])
    for sf in swift_files:
        if "/".join(sf.split("/")[:-1]) == gp:
            children.append(file_ref_ids[sf])
    add(f"\t{group_ids[gp]} /* {os.path.basename(gp)} */ = {{")
    add("\t\tisa = PBXGroup;")
    add("\t\tchildren = (")
    for cid in children:
        add(f"\t\t\t{cid},")
    add("\t\t);")
    add(f"\t\tpath = {os.path.basename(gp)};")
    add("\t\tsourceTree = \"<group>\";")
    add("\t};")

root_children = [
    group_ids[g]
    for g in sorted(group_paths)
    if g.startswith(SOURCE_ROOT + "/") and g.count("/") == 1
]
root_children.append(IDS["assets_ref"])

add(f"\t{IDS['source_group']} /* TheButton */ = {{")
add("\t\tisa = PBXGroup;")
add("\t\tchildren = (")
for cid in root_children:
    add(f"\t\t\t{cid},")
add("\t\t);")
add("\t\tpath = TheButton;")
add("\t\tsourceTree = \"<group>\";")
add("\t};")
add("/* End PBXGroup section */")

# PBXNativeTarget
add("\n/* Begin PBXNativeTarget section */")
add(f"\t{IDS['target']} /* TheButton */ = {{")
add("\t\tisa = PBXNativeTarget;")
add(f"\t\tbuildConfigurationList = {IDS['target_config_list']} /* Build configuration list for PBXNativeTarget \"TheButton\" */;")
add("\t\tbuildPhases = (")
add(f"\t\t\t{IDS['sources_phase']} /* Sources */,")
add(f"\t\t\t{IDS['frameworks_phase']} /* Frameworks */,")
add(f"\t\t\t{IDS['resources_phase']} /* Resources */,")
add("\t\t);")
add("\t\tbuildRules = (")
add("\t\t);")
add("\t\tdependencies = (")
add("\t\t);")
add("\t\tname = TheButton;")
add("\t\tproductName = TheButton;")
add(f"\t\tproductReference = {IDS['product_ref']} /* TheButton.app */;")
add("\t\tproductType = \"com.apple.product-type.application\";")
add("\t};")
add("/* End PBXNativeTarget section */")

# PBXProject
add("\n/* Begin PBXProject section */")
add(f"\t{IDS['project']} /* Project object */ = {{")
add("\t\tisa = PBXProject;")
add("\t\tattributes = {")
add("\t\t\tBuildIndependentTargetsInParallel = 1;")
add("\t\t\tLastSwiftUpdateCheck = 1600;")
add("\t\t\tLastUpgradeCheck = 1600;")
add("\t\t\tTargetAttributes = {")
add(f"\t\t\t\t{IDS['target']} = {{")
add("\t\t\t\t\tCreatedOnToolsVersion = 16.0;")
add("\t\t\t\t};")
add("\t\t\t};")
add("\t\t};")
add(f"\t\tbuildConfigurationList = {IDS['proj_config_list']} /* Build configuration list for PBXProject \"TheButton\" */;")
add("\t\tcompatibilityVersion = \"Xcode 14.0\";")
add("\t\tdevelopmentRegion = en;")
add("\t\thasScannedForEncodings = 0;")
add("\t\tknownRegions = (")
add("\t\t\ten,")
add("\t\t\tBase,")
add("\t\t);")
add(f"\t\tmainGroup = {IDS['main_group']};")
add(f"\t\tproductRefGroup = {IDS['products_group']} /* Products */;")
add("\t\tprojectDirPath = \"\";")
add("\t\tprojectRoot = \"\";")
add("\t\ttargets = (")
add(f"\t\t\t{IDS['target']} /* TheButton */,")
add("\t\t);")
add("\t};")
add("/* End PBXProject section */")

# PBXResourcesBuildPhase
add("\n/* Begin PBXResourcesBuildPhase section */")
add(f"\t{IDS['resources_phase']} /* Resources */ = {{")
add("\t\tisa = PBXResourcesBuildPhase;")
add("\t\tbuildActionMask = 2147483647;")
add("\t\tfiles = (")
add(f"\t\t\t{IDS['assets_build']} /* Assets.xcassets in Resources */,")
add("\t\t);")
add("\t\trunOnlyForDeploymentPostprocessing = 0;")
add("\t};")
add("/* End PBXResourcesBuildPhase section */")

# PBXSourcesBuildPhase
add("\n/* Begin PBXSourcesBuildPhase section */")
add(f"\t{IDS['sources_phase']} /* Sources */ = {{")
add("\t\tisa = PBXSourcesBuildPhase;")
add("\t\tbuildActionMask = 2147483647;")
add("\t\tfiles = (")
for sf in swift_files:
    add(f"\t\t\t{build_file_ids[sf]} /* {os.path.basename(sf)} in Sources */,")
add("\t\t);")
add("\t\trunOnlyForDeploymentPostprocessing = 0;")
add("\t};")
add("/* End PBXSourcesBuildPhase section */")

# XCBuildConfiguration
add("\n/* Begin XCBuildConfiguration section */")
add(f"\t{IDS['debug_proj']} /* Debug */ = {{")
add("\t\tisa = XCBuildConfiguration;")
add("\t\tbuildSettings = {")
add("\t\t\tALWAYS_SEARCH_USER_PATHS = NO;")
add("\t\t\tCLANG_ENABLE_MODULES = YES;")
add("\t\t\tCOPY_PHASE_STRIP = NO;")
add("\t\t\tDEBUG_INFORMATION_FORMAT = dwarf;")
add("\t\t\tENABLE_TESTABILITY = YES;")
add("\t\t\tGCC_OPTIMIZATION_LEVEL = 0;")
add("\t\t\tIPHONEOS_DEPLOYMENT_TARGET = 18.0;")
add("\t\t\tMTL_ENABLE_DEBUG_INFO = INCLUDE_SOURCE;")
add("\t\t\tONLY_ACTIVE_ARCH = YES;")
add("\t\t\tSDKROOT = iphoneos;")
add("\t\t\tSWIFT_ACTIVE_COMPILATION_CONDITIONS = \"DEBUG $(inherited)\";")
add("\t\t\tSWIFT_VERSION = 5.0;")
add("\t\t};")
add("\t\tname = Debug;")
add("\t};")

add(f"\t{IDS['release_proj']} /* Release */ = {{")
add("\t\tisa = XCBuildConfiguration;")
add("\t\tbuildSettings = {")
add("\t\t\tALWAYS_SEARCH_USER_PATHS = NO;")
add("\t\t\tCLANG_ENABLE_MODULES = YES;")
add("\t\t\tCOPY_PHASE_STRIP = NO;")
add("\t\t\tDEBUG_INFORMATION_FORMAT = \"dwarf-with-dsym\";")
add("\t\t\tENABLE_NS_ASSERTIONS = NO;")
add("\t\t\tIPHONEOS_DEPLOYMENT_TARGET = 18.0;")
add("\t\t\tMTL_ENABLE_DEBUG_INFO = NO;")
add("\t\t\tSDKROOT = iphoneos;")
add("\t\t\tSWIFT_COMPILATION_MODE = wholemodule;")
add("\t\t\tSWIFT_OPTIMIZATION_LEVEL = \"-O\";")
add("\t\t\tSWIFT_VERSION = 5.0;")
add("\t\t};")
add("\t\tname = Release;")
add("\t};")

for cfg_id, name in [(IDS["debug_target"], "Debug"), (IDS["release_target"], "Release")]:
    add(f"\t{cfg_id} /* {name} */ = {{")
    add("\t\tisa = XCBuildConfiguration;")
    add("\t\tbuildSettings = {")
    add("\t\t\tASSETCATALOG_COMPILER_APPICON_NAME = AppIcon;")
    add("\t\t\tASSETCATALOG_COMPILER_GLOBAL_ACCENT_COLOR_NAME = AccentColor;")
    add("\t\t\tCODE_SIGN_STYLE = Automatic;")
    add("\t\t\tCURRENT_PROJECT_VERSION = 1;")
    add("\t\t\tENABLE_PREVIEWS = YES;")
    add("\t\t\tGENERATE_INFOPLIST_FILE = NO;")
    add("\t\t\tINFOPLIST_FILE = TheButton/Info.plist;")
    add("\t\t\tLD_RUNPATH_SEARCH_PATHS = (")
    add("\t\t\t\t\"$(inherited)\",")
    add("\t\t\t\t\"@executable_path/Frameworks\",")
    add("\t\t\t);")
    add("\t\t\tMARKETING_VERSION = 1.0;")
    add("\t\t\tPRODUCT_BUNDLE_IDENTIFIER = com.thebutton.app;")
    add("\t\t\tPRODUCT_NAME = \"$(TARGET_NAME)\";")
    add("\t\t\tSWIFT_EMIT_LOC_STRINGS = YES;")
    add("\t\t\tSWIFT_VERSION = 5.0;")
    add("\t\t\tTARGETED_DEVICE_FAMILY = \"1,2\";")
    add("\t\t};")
    add(f"\t\tname = {name};")
    add("\t};")
add("/* End XCBuildConfiguration section */")

# XCConfigurationList
add("\n/* Begin XCConfigurationList section */")
add(f"\t{IDS['proj_config_list']} /* Build configuration list for PBXProject \"TheButton\" */ = {{")
add("\t\tisa = XCConfigurationList;")
add("\t\tbuildConfigurations = (")
add(f"\t\t\t{IDS['debug_proj']} /* Debug */,")
add(f"\t\t\t{IDS['release_proj']} /* Release */,")
add("\t\t);")
add("\t\tdefaultConfigurationIsVisible = 0;")
add("\t\tdefaultConfigurationName = Release;")
add("\t};")
add(f"\t{IDS['target_config_list']} /* Build configuration list for PBXNativeTarget \"TheButton\" */ = {{")
add("\t\tisa = XCConfigurationList;")
add("\t\tbuildConfigurations = (")
add(f"\t\t\t{IDS['debug_target']} /* Debug */,")
add(f"\t\t\t{IDS['release_target']} /* Release */,")
add("\t\t);")
add("\t\tdefaultConfigurationIsVisible = 0;")
add("\t\tdefaultConfigurationName = Release;")
add("\t};")
add("/* End XCConfigurationList section */")

pbxproj = "// !$*UTF8*$!\n{\n"
pbxproj += "\tarchiveVersion = 1;\n\tclasses = {\n\t};\n\tobjectVersion = 56;\n\tobjects = {\n\n"
pbxproj += "\n".join(lines)
pbxproj += f"\n\t}};\n\trootObject = {IDS['project']} /* Project object */;\n}}\n"

out_path = os.path.join(PROJECT_DIR, "TheButton.xcodeproj", "project.pbxproj")
with open(out_path, "w", encoding="utf-8") as f:
    f.write(pbxproj)

# Validate no leading-zero IDs
import re
bad = [m.group(0) for m in re.finditer(r"(?m)^\t(0[0-9A-F]+) ", pbxproj)]
print(f"Written: {out_path}")
print(f"Swift files: {len(swift_files)}")
print(f"IDs starting with 0: {len(bad)}")
if bad:
    print("BAD:", bad[:5])
    raise SystemExit(1)
print("All IDs safe for OpenStep parser")

# Write scheme with correct target ID
scheme_path = os.path.join(PROJECT_DIR, "TheButton.xcodeproj", "xcshareddata", "xcschemes", "TheButton.xcscheme")
os.makedirs(os.path.dirname(scheme_path), exist_ok=True)
scheme = f'''<?xml version="1.0" encoding="UTF-8"?>
<Scheme LastUpgradeVersion="1600" version="1.7">
   <BuildAction parallelizeBuildables="YES" buildImplicitDependencies="YES">
      <BuildActionEntries>
         <BuildActionEntry buildForTesting="YES" buildForRunning="YES" buildForProfiling="YES" buildForArchiving="YES" buildForAnalyzing="YES">
            <BuildableReference BuildableIdentifier="primary" BlueprintIdentifier="{IDS['target']}" BuildableName="TheButton.app" BlueprintName="TheButton" ReferencedContainer="container:TheButton.xcodeproj"/>
         </BuildActionEntry>
      </BuildActionEntries>
   </BuildAction>
   <LaunchAction buildConfiguration="Debug" selectedDebuggerIdentifier="Xcode.DebuggerFoundation.Debugger.LLDB" selectedLauncherIdentifier="Xcode.DebuggerFoundation.Launcher.LLDB" launchStyle="0" useCustomWorkingDirectory="NO" ignoresPersistentStateOnLaunch="NO" debugDocumentVersioning="YES" debugServiceExtension="internal" allowLocationSimulation="YES">
      <BuildableProductRunnable runnableDebuggingMode="0">
         <BuildableReference BuildableIdentifier="primary" BlueprintIdentifier="{IDS['target']}" BuildableName="TheButton.app" BlueprintName="TheButton" ReferencedContainer="container:TheButton.xcodeproj"/>
      </BuildableProductRunnable>
   </LaunchAction>
</Scheme>
'''
with open(scheme_path, "w") as f:
    f.write(scheme)
print(f"Scheme updated: {scheme_path}")
