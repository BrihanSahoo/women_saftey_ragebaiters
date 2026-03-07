"use client";

const features = [
  {
    icon: (
      <svg width="22" height="22" viewBox="0 0 24 24" fill="currentColor">
        <path d="M12 2C8.13 2 5 5.13 5 9c0 5.25 7 13 7 13s7-7.75 7-13c0-3.87-3.13-7-7-7zm0 9.5c-1.38 0-2.5-1.12-2.5-2.5s1.12-2.5 2.5-2.5 2.5 1.12 2.5 2.5-1.12 2.5-2.5 2.5z" />
      </svg>
    ),
    title: "The Visionary Mission",
    description:
      "Our mission is to design technology that reinforces security and prioritizes a secure world for everyone. We believe that women in India deserve visibility into which routes are actually safe, not just which ones are the shortest. By shifting the focus from reactive responses to proactive, data-driven prevention, we aim to ensure that every journey is informed, confident, and risk-free.",
  },
  {
    icon: (
      <svg width="30" height="30" viewBox="0 0 24 24" fill="currentColor">
        <path d="M16 11c1.66 0 2.99-1.34 2.99-3S17.66 5 16 5c-1.66 0-3 1.34-3 3s1.34 3 3 3zm-8 0c1.66 0 2.99-1.34 2.99-3S9.66 5 8 5C6.34 5 5 6.34 5 8s1.34 3 3 3zm0 2c-2.33 0-7 1.17-7 3.5V19h14v-2.5c0-2.33-4.67-3.5-7-3.5zm8 0c-.29 0-.62.02-.97.05 1.16.84 1.97 1.97 1.97 3.45V19h6v-2.5c0-2.33-4.67-3.5-7-3.5z" />
      </svg>
    ),
    title: "The Tactical Mission",
    description:
      "We are dedicated to solving the lack of visibility in urban navigation by validating safety through community feedback and real-time data. Our goal is to replace uncertainty with actionable intelligence, using live 'Shop Open' layers and crowd density heatmaps to identify safe corridors. We strive to build an end-to-end safety ecosystem that not only navigates you around danger but also connects you instantly to a verified network of 'Safe Havens' during emergencies.",
  },
  {
    icon: (
      <svg width="30" height="30" viewBox="0 0 24 24" fill="currentColor">
        <path d="M12 22c1.1 0 2-.9 2-2h-4c0 1.1.9 2 2 2zm6-6v-5c0-3.07-1.64-5.64-4.5-6.32V4c0-.83-.67-1.5-1.5-1.5s-1.5.67-1.5 1.5v.68C7.63 5.36 6 7.92 6 11v5l-2 2v1h16v-1l-2-2z" />
      </svg>
    ),
    title: "The Civic Mission",
    description:
      "Our purpose extends beyond navigation; we aim to turn safety gaps into collective action. By empowering citizens to gamify the reporting of dark spots and broken streetlights, we generate geo-tagged complaints that drive real municipal improvements. We are building a movement where 'Human Intelligence' becomes our greatest resource, helping cities fix infrastructure problems rather than just navigating around them.",
  },
];

export default function MissionSection() {
  return (
    <section className="py-20 md:py-28" id="mission">
      <div className="max-w-6xl mx-auto px-6">
        <div className="mb-12">
        <h1 className="text-5xl md:text-6xl font-unbounded font-bold mb-4">
        <span className="text-pink-300">Our </span>
        <span className="text-amber-300 text-6xl italic">Mission</span>
        <span className="text-pink-300">:-</span>
        </h1>
          <p className="text-white/70 font-poppins text-base md:text-lg leading-relaxed max-w-md">
            We believe safety shouldn't be reactive. Our mission is to empower individuals
            through proactive navigation and real-time community insights.
          </p>
        </div>
        <div className="grid grid-cols-1 md:grid-cols-3 gap-5">
          {features.map((feature, index) => (
            <div
              key={index}
              className="group bg-white/5 backdrop-blur-md border border-white/10 hover:bg-[#1a1035] rounded-2xl p-7 transition-all duration-300 hover:shadow-2xl hover:shadow-purple-900/20 hover:-translate-y-1"
            >
              <div className="w-11 h-11 bg-gradient-to-br from-pink-500/20 to-orange-400/20 rounded-xl flex items-center justify-center text-pink-300 mb-5 group-hover:scale-110 transition-all duration-300">
                {feature.icon}
              </div>
              <h3 className="text-white font-bold text-lg md:text-xl mb-2.5">{feature.title}</h3>

              {/* Description */}
              <p className="text-gray-500 text-sm text-white/60 leading-relaxed">{feature.description}</p>
            </div>
          ))}
        </div>
      </div>
    </section>
  );
}