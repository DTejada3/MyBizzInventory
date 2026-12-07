// Build config for the Tailwind CSS that is inlined in ../index.html (<style id="tw">).
// Run build.ps1 after adding or changing Tailwind classes in index.html.

// The shades the screens use come from CSS variables (see THEMES in index.html), so one class on <html> switches
// between Classic and Modern Royal Glow. Invoices use plain CSS and stay white in both.
var v = function (name) { return 'rgb(var(--c-' + name + ') / <alpha-value>)'; };
var fam = function (f, shades) { var o = {}; shades.forEach(function (s) { o[s] = v(f + '-' + s); }); return o; };
var tints = [50, 100, 200, 700, 800, 900];

module.exports = {
  content: { relative: true, files: ['../index.html'] },
  theme: {
    extend: {
      colors: {
        brand: fam('brand', [50, 100, 200, 500, 600, 700, 800, 900]), ink: v('ink'),
        slate: fam('slate', [50, 100, 200, 300, 400, 500, 600, 700, 900]),
        rose: fam('rose', tints), amber: fam('amber', tints), emerald: fam('emerald', tints), green: fam('green', tints), sky: fam('sky', tints),
        violet: fam('violet', [50, 800])
      },
      fontFamily: { sans: ['Inter', 'system-ui', 'Segoe UI', 'Arial', 'sans-serif'] }
    }
  }
};
