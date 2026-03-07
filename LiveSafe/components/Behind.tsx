"use client";

const features = [
  {
    icon: (
      <svg width="16" height="16" viewBox="0 0 24 24" fill="currentColor">
        <path d="M19 3H5c-1.1 0-2 .9-2 2v14c0 1.1.9 2 2 2h14c1.1 0 2-.9 2-2V5c0-1.1-.9-2-2-2zm-7 14l-5-5 1.41-1.41L12 14.17l7.59-7.59L21 8l-9 9z" />
      </svg>
    ),
    color: "bg-pink-500/10 text-pink-400",
    title: "Safety Scores",
    description:
      "Dynamic scoring based on historical crime data, current lighting conditions, and live foot-traffic patterns.",
  },
  {
    icon: (
      <svg width="16" height="16" viewBox="0 0 24 24" fill="currentColor">
        <path d="M12 2a10 10 0 1 0 10 10A10 10 0 0 0 12 2zm-1 14.93V15a1 1 0 0 1 2 0v1.93A8 8 0 0 1 4.07 9H6a1 1 0 0 1 0 2H4.07A8 8 0 0 1 11 4.07V6a1 1 0 0 1 2 0V4.07A8 8 0 0 1 19.93 11H18a1 1 0 0 1 0-2h1.93A8 8 0 0 1 11 16.93z" />
      </svg>
    ),
    color: "bg-blue-500/10 text-blue-400",
    title: "AI Integration",
    description:
      "Neural networks analyze millions of data points to predict possible risks before they materialize.",
  },
  {
    icon: (
      <svg width="16" height="16" viewBox="0 0 24 24" fill="currentColor">
        <path d="M17 12h-5v5h5v-5zM16 1v2H8V1H6v2H5c-1.11 0-1.99.9-1.99 2L3 19c0 1.1.89 2 2 2h14c1.1 0 2-.9 2-2V5c0-1.1-.9-2-2-2h-1V1h-2zm3 18H5V8h14v11z" />
      </svg>
    ),
    color: "bg-yellow-500/10 text-yellow-400",
    title: "Cross-Network Sync",
    description:
      "Seamless integration with municipal emergency services for priority dispatch in critical situations.",
  },
];

const chartBars = [4, 7, 5, 9, 6, 8, 4, 6, 9, 7, 5, 8, 6, 10, 7];

export default function BehindTheScenesSection() {
  return (
    <section className="py-20 md:py-28" id="method">
      <div className="max-w-6xl mx-auto px-6">
        <div className="grid grid-cols-1 md:grid-cols-2 gap-14 items-center">
          <div className="relative p-1">
            <div className="absolute inset-0 bg-purple-200/40 rounded-3xl blur-2xl" />

            <div className="relative bg-[#0f0c1e] rounded-2xl overflow-hidden shadow-2xl border border-white/5">
              <div className="flex items-center gap-1.5 px-4 py-3 bg-[#1a1533] border-b border-white/5">
                <div className="w-2.5 h-2.5 rounded-full bg-red-400" />
                <div className="w-2.5 h-2.5 rounded-full bg-yellow-400" />
                <div className="w-2.5 h-2.5 rounded-full bg-green-400" />
                <span className="ml-3 text-gray-500 text-xs">LiveSafe Analytics Dashboard</span>
              </div>
              <div className="p-5">
                <div className="grid grid-cols-3 gap-3 mb-5">
                  {[
                    { label: "Safety Score", value: "8.4", color: "text-green-400" },
                    { label: "Alerts Today", value: "12", color: "text-yellow-400" },
                    { label: "Routes", value: "340", color: "text-blue-400" },
                  ].map((stat, i) => (
                    <div key={i} className="bg-white/5 rounded-xl p-3">
                      <p className="text-gray-500 text-[9px] uppercase tracking-wider mb-1">{stat.label}</p>
                      <p className={`text-lg font-black ${stat.color}`}>{stat.value}</p>
                    </div>
                  ))}
                </div>
                <div className="bg-white/5 rounded-xl p-4">
                  <p className="text-gray-500 text-[9px] uppercase tracking-wider mb-3">
                    Incident Frequency
                  </p>
                  <div className="flex items-end gap-1 h-20">
                    {chartBars.map((height, i) => (
                      <div
                        key={i}
                        className="flex-1 rounded-t"
                        style={{
                          height: `${height * 8}px`,
                          background: i === 9 || i === 13
                            ? "linear-gradient(180deg, #ec4899, #be185d)"
                            : i % 3 === 0
                            ? "linear-gradient(180deg, #8b5cf6, #6d28d9)"
                            : "rgba(139, 92, 246, 0.3)",
                        }}
                      />
                    ))}
                  </div>
                  <div className="flex justify-between mt-2">
                    {["Mon", "Wed", "Fri", "Sun"].map((day) => (
                      <span key={day} className="text-gray-600 text-[8px]">{day}</span>
                    ))}
                  </div>
                </div>
                <div className="mt-3 space-y-2">
                  {["High foot traffic detected - Zone 4", "Emergency dispatch synced - 2m ago"].map((item, i) => (
                    <div key={i} className="flex items-center gap-2.5 bg-white/5 rounded-lg px-3 py-2">
                      <div className={`w-1.5 h-1.5 rounded-full ${i === 0 ? "bg-yellow-400" : "bg-green-400"}`} />
                      <span className="text-gray-400 text-[10px]">{item}</span>
                    </div>
                  ))}
                </div>
              </div>
            </div>
          </div>
          <div className="flex flex-col gap-8">
            <div>
              {/* <h2 className="text-4xl md:text-5xl font-black text-gray-900 mb-4">
                Behind the Scenes
              </h2> */}
              <h1 className="text-5xl md:text-6xl font-unbounded font-bold mb-4">
                <span className="text-pink-300">Behind the </span>
                <span className="text-amber-300 text-6xl italic">Scenes</span>
                <span className="text-pink-300">:-</span>
               </h1>
              <p className="text-white/80 font-popppins text-base md:text-sm leading-relaxed max-w-md">
                LiveSafe doesn't just guess. Our proprietary methodology combines multi-layer data
                streams to generate the most accurate safety forecast available.
              </p>
            </div>
            <div className="flex flex-col gap-5">
              {features.map((feature, index) => (
                <div key={index} className="flex items-start gap-4">
                  <div
                    className={`w-12 h-12 rounded-xl flex items-center justify-center flex-shrink-0 ${feature.color}`}
                  >
                    {feature.icon}
                  </div>
                  <div>
                    <h3 className="text-gray-900 font-bold text-md mb-1">{feature.title}</h3>
                    <p className="text-white/60 text-xs font-poppins leading-relaxed">{feature.description}</p>
                  </div>
                </div>
              ))}
            </div>
          </div>
        </div>
      </div>
    </section>
  );
}