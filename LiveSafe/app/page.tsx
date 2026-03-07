import Navbar from "@/components/Navbar";
import HeroSection from "@/components/Hero";
import MissionSection from "@/components/Mission";
import HowItWorksSection from "@/components/HowItWorks";
import BehindTheScenesSection from "@/components/Behind";
import { CTASection, Footer } from "@/components/Footer";

export default function Home() {
  return (
    <main className="relative min-h-screen">
      <div className="fixed inset-0 -z-10 bg-gradient-to-r from-[#EE0979] to-[#ff6a00]" />

      <div className="relative">
        <div className="relative">
          <div className="absolute inset-0" />
          <div className="relative z-50">
            <Navbar />
            <HeroSection />
          </div>
          <div>
          </div>
        </div>
        <div className="relative h-32 pointer-events-none">
          <div className="absolute inset-0 bg-gradient-to-b from-black/30 via-black/15 to-transparent" />
        </div>
        <div className="relative">
          <div className="absolute inset-0 bg-black/10" />
          <div className="relative z-10">
            <MissionSection />
          </div>
        </div>

        <div className="h-16 bg-gradient-to-b from-black/10 to-black/25 pointer-events-none" />

        <div className="relative">
          <div className="absolute inset-0 bg-black/25" />
          <div className="relative z-10">
            <HowItWorksSection />
          </div>
        </div>

        <div className="h-16 bg-gradient-to-b from-black/25 to-black/10 pointer-events-none" />

        <div className="relative">
          <div className="absolute inset-0 bg-black/10" />
          <div className="relative z-10">
            <BehindTheScenesSection />
          </div>
        </div>

        <div className="h-16 bg-gradient-to-b from-black/10 to-black/30 pointer-events-none" />
        <div className="relative">
          <div className="absolute inset-0 bg-black/30" />
          <div className="relative z-10">
            <CTASection />
            <Footer />
          </div>
        </div>
      </div>
    </main>
  );
}