import 'package:flutter/material.dart';

class ProofDeliveryScreen extends StatefulWidget {
  const ProofDeliveryScreen({super.key});

  @override
  State<ProofDeliveryScreen> createState() => _ProofDeliveryScreenState();
}

class _ProofDeliveryScreenState extends State<ProofDeliveryScreen> {
  // In a real app, this would hold image data
  bool _hasPhoto = false; 
  // In a real app, this would hold signature data
  bool _hasSignature = false; 

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text('Preuve de Livraison'),
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          _buildDeliveryInfo(theme),
          const SizedBox(height: 24),
          _buildSectionTitle(theme, 'Signature du Client'),
          const SizedBox(height: 12),
          _buildSignatureArea(theme),
          const SizedBox(height: 24),
          _buildSectionTitle(theme, 'Preuve Photo'),
          const SizedBox(height: 12),
          _buildPhotoProof(theme),
          const SizedBox(height: 24),
          _buildSectionTitle(theme, 'Notes de Livraison'),
          const SizedBox(height: 12),
          _buildNotesField(),
        ],
      ),
      bottomNavigationBar: _buildBottomBar(context, theme),
    );
  }

  Widget _buildSectionTitle(ThemeData theme, String title) {
    return Text(
      title,
      style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold, color: Colors.black54),
    );
  }

  Widget _buildDeliveryInfo(ThemeData theme) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            Icon(Icons.location_on_outlined, color: theme.primaryColor, size: 32),
            const SizedBox(width: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Livraison #A3521', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                Text('Destination confirmée', style: theme.textTheme.bodyMedium?.copyWith(color: Colors.green)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSignatureArea(ThemeData theme) {
    return GestureDetector(
      onTap: () {
        // In a real app, this would open a signature pad
        setState(() {
          _hasSignature = !_hasSignature;
        });
      },
      child: Container(
        height: 150,
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: _hasSignature ? Colors.green : Colors.grey.shade300),
        ),
        child: _hasSignature
            ? const Center(
                child: Icon(Icons.check_circle, color: Colors.green, size: 50),
              )
            : const Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.edit_outlined, color: Colors.black45),
                    SizedBox(height: 8),
                    Text('Appuyez pour signer', style: TextStyle(color: Colors.black45, fontSize: 16)),
                  ],
                ),
              ),
      ),
    );
  }

  Widget _buildPhotoProof(ThemeData theme) {
    return Row(
      children: [
        GestureDetector(
          onTap: () {
            // This would open the camera
            setState(() {
              _hasPhoto = !_hasPhoto;
            });
          },
          child: Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: _hasPhoto ? Colors.green : Colors.grey.shade300),
            ),
            child: _hasPhoto
                ? const Icon(Icons.check_circle, color: Colors.green, size: 40)
                : const Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.camera_alt_outlined, color: Colors.black45),
                      SizedBox(height: 4),
                      Text('Photo', textAlign: TextAlign.center, style: TextStyle(color: Colors.black45)),
                    ],
                  ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Text(
            'Prenez une photo claire du colis à sa destination.',
            style: theme.textTheme.bodyMedium?.copyWith(color: Colors.black54),
          ),
        ),
      ],
    );
  }

  Widget _buildNotesField() {
    return const TextField(
      maxLines: 3,
      decoration: InputDecoration(
        hintText: 'Ajouter des notes (optionnel)...',
      ),
    );
  }

  Widget _buildBottomBar(BuildContext context, ThemeData theme) {
    bool canConfirm = _hasSignature && _hasPhoto;
    return Padding(
       padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
       child: ElevatedButton(
         onPressed: canConfirm ? () {
            Navigator.of(context).popUntil((route) => route.isFirst);
         } : null,
         style: theme.elevatedButtonTheme.style?.copyWith(
            minimumSize: const MaterialStatePropertyAll(Size(double.infinity, 50)),
         ),
         child: const Text(
            'Confirmer la Livraison',
            style: TextStyle(fontSize: 18),
          )
       ),
    );
  }
}