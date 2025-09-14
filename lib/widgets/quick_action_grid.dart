import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../constants/app_colors.dart';
import '../constants/app_strings.dart';

class QuickActionGrid extends StatelessWidget {
  const QuickActionGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppColors.grey300.withValues(alpha: 0.5),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            AppStrings.quickActions,
            style: Theme.of(
              context,
            ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 4,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            childAspectRatio: 1,
            children: [
              _buildQuickAction(
                context,
                AppStrings.sendMoney,
                Icons.send,
                AppColors.primary,
                () => context.go('/send-money'),
              ),
              _buildQuickAction(
                context,
                AppStrings.receiveMoney,
                Icons.call_received,
                AppColors.secondary,
                () => context.go('/receive-money'),
              ),
              _buildQuickAction(
                context,
                AppStrings.scanQR,
                Icons.qr_code_scanner,
                AppColors.accent,
                () => context.go('/scan-qr'),
              ),
              _buildQuickAction(
                context,
                AppStrings.myQR,
                Icons.qr_code,
                AppColors.info,
                () {
                  // TODO: Implement My QR screen
                },
              ),
              _buildQuickAction(
                context,
                AppStrings.addMoney,
                Icons.add_circle,
                AppColors.success,
                () {
                  context.go('/add-money');
                },
              ),
              _buildQuickAction(
                context,
                AppStrings.withdrawMoney,
                Icons.remove_circle,
                AppColors.warning,
                () {
                  context.go('/withdraw-money');
                },
              ),
              _buildQuickAction(
                context,
                AppStrings.payBills,
                Icons.receipt,
                AppColors.error,
                () {
                  // TODO: Implement pay bills
                },
              ),
              _buildQuickAction(
                context,
                AppStrings.offers,
                Icons.local_offer,
                AppColors.accent,
                () {
                  // TODO: Implement offers
                },
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildQuickAction(
    BuildContext context,
    String title,
    IconData icon,
    Color color,
    VoidCallback onTap,
  ) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withValues(alpha: 0.3), width: 1),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(icon, color: color, size: 20),
            ),
            const SizedBox(height: 8),
            Text(
              title,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: color,
                fontWeight: FontWeight.w600,
                fontSize: 10,
              ),
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
