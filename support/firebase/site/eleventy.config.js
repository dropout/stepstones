// Builds the static legal and support pages into ../public for Firebase Hosting.
const repo = "../../..";

export default function (eleventyConfig) {
  eleventyConfig.addPassthroughCopy("style.css");
  // Reuse the app's own fonts and icon so the site can't drift from the app; self-hosted to avoid third-party font requests.
  eleventyConfig.addPassthroughCopy({
    [`${repo}/packages/assets/fonts/Bitter/Bitter-VariableFont_wght.ttf`]: "fonts/Bitter.ttf",
    [`${repo}/packages/assets/fonts/Open_Sans/OpenSans-VariableFont_wdth_wght.ttf`]: "fonts/OpenSans.ttf",
    [`${repo}/apps/mobile_app/ios/Runner/Assets.xcassets/AppIcon.appiconset/Icon-App-60x60@3x.png`]: "icon.png",
  });
  eleventyConfig.ignores.add("README.md");
  eleventyConfig.addFilter("longDate", (d) =>
    new Date(d).toLocaleDateString("en-GB", {day: "numeric", month: "long", year: "numeric", timeZone: "UTC"}));
  eleventyConfig.addFilter("isoDate", (d) => new Date(d).toISOString().slice(0, 10));
}

export const config = {
  dir: {input: ".", output: "../public"},
  markdownTemplateEngine: false,
};
