// Tailwind, then vendor prefixes (as the Play CDN added them), for the CSS inlined in ../index.html.
// build.ps1 installs these packages in a temp folder and points NODE_PATH at it.
module.exports = {
  plugins: [require('tailwindcss')({ config: __dirname + '/tailwind.config.js' }), require('autoprefixer')]
};
