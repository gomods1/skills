# [managed] BepInEx, Harmony (base §7.1, §9.1)

Part of **game-mod-architecture**. Numbers are sections of the base playbook (map in game-mod-core); "rule N" is a core rule.

## 7.1 [managed] BepInEx / Harmony

`csproj` essentials (BepInEx 5 / Unity Mono):

```xml
<PropertyGroup>
  <TargetFramework>netstandard2.0</TargetFramework>  <!-- or net35/net46 for old Unity; match the game's Mono profile -->
  <LangVersion>8.0</LangVersion>
  <GamePath Condition="'$(GAME_PATH)' != ''">$(GAME_PATH)</GamePath>
  <GamePath Condition="'$(GamePath)' == ''">DEFAULT INSTALL PATH</GamePath>
</PropertyGroup>

<!-- Reference from the game folder; never copy these to output -->
<Reference Include="BepInEx"><HintPath>$(GamePath)\BepInEx\core\BepInEx.dll</HintPath><Private>false</Private></Reference>
<Reference Include="0Harmony"><HintPath>$(GamePath)\BepInEx\core\0Harmony.dll</HintPath><Private>false</Private></Reference>
<!-- plus the engine modules in use and the game assembly -->

<!-- Deploy on build so the test loop is: build, launch -->
<Target Name="CopyToPlugins" AfterTargets="Build">
  <Copy SourceFiles="$(OutputPath)$(AssemblyName).dll" DestinationFolder="$(GamePath)\BepInEx\plugins\" />
  <Copy SourceFiles="PATH\TO\prism.dll" DestinationFolder="$(GamePath)\BepInEx\plugins\" />
</Target>
```

Host your per-frame code on persistent (`DontDestroyOnLoad`) GameObjects. Even though you reference the game assembly, do most game access through **cached reflection** and patch by name (9.1). Game updates rename and move things. Reflection degrades to a logged warning; a hard compile-time reference degrades to a plugin that fails to load at all.

## 9.1 [managed] Harmony, manual patching by name

No `[HarmonyPatch]` attributes. One static class per target with a `TryPatch(Harmony)` that can fail without taking the plugin down:

```csharp
public static class SomeScreenPatch
{
    public static void TryPatch(Harmony harmony)
    {
        try
        {
            var type = AccessTools.TypeByName("SomeScreen");            // verified in game/
            var method = type != null ? AccessTools.Method(type, "Initialize") : null;
            if (method == null)
            {
                Plugin.LogWarning("SomeScreen.Initialize not found - screen will not be announced");
                return;
            }
            harmony.Patch(method, postfix: new HarmonyMethod(typeof(SomeScreenPatch).GetMethod(nameof(Postfix))));
            Plugin.LogInfo("Patched SomeScreen.Initialize");
        }
        catch (Exception ex) { Plugin.LogError($"Failed to patch SomeScreen: {ex.Message}"); }
    }

    public static void Postfix(object __instance)
    {
        try
        {
            ScreenStateTracker.SetScreen(GameScreen.Some);
            // read orientation info from __instance / managers, then Speak(..., false)
        }
        catch (Exception ex) { Plugin.LogError($"Error in SomeScreen patch: {ex.Message}"); }
    }
}
```

Use positional args (`__0`, `__1`), `__instance`, `__result`, and `__state` to pass data from prefix to postfix. `AccessTools.Method(type, name)` throws on ambiguous overloads; pass parameter types. Cache every `MethodInfo`/`FieldInfo`; uncached reflection in a per-frame path causes visible stutter.
