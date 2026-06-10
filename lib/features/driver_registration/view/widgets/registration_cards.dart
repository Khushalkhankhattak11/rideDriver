import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';

import '../../../../core/constants/app_colors.dart';
import '../../view_model/driver_registration_view_model.dart';
import 'registration_style.dart';

enum RegistrationUploadType { vehicleRegistration, vehiclePhoto }

class PhotoUploadCard extends StatelessWidget {
  const PhotoUploadCard({super.key});

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<DriverRegistrationViewModel>();
    final hasPhoto = viewModel.profilePhotoPath != null;

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 24),
      padding: const EdgeInsets.all(24),
      decoration: cardDecoration(),
      child: Column(
        children: [
          Stack(
            alignment: Alignment.bottomRight,
            children: [
              Container(
                width: 96,
                height: 96,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.surfaceContainer,
                  border: Border.all(color: AppColors.outline, width: 1.5),
                ),
                clipBehavior: Clip.antiAlias,
                child: hasPhoto
                    ? Image.file(
                        File(viewModel.profilePhotoPath!),
                        fit: BoxFit.cover,
                      )
                    : const Icon(
                        Icons.add_a_photo_outlined,
                        color: AppColors.outline,
                        size: 36,
                      ),
              ),
              Positioned.fill(
                child: Material(
                  color: AppColors.transparent,
                  child: InkWell(
                    customBorder: const CircleBorder(),
                    onTap: viewModel.isUploadingProfilePhoto
                        ? null
                        : () => _showUploadSourceSheet(
                            context,
                            onCamera: () => context
                                .read<DriverRegistrationViewModel>()
                                .pickProfilePhoto(ImageSource.camera),
                            onGallery: () => context
                                .read<DriverRegistrationViewModel>()
                                .pickProfilePhoto(ImageSource.gallery),
                          ),
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: AppColors.secondary,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.surfaceLowest, width: 2),
                ),
                child: const Icon(
                  Icons.edit_outlined,
                  color: AppColors.white,
                  size: 16,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          const Text(
            'Profile Photo',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          const Text(
            'Upload a clear photo of yourself',
            style: TextStyle(fontSize: 14, color: AppColors.onSurfaceVariant),
          ),
          if (viewModel.isUploadingProfilePhoto) ...[
            const SizedBox(height: 12),
            const SizedBox(
              width: 22,
              height: 22,
              child: CircularProgressIndicator(strokeWidth: 2.5),
            ),
          ] else if (viewModel.profilePhotoUrl != null) ...[
            const SizedBox(height: 8),
            const _UploadedLabel(),
          ] else ...[
            const SizedBox(height: 8),
            TextButton.icon(
              onPressed: () => _showUploadSourceSheet(
                context,
                onCamera: () => context
                    .read<DriverRegistrationViewModel>()
                    .pickProfilePhoto(ImageSource.camera),
                onGallery: () => context
                    .read<DriverRegistrationViewModel>()
                    .pickProfilePhoto(ImageSource.gallery),
              ),
              icon: const Icon(Icons.add_a_photo_outlined),
              label: const Text('CAMERA OR GALLERY'),
            ),
          ],
        ],
      ),
    );
  }
}

class VehiclePreview extends StatelessWidget {
  const VehiclePreview({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 160,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        gradient: const LinearGradient(
          colors: [AppColors.surfaceHigh, AppColors.secondaryFixed],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: const Stack(
        children: [
          Center(
            child: Icon(
              Icons.directions_car_filled_rounded,
              size: 96,
              color: AppColors.secondary,
            ),
          ),
          Positioned(
            left: 16,
            bottom: 16,
            child: Row(
              children: [
                Icon(
                  Icons.info_outline_rounded,
                  color: AppColors.white,
                  size: 18,
                ),
                SizedBox(width: 8),
                Text(
                  'Details will be verified',
                  style: TextStyle(
                    color: AppColors.white,
                    fontWeight: FontWeight.w700,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class DocumentUploadCard extends StatelessWidget {
  const DocumentUploadCard({
    required this.icon,
    required this.title,
    required this.message,
    required this.action,
    this.uploadType,
    super.key,
  });

  final IconData icon;
  final String title;
  final String message;
  final String action;
  final RegistrationUploadType? uploadType;

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<DriverRegistrationViewModel>();
    final isVehicleRegistration =
        uploadType == RegistrationUploadType.vehicleRegistration;
    final isVehiclePhoto = uploadType == RegistrationUploadType.vehiclePhoto;
    final isUploading = isVehicleRegistration
        ? viewModel.isUploadingVehicleRegistration
        : isVehiclePhoto
        ? viewModel.isUploadingVehiclePhoto
        : false;
    final uploadedUrl = isVehicleRegistration
        ? viewModel.vehicleRegistrationUrl
        : isVehiclePhoto
        ? viewModel.vehiclePhotoUrl
        : null;
    final uploadedPath = isVehicleRegistration
        ? viewModel.vehicleRegistrationPath
        : isVehiclePhoto
        ? viewModel.vehiclePhotoPath
        : null;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: cardDecoration(),
      child: Column(
        children: [
          if (uploadedPath != null)
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.file(
                File(uploadedPath),
                width: double.infinity,
                height: 148,
                fit: BoxFit.cover,
              ),
            )
          else
            IconBadge(icon),
          const SizedBox(height: 14),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 6),
          Text(
            message,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: AppColors.onSurfaceVariant,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 18),
          if (isUploading)
            const SizedBox(
              width: 24,
              height: 24,
              child: CircularProgressIndicator(strokeWidth: 2.5),
            )
          else if (uploadedUrl != null)
            Column(
              children: [
                const _UploadedLabel(),
                const SizedBox(height: 10),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    onPressed: () => _pickDocumentImage(context),
                    child: const Text('REPLACE'),
                  ),
                ),
              ],
            )
          else
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: uploadType == null
                    ? null
                    : () => _pickDocumentImage(context),
                style: OutlinedButton.styleFrom(
                  backgroundColor: AppColors.secondary,
                  foregroundColor: AppColors.white,
                  side: BorderSide.none,
                ),
                icon: const Icon(Icons.add_a_photo_outlined),
                label: Text(action),
              ),
            ),
        ],
      ),
    );
  }

  void _pickDocumentImage(BuildContext context) {
    if (uploadType == null) return;
    _showUploadSourceSheet(
      context,
      onCamera: () {
        final viewModel = context.read<DriverRegistrationViewModel>();
        return switch (uploadType!) {
          RegistrationUploadType.vehicleRegistration =>
            viewModel.pickVehicleRegistration(ImageSource.camera),
          RegistrationUploadType.vehiclePhoto => viewModel.pickVehiclePhoto(
            ImageSource.camera,
          ),
        };
      },
      onGallery: () {
        final viewModel = context.read<DriverRegistrationViewModel>();
        return switch (uploadType!) {
          RegistrationUploadType.vehicleRegistration =>
            viewModel.pickVehicleRegistration(ImageSource.gallery),
          RegistrationUploadType.vehiclePhoto => viewModel.pickVehiclePhoto(
            ImageSource.gallery,
          ),
        };
      },
    );
  }
}

class InfoCard extends StatelessWidget {
  const InfoCard({
    required this.icon,
    required this.title,
    required this.message,
    this.pale = false,
    super.key,
  });

  final IconData icon;
  final String title;
  final String message;
  final bool pale;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: pale ? AppColors.surfaceLow : AppColors.secondaryFixed,
        borderRadius: BorderRadius.circular(12),
        border: pale ? Border.all(color: AppColors.outlineVariant) : null,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: AppColors.secondary),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                    color: AppColors.primary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  message,
                  style: const TextStyle(
                    color: AppColors.onSurfaceVariant,
                    height: 1.35,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class IconBadge extends StatelessWidget {
  const IconBadge(this.icon, {super.key});

  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 56,
      height: 56,
      decoration: BoxDecoration(
        color: AppColors.secondaryFixed,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Icon(icon, color: AppColors.secondary, size: 30),
    );
  }
}

class _UploadedLabel extends StatelessWidget {
  const _UploadedLabel();

  @override
  Widget build(BuildContext context) {
    return const Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.check_circle_rounded, color: AppColors.success, size: 18),
        SizedBox(width: 6),
        Text(
          'Uploaded',
          style: TextStyle(
            color: AppColors.success,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}

Future<void> _showUploadSourceSheet(
  BuildContext context, {
  required Future<void> Function() onCamera,
  required Future<void> Function() onGallery,
}) async {
  final source = await showModalBottomSheet<ImageSource>(
    context: context,
    showDragHandle: true,
    builder: (context) => SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            leading: const Icon(Icons.photo_camera_outlined),
            title: const Text('Take photo'),
            onTap: () => Navigator.of(context).pop(ImageSource.camera),
          ),
          ListTile(
            leading: const Icon(Icons.photo_library_outlined),
            title: const Text('Choose from gallery'),
            onTap: () => Navigator.of(context).pop(ImageSource.gallery),
          ),
        ],
      ),
    ),
  );

  if (!context.mounted || source == null) return;
  if (source == ImageSource.camera) {
    await onCamera();
  } else {
    await onGallery();
  }
}
