/// Identifies which bespoke animation widget renders a method's session.
/// Every value must map to exactly one widget under
/// `presentation/widgets/animations` — animations are never shared.
enum BreathingAnimationType {
  expandingSquare, // Box Breathing
  pulsingCircle, // 4-7-8 Breathing
  energyBurst, // Wim Hof Method
  floatingLotus, // Anapanasati / Mindful Breathing
  alternatingGlow, // Nadi Shodhana
  sineWaveOrb, // Coherent Breathing
}
