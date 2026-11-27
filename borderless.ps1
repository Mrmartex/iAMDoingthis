# Makes the victory window borderless and the size of its screen.
Add-Type @"
using System; using System.Runtime.InteropServices;
public class W {
 [DllImport("user32.dll")] public static extern int GetWindowLong(IntPtr h, int i);
 [DllImport("user32.dll")] public static extern int SetWindowLong(IntPtr h, int i, int v);
 [DllImport("user32.dll")] public static extern bool SetWindowPos(IntPtr h, IntPtr a, int x, int y, int cx, int cy, uint f);
 [DllImport("user32.dll")] public static extern bool ShowWindow(IntPtr h, int c);
}
"@
Add-Type -AssemblyName System.Windows.Forms
$p = Get-Process victory -ErrorAction Stop | Where-Object MainWindowHandle -ne 0 | Select-Object -First 1
$h = $p.MainWindowHandle
[W]::ShowWindow($h, 1) | Out-Null
$style = [W]::GetWindowLong($h, -16)
$style = $style -band (-bnot 0x00C00000) -band (-bnot 0x00040000) -band (-bnot 0x00800000)  # caption, thick frame, border
[W]::SetWindowLong($h, -16, $style) | Out-Null
$s = [System.Windows.Forms.Screen]::FromHandle($h).Bounds
[W]::SetWindowPos($h, [IntPtr]::Zero, $s.X, $s.Y, $s.Width, $s.Height, 0x0020 -bor 0x0040) | Out-Null
"borderless $($s.Width)x$($s.Height): $($p.MainWindowTitle)"
