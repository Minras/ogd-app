import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../../../core/models/filters_model.dart';
import '../providers/matching_provider.dart';

class FiltersScreen extends StatefulWidget {
  const FiltersScreen({super.key});

  @override
  State<FiltersScreen> createState() => _FiltersScreenState();
}

class _FiltersScreenState extends State<FiltersScreen> {
  late RangeValues _ageRange;
  late double _maxDistance;
  late List<String> _selectedGenders;
  late List<String> _selectedInterests;

  final List<String> _availableGenders = ['Male', 'Female', 'Other'];
  final List<String> _availableInterests = [
    'Travel',
    'Music',
    'Movies',
    'Sports',
    'Reading',
    'Cooking',
    'Photography',
    'Art',
    'Gaming',
    'Fitness',
    'Dancing',
    'Technology',
  ];

  @override
  void initState() {
    super.initState();
    final filters = Provider.of<MatchingProvider>(context, listen: false).filters;
    _ageRange = RangeValues(
      filters.minAge.toDouble(),
      filters.maxAge.toDouble(),
    );
    _maxDistance = filters.maxDistance.toDouble();
    _selectedGenders = List.from(filters.genders);
    _selectedInterests = List.from(filters.interests);
  }

  Future<void> _applyFilters() async {
    final newFilters = FiltersModel(
      minAge: _ageRange.start.toInt(),
      maxAge: _ageRange.end.toInt(),
      maxDistance: _maxDistance.toInt(),
      genders: _selectedGenders,
      interests: _selectedInterests,
    );

    await context.read<MatchingProvider>().updateFilters(newFilters);

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Filters applied successfully'),
          backgroundColor: Colors.green,
        ),
      );
      context.pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Filters'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Age Range
            Text(
              'Age Range',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            Text(
              '${_ageRange.start.toInt()} - ${_ageRange.end.toInt()} years',
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            RangeSlider(
              values: _ageRange,
              min: 18,
              max: 100,
              divisions: 82,
              activeColor: const Color(0xFFE94057),
              onChanged: (RangeValues values) {
                setState(() {
                  _ageRange = values;
                });
              },
            ),
            const SizedBox(height: 24),

            // Distance
            Text(
              'Maximum Distance',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            Text(
              '${_maxDistance.toInt()} km',
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            Slider(
              value: _maxDistance,
              min: 1,
              max: 200,
              divisions: 199,
              activeColor: const Color(0xFFE94057),
              onChanged: (double value) {
                setState(() {
                  _maxDistance = value;
                });
              },
            ),
            const SizedBox(height: 24),

            // Gender
            Text(
              'Show Me',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            ..._availableGenders.map((gender) {
              return CheckboxListTile(
                title: Text(gender),
                value: _selectedGenders.contains(gender),
                activeColor: const Color(0xFFE94057),
                onChanged: (bool? value) {
                  setState(() {
                    if (value == true) {
                      _selectedGenders.add(gender);
                    } else {
                      _selectedGenders.remove(gender);
                    }
                  });
                },
              );
            }),
            const SizedBox(height: 24),

            // Interests
            Text(
              'Interests',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: _availableInterests.map((interest) {
                final isSelected = _selectedInterests.contains(interest);
                return FilterChip(
                  label: Text(interest),
                  selected: isSelected,
                  onSelected: (selected) {
                    setState(() {
                      if (selected) {
                        _selectedInterests.add(interest);
                      } else {
                        _selectedInterests.remove(interest);
                      }
                    });
                  },
                  selectedColor: const Color(0xFFE94057).withOpacity(0.3),
                  checkmarkColor: const Color(0xFFE94057),
                );
              }).toList(),
            ),
            const SizedBox(height: 32),

            // Apply Button
            ElevatedButton(
              onPressed: _applyFilters,
              child: const Text('Apply Filters'),
            ),
          ],
        ),
      ),
    );
  }
}
