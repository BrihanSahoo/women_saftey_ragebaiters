"use client";

const steps = [
  {
    number: "1",
    icon: (
      <svg width="24" height="24" viewBox="0 0 24 24" fill="currentColor">
        <path d="M17 1.01L7 1c-1.1 0-2 .9-2 2v18c0 1.1.9 2 2 2h10c1.1 0 2-.9 2-2V3c0-1.1-.9-1.99-2-1.99zM17 19H7V5h10v14z" />
      </svg>
    ),
    title: "Download & Verify",
    description:
      "Install the LiveSafe mobile app and complete our secure identity verification process.",
  },
  {
    number: "2",
    icon: (
      <svg width="24" height="24" viewBox="0 0 24 24" fill="currentColor">
        <path d="M21 3L3 10.53v.98l6.84 2.65L12.48 21h.98L21 3z" />
      </svg>
    ),
    title: "Plan Your Route",
    description:
      "Enter your destination. Our engine calculates routes based on lighting, foot traffic, and safety scores.",
  },
  {
    number: "3",
    icon: (
      <svg width="24" height="24" viewBox="0 0 24 24" fill="currentColor">
        <path d="M12 1L3 5v6c0 5.55 3.84 10.74 9 12 5.16-1.26 9-6.45 9-12V5l-9-4zm0 10.99h7c-.53 4.12-3.28 7.79-7 8.94V12H5V6.3l7-3.11v8.8z" />
      </svg>
    ),
    title: "Stay Protected",
    description:
      "AI monitors your journey in the background, offering redirection or emergency support if anomalies are detected.",
  },
];

export default function HowItWorksSection() {
  return (
    <section className="py-20 md:py-28 relative overflow-hidden" id="how">
      <div className="absolute top-1/2 left-1/2 -translate-x-1/2 -translate-y-1/2 w-[700px] h-[400px] bg-purple-600/10 rounded-full blur-3xl pointer-events-none" />
      <div className="relative max-w-6xl mx-auto px-6">
        <div className="text-center mb-16">
        <h1 className="text-5xl md:text-6xl font-unbounded font-bold mb-4">
        <span className="text-pink-300">How it </span>
        <span className="text-amber-300 text-6xl italic">Works</span>
        <span className="text-pink-300">:-</span>
        </h1>
        </div>
        <div className="grid grid-cols-1 md:grid-cols-3 gap-10 md:gap-8 relative">
          <div className="hidden md:block absolute top-10 left-[calc(16.67%+1rem)] right-[calc(16.67%+1rem)] h-px bg-gradient-to-r from-transparent via-pink-300/30 to-transparent" />
          {steps.map((step, index) => (
            <div key={index} className="flex flex-col items-center text-center gap-5">
              <div className="relative">
                <div className="w-20 h-20 rounded-full bg-pink-400/10 border border-pink-500/20 flex items-center justify-center text-pink-400 z-10 relative">
                  {step.icon}
                </div>
                <div className="absolute -top-1 -right-1 w-6 h-6 bg-pink-400 rounded-full flex items-center justify-center text-white text-xs font-bold shadow-lg shadow-pink-500/30">
                  {step.number}
                </div>
              </div>

              <h3 className="text-white text-xl font-bold text-base">
                {step.number}. {step.title}
              </h3>
              <p className="text-white/60 font-poppins text-base md:text-0.5xl leading-relaxed max-w-md">
                {step.description}
              </p>
            </div>
          ))}
        </div>
      </div>
    </section>
  );
}