const defaultTheme = require("tailwindcss/defaultTheme");
const execSync = require("child_process").execSync;
const activeAdminPath = execSync("bundle show activeadmin", {
  encoding: "utf-8",
}).trim();

module.exports = {
  content: [
    "./public/*.html",
    "./app/helpers/**/*.rb",
    "./app/javascript/**/*.js",
    "./app/views/**/*.{erb,haml,html,slim}",
    `${activeAdminPath}/vendor/javascript/flowbite.js`,
    `${activeAdminPath}/plugin.js`,
    `${activeAdminPath}/app/views/**/*.{arb,erb,html,rb}`,
    "./app/admin/**/*.{arb,erb,html,rb}",
    "./app/views/active_admin/**/*.{arb,erb,html,rb}",
    "./app/views/admin/**/*.{arb,erb,html,rb}",
    "./app/views/layouts/active_admin*.{erb,html}",
    "./app/javascript/**/*.js",
  ],
  theme: {
    extend: {
      fontFamily: {
        sans: ["Inter var", ...defaultTheme.fontFamily.sans],
      },
      colors: {
        main: "#3377FF",
        sub: "#CCDDFF",
        white: "#FFFFFF",
        black: "#1B1D1F",
        gray: {
          700: "#24282D",
          600: "#454C53",
          500: "#6C7885",
          400: "#9EA4AA",
          200: "#C9CDD2",
          100: "#E8EBED",
          50: "#F7F8F9",
        },
      },
    },
  },
  darkMode: "selector",
  plugins: [
    require("@tailwindcss/forms"),
    require("@tailwindcss/typography"),
    require("@tailwindcss/container-queries"),
    require(`${activeAdminPath}/plugin`),
  ],
};
