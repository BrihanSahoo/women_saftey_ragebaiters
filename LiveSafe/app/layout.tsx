import "./globals.css"
import type { ReactNode } from "react"
import { Unbounded,Poppins} from "next/font/google";

const unbounded = Unbounded({
  subsets: ["latin"],
  weight: ["300", "400", "500", "700"],
  variable: "--font-unbounded",
});

const poppins = Poppins({
  subsets: ["latin"],
  weight: ["300", "400", "500", "600", "700"],
  variable: "--font-poppins",
});

export const metadata = {
  title: "LiveSafe",
  description: "Personal safety navigation"
}

export default function RootLayout({
  children
}: {
  children: ReactNode
}) {
  return (
    <html lang="en">
      <body className={`${unbounded.variable} ${poppins.variable}`}>
        {children}
      </body>
    </html>
  )
}