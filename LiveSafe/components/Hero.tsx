"use client";

export default function HeroSection() {
  return (
    <section className="relative min-h-screen overflow-hidden flex items-center pt-10" id="hero">
      <div className="absolute inset-0 pointer-events-none">
        <div className="absolute top-1/4 left-1/3 w-96 h-96 bg-purple-600/20 rounded-full blur-3xl" />
        <div className="absolute bottom-1/4 right-1/4 w-72 h-72 bg-pink-500/10 rounded-full blur-3xl" />
        <div className="absolute top-1/2 left-1/2 -translate-x-1/2 -translate-y-1/2 w-[600px] h-[600px] bg-purple-900/20 rounded-full blur-3xl" />
      </div>

      <div className="relative max-w-6xl mx-auto px-6 w-full grid grid-cols-1 md:grid-cols-2 gap-12 items-center py-20">
        <div className="flex flex-col gap-6">
            <div className="inline-flex items-center gap-3 bg-white/10 backdrop-blur-md border border-white/40 rounded-full px-4 py-2 w-fit">
            <div className="w-2 h-2 rounded-full bg-pink-400 animate-pulse" />
            <span className="text-white/90 text-sm md:text-base font-unbounded tracking-[0.15em] uppercase">
                Mobile First Experience
            </span>
            </div>

            <div>
            <h1 className="text-8xl md:text-7xl font-unbounded text-white leading-[1.05] tracking-tight">
                Your Personal
                <br />
                Safety,
            </h1>

            <h1 className="text-7xl md:text-8xl italic font-unbounded font-bold bg-gradient-to-r from-[#ff9ecb] via-[#ff5fa2] to-[#ffb347] bg-clip-text text-transparent leading-[1.15] tracking-tight mt-2 w-fit">
            Reimagined.
            </h1>
            </div>
          <p className="text-[#FFE4F0] text-sm font-poppins leading-relaxed max-w-md">
          Navigate your city with confidence, not just speed. Unlike traditional maps that optimize only for distance, our app prioritizes your security by analyzing real-time crowd density, street lighting, and commercial activity to identify the safest path. Powered by community-driven data and an integrated 'Safe Haven' network of 24/7 refuge points, we transform reactive safety into proactive prevention—ensuring every journey is informed, connected, and secure.
          </p>
          <div className="flex items-center gap-3 flex-wrap">
            <button className="flex items-center gap-2 bg-pink-500 hover:bg-pink-600 text-white text-sm font-semibold px-5 py-2.5 rounded-lg transition-all duration-200 hover:scale-[1.02]">
              <svg width="14" height="14" viewBox="0 0 24 24" fill="white">
                <path d="M18.71 19.5c-.83 1.24-1.71 2.45-3.05 2.47-1.34.03-1.77-.79-3.29-.79-1.53 0-2 .77-3.27.82-1.31.05-2.3-1.32-3.14-2.53C4.25 17 2.94 12.45 4.7 9.39c.87-1.52 2.43-2.48 4.12-2.51 1.28-.02 2.5.87 3.29.87.78 0 2.26-1.07 3.8-.91.65.03 2.47.26 3.64 1.98-.09.06-2.17 1.28-2.15 3.81.03 3.02 2.65 4.03 2.68 4.04-.03.07-.42 1.44-1.38 2.83M13 3.5c.73-.83 1.94-1.46 2.94-1.5.13 1.17-.34 2.35-1.04 3.19-.69.85-1.83 1.51-2.95 1.42-.15-1.15.41-2.35 1.05-3.11z" />
              </svg>
              Redirect to App Store
            </button>
            <button className="flex items-center gap-2 bg-white/20 backdrop-blur-md text-white border border-white/30 px-6 py-1.5 rounded-xl">
              Learn More
            </button>
          </div>
        </div>
        <div className="flex justify-center md:justify-end">
          <div className="relative">
            <div className="absolute inset-0 bg-yellow-400/30 rounded-3xl blur-3xl scale-96" />
            <div className="relative w-72 md:w-84 bg-[#1a1a2e] rounded-[2.5rem] border border-white/10 shadow-2xl overflow-hidden">
              <div className="bg-[#111827] px-4 pt-3 pb-1 flex items-center justify-between">
                <span className="text-white text-[10px] font-semibold">9:41</span>
                <div className="w-16 h-4 bg-black rounded-full" />
                <div className="flex gap-1 items-center">
                  <div className="w-3 h-2 bg-white/60 rounded-sm" />
                  <div className="w-1 h-1 rounded-full bg-white/60" />
                </div>
              </div>
              <div className="relative bg-gradient-to-br from-yellow-300 via-yellow-400 to-yellow-500 h-120">
                <svg className="absolute inset-0 w-full h-full opacity-20" viewBox="0 0 200 280">
                  <defs>
                    <pattern id="grid" width="20" height="20" patternUnits="userSpaceOnUse">
                      <path d="M 20 0 L 0 0 0 20" fill="none" stroke="#000" strokeWidth="0.5" />
                    </pattern>
                  </defs>
                  <rect width="200" height="280" fill="url(#grid)" />
                </svg>
                <svg className="absolute inset-0 w-full h-full" viewBox="0 0 200 280">
                  <path d="M 40 0 L 40 280" stroke="white" strokeWidth="6" opacity="0.7" />
                  <path d="M 100 0 L 100 280" stroke="white" strokeWidth="4" opacity="0.5" />
                  <path d="M 0 100 L 200 100" stroke="white" strokeWidth="6" opacity="0.7" />
                  <path d="M 0 180 L 200 180" stroke="white" strokeWidth="4" opacity="0.5" />
                  <path d="M 140 0 L 140 280" stroke="white" strokeWidth="3" opacity="0.4" />
                  <path d="M 0 50 L 200 50" stroke="white" strokeWidth="2" opacity="0.3" />
                  <path
                    d="M 80 60 Q 100 80 100 100 Q 100 140 120 160"
                    stroke="#ef4444"
                    strokeWidth="3"
                    fill="none"
                    strokeLinecap="round"
                    strokeDasharray="6,3"
                  />
                </svg>
                <div className="absolute top-12 left-[38%] -translate-x-1/2">
                  <div className="w-6 h-6 bg-blue-500 rounded-full border-2 border-white shadow-lg flex items-center justify-center">
                    <div className="w-2 h-2 bg-white rounded-full" />
                  </div>
                </div>
                <div className="absolute top-[55%] left-[60%] -translate-x-1/2">
                  <svg width="20" height="28" viewBox="0 0 24 32">
                    <path d="M12 0C7.58 0 4 3.58 4 8c0 5.5 8 16 8 16s8-10.5 8-16c0-4.42-3.58-8-8-8z" fill="#ec4899" />
                    <circle cx="12" cy="8" r="3" fill="white" />
                  </svg>
                </div>
                <div className="absolute bottom-3 left-3 right-3 bg-white/90 backdrop-blur-sm rounded-xl p-2.5 shadow-lg">
                  <div className="flex items-center justify-between">
                    <div>
                      <p className="text-[9px] text-gray-500 font-medium uppercase tracking-wide">Safety Score</p>
                      <p className="text-sm font-bold text-gray-800">8.4 / 10</p>
                    </div>
                    <div className="flex gap-1">
                      {[1, 2, 3, 4].map((i) => (
                        <div
                          key={i}
                          className={`w-1.5 h-5 rounded-full ${i <= 3 ? "bg-green-400" : "bg-gray-200"}`}
                        />
                      ))}
                    </div>
                  </div>
                </div>
              </div>
              <div className="bg-[#0f0f1a] px-4 py-3 flex justify-around items-center">
                {[
                  <path key="home" d="M10 20v-6h4v6h5v-8h3L12 3 2 12h3v8z" />,
                  <path key="search" d="M15.5 14h-.79l-.28-.27A6.471 6.471 0 0 0 16 9.5 6.5 6.5 0 1 0 9.5 16c1.61 0 3.09-.59 4.23-1.57l.27.28v.79l5 4.99L20.49 19l-4.99-5zm-6 0C7.01 14 5 11.99 5 9.5S7.01 5 9.5 5 14 7.01 14 9.5 11.99 14 9.5 14z" />,
                  <path key="bell" d="M12 22c1.1 0 2-.9 2-2h-4c0 1.1.9 2 2 2zm6-6v-5c0-3.07-1.64-5.64-4.5-6.32V4c0-.83-.67-1.5-1.5-1.5s-1.5.67-1.5 1.5v.68C7.63 5.36 6 7.92 6 11v5l-2 2v1h16v-1l-2-2z" />,
                ].map((pathEl, i) => (
                  <button key={i} className={i === 0 ? "text-pink-500" : "text-gray-600"}>
                    <svg width="18" height="18" viewBox="0 0 24 24" fill="currentColor">
                      {pathEl}
                    </svg>
                  </button>
                ))}
              </div>
            </div>
          </div>
        </div>
      </div>
      <div className="absolute bottom-0 left-0 right-0 h-24 bg-gradient-to-t from-[#13102a] to-transparent pointer-events-none" />
    </section>
  );
}