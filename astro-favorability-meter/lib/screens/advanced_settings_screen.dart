/// Enhanced settings screen with automatic Rasi/Nakshatra calculation

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/user_data.dart';
import '../providers/favorability_provider.dart';
import '../services/birth_chart_calculator.dart';
import '../utils/astrology_data.dart';

class AdvancedSettingsScreen extends StatefulWidget {
  const AdvancedSettingsScreen({Key? key}) : super(key: key);

  @override
  State<AdvancedSettingsScreen> createState() => _AdvancedSettingsScreenState();
}

class _AdvancedSettingsScreenState extends State<AdvancedSettingsScreen> {
  late TextEditingController _nameController;
  late TextEditingController _locationController;
  late DateTime _selectedDate;
  late TimeOfDay _selectedTime;
  late String _selectedRasi;
  late String _selectedNakshatra;
  late double _latitude;
  late double _longitude;
  bool _isCalculating = false;
  String? _calculationMessage;

  @override
  void initState() {
    super.initState();
    final userData = context.read<FavorabilityProvider>().userData;
    _nameController = TextEditingController(text: userData.name);
    _locationController = TextEditingController(text: userData.location);
    _selectedDate = userData.dob;
    _selectedRasi = userData.rasi;
    _selectedNakshatra = userData.nakshatra;
    _latitude = 17.3850; // Default: Visakhapatnam
    _longitude = 83.2185;

    // Parse time if available
    try {
      final timeParts = userData.time.split(':');
      _selectedTime = TimeOfDay(
        hour: int.parse(timeParts[0]),
        minute: int.parse(timeParts[1]),
      );
    } catch (e) {
      _selectedTime = const TimeOfDay(hour: 12, minute: 0);
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _locationController.dispose();
    super.dispose();
  }

  /// Calculate Rasi and Nakshatra from birth details
  Future<void> _calculateRasiAndNakshatra() async {
    setState(() {
      _isCalculating = true;
      _calculationMessage = 'Calculating...';
    });

    await Future.delayed(const Duration(milliseconds: 800));

    final result = BirthChartCalculator.calculateBirthDetails(
      year: _selectedDate.year,
      month: _selectedDate.month,
      day: _selectedDate.day,
      hour: _selectedTime.hour,
      minute: _selectedTime.minute,
      second: 0,
      latitude: _latitude,
      longitude: _longitude,
      timeZoneOffset: 5,
      timeZoneMinutes: 30,
    );

    setState(() {
      _isCalculating = false;
      if (result['success']) {
        _selectedRasi = result['rasi'];
        _selectedNakshatra = result['nakshatra'];
        _calculationMessage =
            '✅ Calculated: ${result['nakshatra']} (${result['pada']}) • ${result['rasi']}';
      } else {
        _calculationMessage = '❌ Error: ${result['error']}';
      }
    });

    // Auto-hide message after 3 seconds
    await Future.delayed(const Duration(seconds: 3));
    if (mounted) {
      setState(() => _calculationMessage = null);
    }
  }

  Future<void> _selectDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );

