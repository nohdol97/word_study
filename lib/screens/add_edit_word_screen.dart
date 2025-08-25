import 'package:flutter/material.dart';
import '../models/word.dart';
import '../models/category.dart';
import '../services/database_service.dart';
import '../utils/constants.dart';

class AddEditWordScreen extends StatefulWidget {
  final Word? word;

  const AddEditWordScreen({super.key, this.word});

  @override
  State<AddEditWordScreen> createState() => _AddEditWordScreenState();
}

class _AddEditWordScreenState extends State<AddEditWordScreen> {
  final DatabaseService _databaseService = DatabaseService();
  final _formKey = GlobalKey<FormState>();
  
  late TextEditingController _englishController;
  late TextEditingController _koreanController;
  late TextEditingController _pronunciationController;
  final List<TextEditingController> _exampleControllers = [];
  final List<TextEditingController> _translationControllers = [];
  
  String _selectedCategory = 'daily';
  int _difficulty = 3;
  bool _isMemorized = false;
  
  bool get isEditing => widget.word != null;

  @override
  void initState() {
    super.initState();
    
    _englishController = TextEditingController(text: widget.word?.english ?? '');
    _koreanController = TextEditingController(text: widget.word?.korean ?? '');
    _pronunciationController = TextEditingController(text: widget.word?.pronunciation ?? '');
    
    if (widget.word != null) {
      _selectedCategory = widget.word!.category;
      _difficulty = widget.word!.difficulty;
      _isMemorized = widget.word!.isMemorized;
      
      for (int i = 0; i < widget.word!.examples.length; i++) {
        _exampleControllers.add(TextEditingController(text: widget.word!.examples[i]));
        _translationControllers.add(TextEditingController(text: widget.word!.exampleTranslations[i]));
      }
    }
    
    // Add at least one example field
    if (_exampleControllers.isEmpty) {
      _addExampleField();
    }
  }

  void _addExampleField() {
    setState(() {
      _exampleControllers.add(TextEditingController());
      _translationControllers.add(TextEditingController());
    });
  }

  void _removeExampleField(int index) {
    setState(() {
      _exampleControllers[index].dispose();
      _translationControllers[index].dispose();
      _exampleControllers.removeAt(index);
      _translationControllers.removeAt(index);
    });
  }

  Future<void> _saveWord() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    // Filter out empty examples
    final examples = <String>[];
    final translations = <String>[];
    
    for (int i = 0; i < _exampleControllers.length; i++) {
      if (_exampleControllers[i].text.trim().isNotEmpty) {
        examples.add(_exampleControllers[i].text.trim());
        translations.add(_translationControllers[i].text.trim());
      }
    }

    final word = Word(
      id: widget.word?.id,
      english: _englishController.text.trim(),
      korean: _koreanController.text.trim(),
      pronunciation: _pronunciationController.text.trim().isEmpty 
          ? null 
          : _pronunciationController.text.trim(),
      examples: examples,
      exampleTranslations: translations,
      category: _selectedCategory,
      difficulty: _difficulty,
      isMemorized: _isMemorized,
      reviewCount: widget.word?.reviewCount ?? 0,
      lastReviewDate: widget.word?.lastReviewDate,
    );

