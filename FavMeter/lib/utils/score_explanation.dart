/// Detailed explanations for each Panchanga component and why they're scored
class ScoreExplanation {
  /// Tara Bala - Star Strength
  static const String taraBalaTitle = 'Tara Bala';
  static const String taraBalaSubtitle = 'Star Strength';
  static const String taraBalaExplanation =
      '''Tara Bala measures the strength of your birth nakshatra (star/constellation).

Why it matters:
• Your nakshatra acts as your "cosmic blueprint"
• Certain nakshatras are naturally stronger on specific days
• The 27 nakshatras cycle through 9 strength positions
• Stronger Tara Bala = More auspicious for personal activities

Scoring:
• Position 1 (Ashwini, Ardra, Uttara Bhadrapada): 80-100 (Strong)
• Position 5 (Mrigashira, Jyeshtha, Revati): 100 (Peak Strength)
• Position 9 (Ashlesha, Mula, Shatabhisha): 30-50 (Weaker)

Example:
If your Tara is in a strong position today, personal endeavors succeed better.''';

  /// Chandra Bala - Moon Strength
  static const String chandraBalaTitle = 'Chandra Bala';
  static const String chandraBalaSubtitle = 'Moon Strength';
  static const String chandraBalaExplanation =
      '''Chandra Bala measures the combined strength of Moon and your nakshatra.

Why it matters:
• The Moon represents mind, emotions, and daily welfare
• Moon strength is based on its position relative to your birth sign
• Different nakshatra-rashi combinations create different lunar energies
• Stronger Chandra Bala = Better mental clarity and emotional well-being

Scoring (based on Nakshatra-Rashi combination):
• Strong: 80-100 - Excellent mental and emotional energy
• Moderate: 50-79 - Average condition
• Weak: 20-49 - Need caution and support

Example:
When Chandra Bala is high, decision-making improves and conflicts decrease.''';

  /// Pada Bala - Quarter Strength
  static const String padaBalaTitle = 'Pada Bala';
  static const String padaBalaSubtitle = 'Quarter Strength';
  static const String padaBalaExplanation =
      '''Pada Bala measures the strength of the specific quarter (pada) of your nakshatra.

Why it matters:
• Each nakshatra is divided into 4 quarter-degrees (padas)
• Each pada has unique characteristics and strength levels
• Pada 1 is strongest, Pada 4 is weakest
• More precise astrological indicator than nakshatra alone

Scoring (Quarter Strength):
• Pada 1: 95 (Strongest - Best for ventures)
• Pada 2: 80 (Strong - Good for most activities)
• Pada 3: 65 (Moderate - Requires planning)
• Pada 4: 50 (Weak - Proceed cautiously)

Example:
Born in Pada 1? You benefit from natural strength boosting success probability.''';

  /// Abhijit Muhurta - Auspicious Time
  static const String abhijitMuhurtaTitle = 'Abhijit Muhurta';
  static const String abhijitMuhurtaSubtitle = 'Auspicious Timing';
  static const String abhijitMuhurtaExplanation =
      '''Abhijit Muhurta is the most auspicious 48-minute period of the day.

Why it matters:
• Occurs around solar noon (varies by date and location)
• No inauspicious periods can override Abhijit Muhurta
• Perfect for starting important ventures, rituals, or decisions
• Literally means "victory" in Sanskrit
• Highest probability of success for any activity

Scoring:
• 30-100 (varies) - Probability of occurring during your activity time
• Higher score = Activity time likely overlaps with Abhijit

Example:
If Abhijit Muhurta score is 80+, any work done during that time succeeds at high probability.''';

