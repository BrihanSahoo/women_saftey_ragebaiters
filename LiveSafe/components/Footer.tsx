"use client";

export function CTASection() {
  return (
    <section className="py-20 px-6" id="experience">
      <div className="max-w-6xl mx-auto">
        <div className="bg-gradient-to-r from-[#EE0979] to-[#ff6a00] rounded-3xl px-8 py-16 md:py-20 text-center relative overflow-hidden">

          <div className="absolute inset-0 bg-gradient-to-br from-white/10 to-transparent pointer-events-none" />
          <div className="absolute -top-16 -right-16 w-64 h-64 bg-white/20 rounded-full blur-3xl" />
          <div className="absolute -bottom-16 -left-16 w-64 h-64 bg-orange-300/20 rounded-full blur-3xl" />

          <div className="relative">
            <h2 className="text-4xl md:text-5xl lg:text-6xl font-unbounded font-bold text-white mb-6 leading-tight tracking-tight">
              Ready to feel safer
              <br />
              everywhere?
            </h2>
            <p className="text-white/80 text-base md:text-lg leading-relaxed max-w-md mx-auto mb-10 font-poppins">
              Download the LiveSafe app today and join thousands of users who have
              chosen a safer way to navigate their world.
            </p>

            <div className="flex items-center justify-center gap-4 flex-wrap">

              <button className="flex items-center gap-2.5 bg-white/10 backdrop-blur-md border border-white/20 hover:bg-white/20 text-white text-sm font-semibold px-6 py-3 rounded-xl transition-all duration-300 hover:scale-105">
                <svg width="18" height="18" viewBox="0 0 24 24" fill="white">
                  <path d="M18.71 19.5c-.83 1.24-1.71 2.45-3.05 2.47-1.34.03-1.77-.79-3.29-.79-1.53 0-2 .77-3.27.82-1.31.05-2.3-1.32-3.14-2.53C4.25 17 2.94 12.45 4.7 9.39c.87-1.52 2.43-2.48 4.12-2.51 1.28-.02 2.5.87 3.29.87.78 0 2.26-1.07 3.8-.91.65.03 2.47.26 3.64 1.98-.09.06-2.17 1.28-2.15 3.81.03 3.02 2.65 4.03 2.68 4.04-.03.07-.42 1.44-1.38 2.83M13 3.5c.73-.83 1.94-1.46 2.94-1.5.13 1.17-.34 2.35-1.04 3.19-.69.85-1.83 1.51-2.95 1.42-.15-1.15.41-2.35 1.05-3.11z" />
                </svg>
                App Store
              </button>
              <button className="flex items-center gap-2.5 bg-white/10 backdrop-blur-md border border-white/20 hover:bg-white/20 text-white text-sm font-semibold px-6 py-3 rounded-xl transition-all duration-300 hover:scale-105">
                <svg width="18" height="18" viewBox="0 0 24 24" fill="white">
                  <path d="M3.18 23.76c.28.15.62.18.98.06l13.12-7.57-2.84-2.85-11.26 10.36zM20.51 10.52L17.1 8.57l-3.15 3.16 3.15 3.14 3.44-1.99c.98-.57.98-1.79-.03-2.36zM2.01 1.28C1.96 1.48 1.94 1.7 1.94 1.94v20.12c0 .24.02.46.07.65l.11.11 11.26-11.26v-.26L2.12 1.17l-.11.11zM13.3 12.56l2.83-2.84L3.01.17C2.64.04 2.3.07 2.01.23l11.29 12.33z" />
                </svg>
                Google Play
              </button>

            </div>
          </div>
        </div>
      </div>
    </section>
  );
}

export function Footer() {
  return (
    <footer className="border-t border-white/10 py-8 px-6 bg-black/20 backdrop-blur-sm">
      <div className="max-w-6xl mx-auto flex flex-col md:flex-row items-center justify-between gap-5">

        <div className="flex items-center gap-2">
          <div className="w-6 h-6 rounded-md bg-gradient-to-br from-pink-500 to-orange-500 flex items-center justify-center">
            <svg width="12" height="12" viewBox="0 0 24 24" fill="white">
              <path d="M12 2C8.13 2 5 5.13 5 9c0 5.25 7 13 7 13s7-7.75 7-13c0-3.87-3.13-7-7-7zm0 9.5c-1.38 0-2.5-1.12-2.5-2.5s1.12-2.5 2.5-2.5 2.5 1.12 2.5 2.5-1.12 2.5-2.5 2.5z" />
            </svg>
          </div>
          <span className="text-white font-bold text-sm font-unbounded">
            LiveSafe
          </span>
        </div>

        <div className="flex items-center gap-6">
          {["Privacy Policy", "Terms of Service", "Trust Center"].map((link) => (
            <a
              key={link}
              href="#"
              className="text-white/60 hover:text-white text-sm transition-colors duration-200"
            >
              {link}
            </a>
          ))}
        </div>

        <p className="text-white/40 text-sm">
          © 2024 LiveSafe Inc. Mobile Only Platform.
        </p>

      </div>
    </footer>
  );
}