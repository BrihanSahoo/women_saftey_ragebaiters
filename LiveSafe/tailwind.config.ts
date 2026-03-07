import type { Config } from "tailwindcss"

const config: Config = {
  content: [
    "./app/**/*.{js,ts,jsx,tsx}",
    "./components/**/*.{js,ts,jsx,tsx}",
  ],
  theme: {
    extend: {
      fontFamily: {
        bounded: ["Bounded", "sans-serif"],
        unbounded: ["Unbounded", "sans-serif"],
        poppins: ["var(--font-poppins)"],
      },
    },
  },
  plugins: [],
}

export default config