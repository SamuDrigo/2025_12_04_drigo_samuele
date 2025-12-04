import 'package:flutter/material.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:_24_12_04_drigo_samuele/review.dart';

class EditReviewScreen extends StatelessWidget {
  final Review? review;

  const EditReviewScreen({super.key, this.review});

  @override
  Widget build(BuildContext context) {
    final form = FormGroup({
      'title': FormControl<String>(
        value: review?.title ?? '',
        validators: [Validators.required],
      ),
      'description': FormControl<String>(value: review?.description ?? ''),
      'vote': FormControl<int>(
        value: review?.vote ?? 1,
        validators: [
          Validators.required,
          Validators.number,
          Validators.min(1),
          Validators.max(5),
        ],
      ),
    });

    void _save() {
      FocusScope.of(context).unfocus();
      if (form.valid) {
        final editedReview = Review(
          title: form.control('title').value,
          description: form.control('description').value,
          vote: form.control('vote').value,
        );
        Navigator.of(
          context,
        ).pop(editedReview);
      } else {
        form.markAllAsTouched();
      }
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(
          review == null ? 'Nuova Recensione' : 'Modifica Recensione',
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            FocusScope.of(context).unfocus();
            Navigator.of(context).pop();
          },
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ReactiveForm(
          formGroup: form,
          child: SingleChildScrollView(
            child: Column(
              children: [
                ReactiveTextField<String>(
                  formControlName: 'title',
                  decoration: const InputDecoration(
                    labelText: 'Titolo',
                    border: OutlineInputBorder(),
                  ),
                  validationMessages: {
                    'required': (_) => 'Il titolo è obbligatorio',
                  },
                ),
                const SizedBox(height: 16),
                ReactiveTextField<String>(
                  formControlName: 'description',
                  decoration: const InputDecoration(
                    labelText: 'Dicci di più...',
                    border: OutlineInputBorder(),
                  ),
                  maxLines: 3,
                ),
                const SizedBox(height: 16),
                ReactiveDropdownField<int>(
                  formControlName: 'vote',
                  decoration: const InputDecoration(
                    labelText: 'Voto',
                    border: OutlineInputBorder(),
                  ),
                  items: List.generate(5, (index) => index + 1)
                      .map(
                        (value) => DropdownMenuItem(
                          value: value,
                          child: Text(value.toString()),
                        ),
                      )
                      .toList(),
                ),
                const SizedBox(height: 32),
                ElevatedButton(
                  onPressed: _save,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.white,
                  ),
                  child: const Text('Save'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
