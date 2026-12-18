using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Text;
using System.Windows;
using System.Windows.Media;
using System.Windows.Media.Imaging;

public class PomeriForm
{
    public string Text; public string Base; public int Marks; public bool Exempt;
}

public static class PomeriTest
{
    // ---------- pure logic (no WPF) ----------
    public static List<PomeriForm> ReadForms(string path)
    {
        var list = new List<PomeriForm>();
        foreach (var raw in File.ReadAllLines(path, Encoding.UTF8))
        {
            if (raw.Length == 0 || raw[0] == '#') continue;
            var p = raw.Split('\t');
            var f = new PomeriForm();
            f.Text = p[0]; f.Base = p[1]; f.Marks = int.Parse(p[2], CultureInfo.InvariantCulture); f.Exempt = p[3] == "1";
            list.Add(f);
        }
        return list;
    }

    // ink = dark pixel; counts 4-connected shapes (same rule as the Linux/macOS analyser)
    public static int CountShapes(bool[] ink, int w, int h)
    {
        var seen = new bool[ink.Length]; var stack = new Stack<int>(); int n = 0;
        for (int i = 0; i < ink.Length; i++)
        {
            if (!ink[i] || seen[i]) continue;
            n++; seen[i] = true; stack.Push(i);
            while (stack.Count > 0)
            {
                int k = stack.Pop(); int x = k % w, y = k / w;
                if (x > 0) Visit(k - 1, ink, seen, stack);
                if (x < w - 1) Visit(k + 1, ink, seen, stack);
                if (y > 0) Visit(k - w, ink, seen, stack);
                if (y < h - 1) Visit(k + w, ink, seen, stack);
            }
        }
        return n;
    }
    static void Visit(int k, bool[] ink, bool[] seen, Stack<int> s)
    {
        if (ink[k] && !seen[k]) { seen[k] = true; s.Push(k); }
    }

    public static bool[] InkFromBgra(byte[] px, int w, int h)
    {
        var ink = new bool[w * h];
        for (int i = 0; i < w * h; i++)
        {
            int b = px[i * 4], g = px[i * 4 + 1], r = px[i * 4 + 2];
            ink[i] = (r + g + b) / 3 < 160;
        }
        return ink;
    }

    public static bool AnyInk(bool[] ink) { foreach (var v in ink) if (v) return true; return false; }

    // Judges one font. render(text) returns ink mask; hasChar(codepoint) checks the font's own cmap.
    public static List<string> Judge(List<PomeriForm> forms, Func<string, bool[]> render, Func<int, bool> hasChar, int w, int h)
    {
        var fails = new List<string>();
        var cache = new Dictionary<string, int>();
        foreach (var f in forms)
        {
            var problems = new List<string>();
            var ink = render(f.Text);
            if (!AnyInk(ink)) problems.Add("blank");
            for (int i = 0; i < f.Text.Length; i++)
            {
                int cp = char.ConvertToUtf32(f.Text, i);
                if (char.IsHighSurrogate(f.Text[i])) i++;
                if (!hasChar(cp)) { problems.Add("missing U+" + cp.ToString("X4") + " (would fall back to another font)"); }
            }
            if (!f.Exempt)
            {
                int n = CountShapes(ink, w, h);
                int nb;
                if (!cache.TryGetValue(f.Base, out nb)) { nb = CountShapes(render(f.Base), w, h); cache[f.Base] = nb; }
                if (n < nb + f.Marks) problems.Add("accent touches letter (" + n + "/" + (nb + f.Marks) + " shapes)");
            }
            if (problems.Count > 0) fails.Add(f.Text + ": " + string.Join(", ", problems.ToArray()));
        }
        return fails;
    }

    // ---------- WPF / DirectWrite rendering ----------
    const int W = 600, H = 480;

    static Typeface LoadTypeface(string ttf, out GlyphTypeface gt)
    {
        gt = new GlyphTypeface(new Uri(ttf));
        var en = CultureInfo.GetCultureInfo("en-us");
        string fam = gt.Win32FamilyNames[en];
        var dir = new Uri(Path.GetDirectoryName(ttf).TrimEnd('\\') + "\\");
        var family = new FontFamily(dir, "./#" + fam);
        return new Typeface(family, gt.Style, gt.Weight, gt.Stretch);
    }

    static FormattedText Fmt(string s, Typeface tf, double size)
    {
        return new FormattedText(s, CultureInfo.GetCultureInfo("en-us"), FlowDirection.LeftToRight, tf, size, Brushes.Black);
    }

    static bool[] RenderInk(string s, Typeface tf)
    {
        var ft = Fmt(s, tf, 120.0);
        var dv = new DrawingVisual();
        using (var dc = dv.RenderOpen())
        {
            dc.DrawRectangle(Brushes.White, null, new Rect(0, 0, W, H));
            dc.DrawText(ft, new Point(60, 330 - ft.Baseline));
        }
        var bmp = new RenderTargetBitmap(W, H, 96, 96, PixelFormats.Pbgra32);
        bmp.Render(dv);
        var px = new byte[W * H * 4];
        bmp.CopyPixels(px, W * 4, 0);
        return InkFromBgra(px, W, H);
    }

