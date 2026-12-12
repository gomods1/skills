# [managed] Prism P/Invoke layer (base §8.2)

Part of **game-mod-speech**. Numbers are sections of the base playbook (map in game-mod-core); "rule N" is a core rule.

## 8.2 [managed] P/Invoke layer

There is no C# binding. Marshal C `bool` as `UnmanagedType.I1` (the default P/Invoke `bool` is a 4-byte Win32 `BOOL` and will misbehave).

```csharp
internal static class PrismNative
{
    private const string Dll = "prism";

    [DllImport("kernel32", CharSet = CharSet.Unicode, SetLastError = true)]
    internal static extern IntPtr LoadLibrary(string path);

    [DllImport(Dll, CallingConvention = CallingConvention.Cdecl)] internal static extern IntPtr prism_init(IntPtr cfg);
    [DllImport(Dll, CallingConvention = CallingConvention.Cdecl)] internal static extern void prism_shutdown(IntPtr ctx);
    [DllImport(Dll, CallingConvention = CallingConvention.Cdecl)] internal static extern IntPtr prism_registry_create_best(IntPtr ctx);
    [DllImport(Dll, CallingConvention = CallingConvention.Cdecl)] internal static extern void prism_backend_free(IntPtr backend);
    [DllImport(Dll, CallingConvention = CallingConvention.Cdecl)] internal static extern IntPtr prism_backend_name(IntPtr backend);
    [DllImport(Dll, CallingConvention = CallingConvention.Cdecl)] internal static extern ulong prism_backend_get_features(IntPtr backend);
    [DllImport(Dll, CallingConvention = CallingConvention.Cdecl)] internal static extern int prism_backend_speak(IntPtr backend, byte[] utf8, [MarshalAs(UnmanagedType.I1)] bool interrupt);
    [DllImport(Dll, CallingConvention = CallingConvention.Cdecl)] internal static extern int prism_backend_output(IntPtr backend, byte[] utf8, [MarshalAs(UnmanagedType.I1)] bool interrupt);
    [DllImport(Dll, CallingConvention = CallingConvention.Cdecl)] internal static extern int prism_backend_braille(IntPtr backend, byte[] utf8);
    [DllImport(Dll, CallingConvention = CallingConvention.Cdecl)] internal static extern int prism_backend_stop(IntPtr backend);
    [DllImport(Dll, CallingConvention = CallingConvention.Cdecl)] internal static extern IntPtr prism_error_string(int error);

    // Old Unity Mono runtimes do not reliably support UnmanagedType.LPUTF8Str; encode by hand.
    internal static byte[] Utf8Z(string s)
    {
        var bytes = new byte[Encoding.UTF8.GetByteCount(s) + 1];
        Encoding.UTF8.GetBytes(s, 0, s.Length, bytes, 0);
        return bytes; // last byte is already 0
    }
}
```
