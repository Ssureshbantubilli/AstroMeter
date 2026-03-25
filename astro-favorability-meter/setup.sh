#!/bin/bash

# ASTRO FAVORABILITY METER - SETUP & RUN GUIDE
# =============================================

echo "🌟 Astro Favorability Meter - Flutter App Setup"
echo "=============================================="
echo ""

# Check Flutter installation
if ! command -v flutter &> /dev/null; then
    echo "❌ Flutter not found. Please install Flutter first:"
    echo "   https://flutter.dev/docs/get-started/install"
    exit 1
fi

echo "✅ Flutter version:"
flutter --version
echo ""

# Navigate to project
cd "$(dirname "$0")"

echo "📦 Installing dependencies..."
flutter pub get

echo ""
echo "🧪 Running tests..."
flutter test

echo ""
echo "✅ Setup complete!"
echo ""
echo "🚀 To run the app:"
echo "   flutter run                    # Default device"
echo "   flutter run -d iPhone          # iOS simulator"
echo "   flutter run -d emulator-5554   # Android emulator"
echo ""
echo "📱 App Features:"
echo "   • One-tap favorability check"
echo "   • Circular gauge animation"
echo "   • Weighted astrology scoring"
echo "   • Dark mode theme"
echo "   • Haptic feedback"
echo ""