    if (picked != null) {
      setState(() => _selectedDate = picked);
    }
  }

  Future<void> _selectTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: _selectedTime,
    );

    if (picked != null) {
      setState(() => _selectedTime = picked);
    }
  }

  void _onSave() {
    final provider = context.read<FavorabilityProvider>();
    final updatedUser = provider.userData.copyWith(
      name: _nameController.text.isEmpty ? 'User' : _nameController.text,
      rasi: _selectedRasi,
      nakshatra: _selectedNakshatra,
      location: _locationController.text.isEmpty ? 'Unknown' : _locationController.text,
      dob: _selectedDate,
      time: '${_selectedTime.hour.toString().padLeft(2, '0')}:${_selectedTime.minute.toString().padLeft(2, '0')}',
    );

    provider.updateUserData(updatedUser);
    provider.saveUserData();

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('✅ Birth details saved successfully!'),
        duration: Duration(seconds: 2),
      ),
    );

    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) Navigator.pop(context);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit Birth Details'),
        centerTitle: true,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Colors.grey[900]!,
              Colors.grey[800]!,
            ],
          ),
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Name
              _buildSectionTitle('Name'),
              _buildTextField(
                controller: _nameController,
                hint: 'Your name',
                icon: Icons.person,
              ),
              const SizedBox(height: 24),

              // Date of Birth
              _buildSectionTitle('Date of Birth'),
              _buildDateButton(),
              const SizedBox(height: 24),

              // Time of Birth
              _buildSectionTitle('Time of Birth'),
              _buildTimeButton(),
              const SizedBox(height: 24),

              // Location
              _buildSectionTitle('Birth Location'),
              _buildTextField(
                controller: _locationController,
                hint: 'City, Country',
                icon: Icons.location_on,
              ),
              const SizedBox(height: 24),

              // Calculate Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: _isCalculating ? null : _calculateRasiAndNakshatra,
                  icon: _isCalculating
                      ? SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            valueColor: AlwaysStoppedAnimation(
                              Colors.white.withOpacity(0.8),
                            ),
                            strokeWidth: 2,
                          ),
                        )
                      : const Icon(Icons.calculate),
                  label: const Text('Calculate Rasi & Nakshatra'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue[600],
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                ),
              ),

              // Calculation message
              if (_calculationMessage != null) ...[
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.blue[900]?.withOpacity(0.3),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: _calculationMessage!.startsWith('✅')
                          ? Colors.green[400]!
                          : Colors.red[400]!,
                      width: 1,
                    ),
                  ),
                  child: Text(
                    _calculationMessage!,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 13,
                    ),
                  ),
                ),
              ],

              const SizedBox(height: 24),

              // Rasi section
              _buildSectionTitle('Rasi (Zodiac Sign)'),
              _buildDropdown(
                label: _selectedRasi,
                items: AstrologyData.rasiList,
                onChanged: (value) => setState(() => _selectedRasi = value),
              ),
              const SizedBox(height: 24),

              // Nakshatra section
              _buildSectionTitle('Nakshatra (Birth Star)'),
              _buildDropdown(
                label: _selectedNakshatra,
                items: AstrologyData.nakshatraList,
                onChanged: (value) => setState(() => _selectedNakshatra = value),
              ),
              const SizedBox(height: 32),

              // Info box
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.purple[900]?.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.purple[400]!, width: 1),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'ℹ️ About Calculations',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Based on lunar calendar calculations:\n'
                      '• Rasi: Sun position (zodiac sign)\n'
                      '• Nakshatra: Moon position (27 star divisions)\n'
                      '• Results are approximate (use Pada for accuracy)',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[400],
                        height: 1.6,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),

              // Save button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _onSave,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.purple[400],
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'Save Changes',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: Colors.grey,
        letterSpacing: 0.5,
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
  }) {
    return TextField(
      controller: controller,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(color: Colors.grey[600]),
        prefixIcon: Icon(icon, color: Colors.purple[400]),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey[700]!, width: 1),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey[700]!, width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.purple[400]!, width: 2),
        ),
        filled: true,
        fillColor: Colors.grey[850],
      ),
    );
  }

  Widget _buildDateButton() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.grey[850],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[700]!, width: 1),
      ),
      child: InkWell(
        onTap: _selectDate,
        child: Row(
          children: [
            Icon(Icons.calendar_today, color: Colors.purple[400]),
            const SizedBox(width: 12),
            Text(
              '${_selectedDate.day.toString().padLeft(2, '0')}/${_selectedDate.month.toString().padLeft(2, '0')}/${_selectedDate.year}',
              style: const TextStyle(color: Colors.white, fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTimeButton() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.grey[850],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[700]!, width: 1),
      ),
      child: InkWell(
        onTap: _selectTime,
        child: Row(
          children: [
            Icon(Icons.access_time, color: Colors.purple[400]),
            const SizedBox(width: 12),
            Text(
              '${_selectedTime.hour.toString().padLeft(2, '0')}:${_selectedTime.minute.toString().padLeft(2, '0')}',
              style: const TextStyle(color: Colors.white, fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDropdown({
    required String label,
    required List<String> items,
    required Function(String) onChanged,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.grey[850],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[700]!, width: 1),
      ),
      child: DropdownButton<String>(
        value: label,
        isExpanded: true,
        underline: const SizedBox(),
        dropdownColor: Colors.grey[800],
        style: const TextStyle(color: Colors.white, fontSize: 16),
        items: items.map<DropdownMenuItem<String>>((String value) {
          return DropdownMenuItem<String>(
            value: value,
            child: Text(value),
          );
        }).toList(),
        onChanged: (String? newValue) {
          if (newValue != null) onChanged(newValue);
        },
      ),
    );
  }
}
