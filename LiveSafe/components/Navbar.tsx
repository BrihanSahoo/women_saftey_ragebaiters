"use client";
import { useState } from "react";

export default function Navbar() {
  const [menuOpen, setMenuOpen] = useState(false);

  return (
    <nav className="fixed top-0 left-0 right-0 z-500 backdrop-blur-sm border-b border-white/5">
      <div className="max-w-6xl mx-auto px-6 h-20 flex items-center justify-between">
        <div className="flex items-center gap-2">
          <div className="w-7 h-7 rounded-md bg-gradient-to-br from-pink-500 to-pink-600 flex items-center justify-center">
            <svg width="14" height="14" viewBox="0 0 24 24" fill="white">
              <path d="M12 2C8.13 2 5 5.13 5 9c0 5.25 7 13 7 13s7-7.75 7-13c0-3.87-3.13-7-7-7zm0 9.5c-1.38 0-2.5-1.12-2.5-2.5s1.12-2.5 2.5-2.5 2.5 1.12 2.5 2.5-1.12 2.5-2.5 2.5z" />
            </svg>
          </div>
          <span className="text-white font-bold text-xl text-base tracking-tight">LiveSafe</span>
        </div>
        <div className="hidden md:flex items-center gap-3 bg-white/10 backdrop-blur-md border border-white/20 rounded-full px-4 py-2">
        {[{ name: "Mission", id: "mission" },
  { name: "How it Works", id: "how" },
  { name: "Methodology", id: "method" },
  { name: "Experience it", id: "experience" }
].map((link) => (
            <a
            key={link.name}
            href={`#${link.id}`}
            className="px-4 py-2 text-white/80 hover:text-white text-sm font-medium rounded-full hover:bg-pink-600 transition-all duration-300"
            >
            {link.name}
            </a>
        ))}
        </div>
        <div className="hidden md:block">
          <button className="bg-pink-500 hover:bg-pink-600 text-white text-sm font-semibold px-4 py-2 rounded-lg transition-colors duration-200">
            Download App
          </button>
        </div>
        <button
          className="md:hidden text-white"
          onClick={() => setMenuOpen(!menuOpen)}
          aria-label="Toggle menu"
        >
          <svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2">
            {menuOpen ? (
              <path strokeLinecap="round" strokeLinejoin="round" d="M6 18L18 6M6 6l12 12" />
            ) : (
              <>
                <line x1="3" y1="6" x2="21" y2="6" />
                <line x1="3" y1="12" x2="21" y2="12" />
                <line x1="3" y1="18" x2="21" y2="18" />
              </>
            )}
          </svg>
        </button>
      </div>
      {menuOpen && (
        <div className="md:hidden bg-[#1a1033] border-t border-white/5 px-6 py-4 flex flex-col gap-4">
          {["Mission", "How it Works", "Methodology"].map((link) => (
            <a key={link} href="#" className="text-gray-300 hover:text-white text-sm font-medium">
              {link}
            </a>
          ))}
          <button className="bg-pink-500 hover:bg-pink-600 text-white text-md font-poppins px-4 py-3 rounded-lg w-full mt-3">
            Download App
          </button>
        </div>
      )}
    </nav>
  );
}