  /// Rahu Kalam - Shadow Period
  static const String rahuKalamTitle = 'Rahu Kalam';
  static const String rahuKalamSubtitle = 'Shadow Period (Inauspicious)';
  static const String rahuKalamExplanation =
      '''Rahu Kalam is an inauspicious 90-minute daily period caused by Rahu (North Lunar Node).

Why it matters:
• Rahu represents obstacles, delays, and confusion
• Different rashis have different Rahu Kalam timings
• Activities started during Rahu Kalam face unexpected delays
• Not impossible to do work, but requires extra caution and double-checking

Scoring (shows inverse - higher is better):
• Higher inverse score = Less inauspicious
• Lower inverse score = Extra caution recommended
• Score tells you how much to avoid this period for critical work

Example:
Don't schedule important meetings or sign contracts during Rahu Kalam.''';

  /// Yamagandam - Death Lord Period
  static const String yamagandamTitle = 'Yamagandam';
  static const String yamagandamSubtitle = 'Death Lord Period (Inauspicious)';
  static const String yamagandamExplanation =
      '''Yamagandam is another inauspicious 90-minute period ruled by Yama (Lord of Death).

Why it matters:
• Yama represents endings, losses, and difficult transitions
• Complements Rahu Kalam as a secondary inauspicious window
• Creates challenges similar to Rahu Kalam
• Different rashis experience different Yamagandam intensities
• Overlaps may exist between Rahu and Yamagandam

Scoring (shows inverse):
• Higher inverse score = Less impact from Yama
• Lower inverse score = Extra protection needed
• Indicates severity of inauspiciousness for your rashi

Example:
Medical procedures or risky activities should avoid this period if possible.''';

  /// Gulika Kalam - Shadow Planet Period
  static const String gulikaKalamTitle = 'Gulika Kalam';
  static const String gulikaKalamSubtitle = 'Shadow Planet Period';
  static const String gulikaKalamExplanation =
      '''Gulika Kalam is a ~60-minute inauspicious period caused by Gulika (shadow planet).

Why it matters:
• Gulika is a malefic point similar to Rahu and Ketu
• Represents obstacles, friction, and resistance
• Shorter duration than Rahu Kalam or Yamagandam
• Often the "worst" time combined with other inauspicious periods
• Activities during Gulika face friction and require reworking

Scoring (shows inverse):
• Higher inverse score = Minimal Gulika interference
• Lower inverse score = Strong caution advised
• Indicates how much to prioritize avoiding this period

Example:
Software deployments, launches, or critical decisions should skip Gulika times.

---

HOW ALL FACTORS COMBINE:

The final Favorability Score (0-100) is calculated as:
1. Positive factors (Tara, Chandra, Pada, Abhijit): 55% weight
   → Higher scores here increase overall favorability
2. Negative factors (Rahu, Yama, Gulika): 45% weight
   → Inverted (100 - raw score) to show avoidance priority
   → Higher inverse = Better avoidance, higher favorability

Result:
• 66-100: Favorable ✓ (Green) - Excellent for ventures
• 33-65: Neutral ⚠ (Amber) - Proceed with caution
• 0-32: Unfavorable ✗ (Red) - Strong caution or postpone''';

  /// Get explanation for a specific component
  static String getExplanation(String componentKey) {
    switch (componentKey) {
      case 'taraBala':
        return taraBalaExplanation;
      case 'chandraBala':
        return chandraBalaExplanation;
      case 'padaBala':
        return padaBalaExplanation;
      case 'abhijitMuhurta':
        return abhijitMuhurtaExplanation;
      case 'rahuKalam':
        return rahuKalamExplanation;
      case 'yamagandam':
        return yamagandamExplanation;
      case 'gulikaKalam':
        return gulikaKalamExplanation;
      default:
        return 'Panchanga component explanation not available.';
    }
  }

  /// Get title for a component
  static String getTitle(String componentKey) {
    switch (componentKey) {
      case 'taraBala':
        return taraBalaTitle;
      case 'chandraBala':
        return chandraBalaTitle;
      case 'padaBala':
        return padaBalaTitle;
      case 'abhijitMuhurta':
        return abhijitMuhurtaTitle;
      case 'rahuKalam':
        return rahuKalamTitle;
      case 'yamagandam':
        return yamagandamTitle;
      case 'gulikaKalam':
        return gulikaKalamTitle;
      default:
        return 'Unknown Component';
    }
  }
}
