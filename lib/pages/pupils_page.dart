import 'package:flutter/material.dart';
import 'package:w_phonics/widgets/pupil_card.dart';
import 'package:w_phonics/widgets/custom_textfield.dart';

class PupilsPage extends StatelessWidget {
  const PupilsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final pupils = List.generate(
      8,
      (i) => {
        'name': 'Pupil ${i + 1}',
        'subtitle': 'Age ${4 + (i % 4)}',
        'progress': (i + 1) * 0.12,
      },
    );

    return SafeArea(
      child: Scaffold(
        backgroundColor: Theme.of(context).primaryColor,
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 48,
                child: Stack(
                  children: [
                    Center(
                      child: Text(
                        'Pupils',
                        style: Theme.of(context).textTheme.headlineMedium?.copyWith(color: Colors.white),
                      ),
                    ),
                    Align(
                      alignment: Alignment.centerRight,
                      child: IconButton(
                        onPressed: () {},
                        icon: Icon(Icons.settings, color: Colors.white70),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              const CustomTextField(label: 'Search pupils', textInputType: TextInputType.text),
              const SizedBox(height: 12),
              Expanded(
                child: GridView.builder(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    childAspectRatio: 3 / 2,
                  ),
                  itemCount: pupils.length,
                  itemBuilder: (context, index) {
                    final p = pupils[index];
                    return PupilCard(
                      name: p['name'] as String,
                      subtitle: p['subtitle'] as String,
                      progress: p['progress'] as double,
                      onTap: () {},
                    );
                  },
                ),
              ),
            ],
          ),
        ),
        floatingActionButton: FloatingActionButton.extended(
          onPressed: () {},
          icon: const Icon(Icons.add),
          label: const Text('Add Pupil'),
        ),
      ),
    );
  }
}
