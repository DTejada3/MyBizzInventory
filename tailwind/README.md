# Tailwind build

`index.html` no longer loads the Tailwind Play CDN. Its Tailwind CSS is prebuilt, minified and inlined in
`<style id="tw">`, so the page works the same on rdinventoryms.com and from Apps Script.

**After adding or changing Tailwind classes in `index.html`, rebuild**, or the new classes will have no style:

```powershell
powershell -ExecutionPolicy Bypass -File tailwind\build.ps1
```

The script needs Node.js. It installs Tailwind 3.4.17 (the version the CDN served), autoprefixer and PostCSS once in
`%TEMP%\mybizz-tailwind-tool`, builds from `input.css` with `tailwind.config.js`, and rewrites the `<style id="tw">` block.

- `tailwind.config.js`: the theme colours (CSS variables `--c-*`, switched by the Classic and Royal themes) and the font.
- `input.css`: the component classes (`.btn`, `.card`, `.input`, `.nav-btn` and so on).
- Class names must appear whole in `index.html`. Tailwind cannot see a class built from pieces, such as `'bg-' + tone`.
