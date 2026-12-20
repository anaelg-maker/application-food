import type { NextConfig } from "next";

const nextConfig: NextConfig = {
  // Photos de recettes envoyées à l'IA (réduites dans le navigateur avant l'envoi).
  experimental: { serverActions: { bodySizeLimit: "4mb" } },
  turbopack: {
    rules: {
      "*.css": {
        loaders: ["@tailwindcss/turbopack"],
        as: "*.css",
      },
    },
  },
};

export default nextConfig;