    if (isEditing) {
      await _databaseService.updateWord(word);
    } else {
      await _databaseService.insertWord(word);
    }

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(isEditing ? 'Word updated!' : 'Word added!'),
          backgroundColor: AppColors.success,
        ),
      );
      Navigator.pop(context, true);
    }
  }

  Future<void> _deleteWord() async {
    if (!isEditing || widget.word?.id == null) return;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Word?'),
        content: Text('Are you sure you want to delete "${widget.word!.english}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.error,
            ),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      await _databaseService.deleteWord(widget.word!.id!);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Word deleted!'),
            backgroundColor: AppColors.error,
          ),
        );
        Navigator.pop(context, true);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(isEditing ? 'Edit Word' : 'Add New Word'),
        backgroundColor: AppColors.cardBackground,
        actions: [
          if (isEditing)
            IconButton(
              icon: const Icon(Icons.delete, color: AppColors.error),
              onPressed: _deleteWord,
            ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.m),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Basic Information Card
              Container(
                padding: const EdgeInsets.all(AppSpacing.m),
                decoration: BoxDecoration(
                  color: AppColors.cardBackground,
                  borderRadius: BorderRadius.circular(AppRadius.large),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Basic Information',
                      style: AppTextStyles.headline3,
                    ),
                    const SizedBox(height: AppSpacing.m),
                    
                    // English Word
                    TextFormField(
                      controller: _englishController,
                      decoration: const InputDecoration(
                        labelText: 'English Word *',
                        hintText: 'Enter the English word',
                        border: OutlineInputBorder(),
                      ),
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Please enter an English word';
                        }
                        return null;
                      },
                      textCapitalization: TextCapitalization.sentences,
                    ),
                    const SizedBox(height: AppSpacing.m),
                    
                    // Korean Meaning
                    TextFormField(
                      controller: _koreanController,
                      decoration: const InputDecoration(
                        labelText: 'Korean Meaning *',
                        hintText: 'Enter the Korean meaning',
                        border: OutlineInputBorder(),
                      ),
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Please enter the Korean meaning';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: AppSpacing.m),
                    
                    // Pronunciation
                    TextFormField(
                      controller: _pronunciationController,
                      decoration: const InputDecoration(
                        labelText: 'Pronunciation (Optional)',
                        hintText: 'e.g., ˈæktʃuəli',
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.m),
              
              // Category and Difficulty Card
              Container(
                padding: const EdgeInsets.all(AppSpacing.m),
                decoration: BoxDecoration(
                  color: AppColors.cardBackground,
                  borderRadius: BorderRadius.circular(AppRadius.large),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Category & Difficulty',
                      style: AppTextStyles.headline3,
                    ),
                    const SizedBox(height: AppSpacing.m),
                    
                    // Category Dropdown
                    DropdownButtonFormField<String>(
                      value: _selectedCategory,
                      decoration: const InputDecoration(
                        labelText: 'Category',
                        border: OutlineInputBorder(),
                      ),
                      items: Categories.all.map((category) {
                        return DropdownMenuItem(
                          value: category.name,
                          child: Row(
                            children: [
                              Icon(category.icon, size: 20, color: category.color),
                              const SizedBox(width: AppSpacing.s),
                              Text(category.displayName),
                            ],
                          ),
                        );
                      }).toList(),
                      onChanged: (value) {
                        setState(() {
                          _selectedCategory = value!;
                        });
                      },
                    ),
                    const SizedBox(height: AppSpacing.m),
                    
                    // Difficulty Slider
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Difficulty',
                              style: AppTextStyles.body1,
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: AppSpacing.m,
                                vertical: AppSpacing.xs,
                              ),
                              decoration: BoxDecoration(
                                color: _getDifficultyColor().withOpacity(0.1),
                                borderRadius: BorderRadius.circular(AppRadius.circular),
                              ),
                              child: Text(
                                _getDifficultyText(),
                                style: AppTextStyles.body2.copyWith(
                                  color: _getDifficultyColor(),
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                        Slider(
                          value: _difficulty.toDouble(),
                          min: 1,
                          max: 5,
                          divisions: 4,
                          label: _getDifficultyText(),
                          onChanged: (value) {
                            setState(() {
                              _difficulty = value.round();
                            });
                          },
                        ),
                      ],
                    ),
                    
                    // Memorized Checkbox
                    if (isEditing)
                      CheckboxListTile(
                        title: const Text('Mark as Memorized'),
                        value: _isMemorized,
                        onChanged: (value) {
                          setState(() {
                            _isMemorized = value!;
                          });
                        },
                        controlAffinity: ListTileControlAffinity.leading,
                        contentPadding: EdgeInsets.zero,
                      ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.m),
              
              // Examples Card
              Container(
                padding: const EdgeInsets.all(AppSpacing.m),
                decoration: BoxDecoration(
                  color: AppColors.cardBackground,
                  borderRadius: BorderRadius.circular(AppRadius.large),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Examples',
                          style: AppTextStyles.headline3,
                        ),
                        IconButton(
                          onPressed: _addExampleField,
                          icon: const Icon(Icons.add_circle_outline),
                          color: AppColors.primary,
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.m),
                    
                    // Example Fields
                    ...List.generate(_exampleControllers.length, (index) {
                      return Container(
                        margin: const EdgeInsets.only(bottom: AppSpacing.m),
                        padding: const EdgeInsets.all(AppSpacing.m),
                        decoration: BoxDecoration(
                          color: AppColors.background,
                          borderRadius: BorderRadius.circular(AppRadius.medium),
                        ),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                Container(
                                  width: 32,
                                  height: 32,
                                  decoration: BoxDecoration(
                                    color: AppColors.primary.withOpacity(0.1),
                                    shape: BoxShape.circle,
                                  ),
                                  child: Center(
                                    child: Text(
                                      '${index + 1}',
                                      style: AppTextStyles.body2.copyWith(
                                        fontWeight: FontWeight.bold,
                                        color: AppColors.primary,
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: AppSpacing.s),
                                Expanded(
                                  child: Text(
                                    'Example ${index + 1}',
                                    style: AppTextStyles.body1.copyWith(
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                                if (_exampleControllers.length > 1)
                                  IconButton(
                                    onPressed: () => _removeExampleField(index),
                                    icon: const Icon(Icons.remove_circle_outline),
                                    color: AppColors.error,
                                    iconSize: 20,
                                  ),
                              ],
                            ),
                            const SizedBox(height: AppSpacing.s),
                            TextFormField(
                              controller: _exampleControllers[index],
                              decoration: const InputDecoration(
                                labelText: 'English Example',
                                hintText: 'Enter an example sentence',
                                border: OutlineInputBorder(),
                              ),
                              maxLines: 2,
                              textCapitalization: TextCapitalization.sentences,
                            ),
                            const SizedBox(height: AppSpacing.s),
                            TextFormField(
                              controller: _translationControllers[index],
                              decoration: const InputDecoration(
                                labelText: 'Korean Translation',
                                hintText: 'Enter the Korean translation',
                                border: OutlineInputBorder(),
                              ),
                              maxLines: 2,
                            ),
                          ],
                        ),
                      );
                    }),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.xl),
              
              // Save Button
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: _saveWord,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppRadius.large),
                    ),
                  ),
                  child: Text(
                    isEditing ? 'Update Word' : 'Add Word',
                    style: AppTextStyles.button.copyWith(fontSize: 18),
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.xl),
            ],
          ),
        ),
      ),
    );
  }

  String _getDifficultyText() {
    switch (_difficulty) {
      case 1:
        return 'Very Easy';
      case 2:
        return 'Easy';
      case 3:
        return 'Medium';
      case 4:
        return 'Hard';
      case 5:
        return 'Very Hard';
      default:
        return 'Medium';
    }
  }

  Color _getDifficultyColor() {
    switch (_difficulty) {
      case 1:
        return Colors.green;
      case 2:
        return Colors.lightGreen;
      case 3:
        return Colors.orange;
      case 4:
        return Colors.deepOrange;
      case 5:
        return Colors.red;
      default:
        return Colors.orange;
    }
  }

  @override
  void dispose() {
    _englishController.dispose();
    _koreanController.dispose();
    _pronunciationController.dispose();
    for (var controller in _exampleControllers) {
      controller.dispose();
    }
    for (var controller in _translationControllers) {
      controller.dispose();
    }
    super.dispose();
  }
}