    static void SaveSheet(List<PomeriForm> forms, Typeface tf, string title, string png)
    {
        int cols = 20, cw = 64, ch = 84, rows = (forms.Count + cols - 1) / cols;
        int sw = cols * cw + 20, sh = rows * ch + 60;
        var dv = new DrawingVisual();
        using (var dc = dv.RenderOpen())
        {
            dc.DrawRectangle(Brushes.White, null, new Rect(0, 0, sw, sh));
            var cap = new FormattedText(title, CultureInfo.GetCultureInfo("en-us"), FlowDirection.LeftToRight, new Typeface("Segoe UI"), 16, Brushes.DimGray);
            dc.DrawText(cap, new Point(10, 10));
            for (int i = 0; i < forms.Count; i++)
            {
                var ft = Fmt(forms[i].Text, tf, 40.0);
                double x = 10 + (i % cols) * cw + (cw - ft.WidthIncludingTrailingWhitespace) / 2;
                double y = 50 + (i / cols) * ch + 58 - ft.Baseline;
                dc.DrawText(ft, new Point(x, y));
            }
        }
        var bmp = new RenderTargetBitmap(sw, sh, 96, 96, PixelFormats.Pbgra32);
        bmp.Render(dv);
        var enc = new PngBitmapEncoder();
        enc.Frames.Add(BitmapFrame.Create(bmp));
        using (var fs = File.Create(png)) enc.Save(fs);
    }

    public static string Run(string fontsDir, string formsPath, string outDir, string label)
    {
        var forms = ReadForms(formsPath);
        Directory.CreateDirectory(Path.Combine(outDir, "sheets"));
        var files = new List<string>(Directory.GetFiles(fontsDir, "*.ttf", SearchOption.AllDirectories));
        files.Sort(StringComparer.OrdinalIgnoreCase);
        var report = new StringBuilder(); var notes = new List<string>();
        int fontsOk = 0, formsOk = 0, formsAll = 0, done = 0;
        foreach (var ttf in files)
        {
            string name = Path.GetFileNameWithoutExtension(ttf);
            done++;
            List<string> fails;
            try
            {
                GlyphTypeface gt;
                var tf = LoadTypeface(ttf, out gt);
                GlyphTypeface used;
                bool found = tf.TryGetGlyphTypeface(out used);
                // The installed copy of the very same file (same file name) is the correct font.
                bool same = found && string.Equals(Path.GetFileName(used.FontUri.LocalPath), Path.GetFileName(ttf), StringComparison.OrdinalIgnoreCase);
                var en = CultureInfo.GetCultureInfo("en-us");
                if (!same)
                {
                    // Windows' modern font system (DirectWrite/WPF) groups fonts by family + weight + width + slope
                    // and reads words such as "Condensed" or "Black" in a name as width/weight. Find the font
                    // the way a font menu does: browse the families Windows offers in that folder.
                    var dirUri = new Uri(Path.GetDirectoryName(ttf).TrimEnd('\\') + "\\");
                    foreach (Typeface cand in Fonts.GetTypefaces(dirUri))
                    {
                        GlyphTypeface cg;
                        if (cand.TryGetGlyphTypeface(out cg) && string.Equals(Path.GetFileName(cg.FontUri.LocalPath), Path.GetFileName(ttf), StringComparison.OrdinalIgnoreCase))
                        {
                            string fam = "";
                            foreach (var kv in cand.FontFamily.FamilyNames) { fam = kv.Value; break; }
                            notes.Add(name + ": Windows' modern font list files it as family '" + fam + "' (" + cand.Weight + ", " + cand.Stretch + ", " + cand.Style + "); classic name '" + gt.Win32FamilyNames[en] + "' still works in Word.");
                            tf = cand; same = true; break;
                        }
                    }
                }
                if (!same)
                {
                    fails = new List<string>();
                    fails.Add(found
                        ? "asking Windows for '" + gt.Win32FamilyNames[en] + " " + gt.Win32FaceNames[en] + "' gave " + Path.GetFileName(used.FontUri.LocalPath) + " (" + used.Win32FamilyNames[en] + " " + used.Win32FaceNames[en] + ")"
                        : "Windows could not find '" + gt.Win32FamilyNames[en] + " " + gt.Win32FaceNames[en] + "' by name or in its font list");
                }
                else
                {
                    var map = gt.CharacterToGlyphMap;
                    fails = Judge(forms, delegate(string s) { return RenderInk(s, tf); }, delegate(int cp) { return map.ContainsKey(cp); }, W, H);
                    SaveSheet(forms, tf, name + "  (Windows " + Environment.OSVersion.Version + ")", Path.Combine(outDir, "sheets", name + ".png"));
                }
            }
            catch (Exception e)
            {
                fails = new List<string>(); fails.Add("could not load: " + e.Message);
            }
            int passed = forms.Count - Math.Min(fails.Count, forms.Count);
            formsAll += forms.Count; formsOk += passed;
            if (fails.Count == 0) fontsOk++;
            else
            {
                report.AppendLine("- " + name);
                foreach (var f in fails) report.AppendLine("    " + f);
            }
            Console.WriteLine(string.Format("[{0}/{1}] {2}: {3}", done, files.Count, name, fails.Count == 0 ? "OK" : "PROBLEM (" + fails.Count + ")"));
        }
        string head = string.Format("{0}: {1}/{2} fonts fully correct, {3}/{4} letter forms correct", label, fontsOk, files.Count, formsOk, formsAll);
        var tail = new StringBuilder();
        if (notes.Count > 0) { tail.AppendLine("Notes (not problems):"); foreach (var n in notes) tail.AppendLine("  " + n); }
        return head + Environment.NewLine + report.ToString() + tail.ToString();
    }
}
