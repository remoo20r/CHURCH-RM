import 'package:flutter/material.dart';

/// عنصر داخل القسم (كتاب أو مرحلة أو خدمة فرعية)
class SectionItem {
  final String title;
  final String subtitle;
  final IconData icon;

  const SectionItem({
    required this.title,
    required this.subtitle,
    required this.icon,
  });
}

/// قسم رئيسي في الصفحة الرئيسية
class AppSection {
  final String title;
  final String description;
  final IconData icon;
  final Color color;
  final List<SectionItem> items;

  const AppSection({
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
    required this.items,
  });
}

/// بيانات مبدئية (Placeholder) — هنربطها بمحتوى حقيقي وقاعدة بيانات لاحقًا.
const List<AppSection> kSections = [
  AppSection(
    title: 'الكتاب المقدس',
    description: 'العهد القديم والجديد',
    icon: Icons.menu_book_rounded,
    color: Color(0xFF213A57),
    items: [
      SectionItem(
        title: 'العهد القديم',
        subtitle: '٣٩ سِفرًا',
        icon: Icons.auto_stories_rounded,
      ),
      SectionItem(
        title: 'العهد الجديد',
        subtitle: '٢٧ سِفرًا',
        icon: Icons.auto_stories_rounded,
      ),
      SectionItem(
        title: 'خطة قراءة يومية',
        subtitle: 'قريبًا',
        icon: Icons.event_note_rounded,
      ),
    ],
  ),
  AppSection(
    title: 'القداس',
    description: 'كتب وطقس القداس الإلهي',
    icon: Icons.church_rounded,
    color: Color(0xFF6E1423),
    items: [
      SectionItem(
        title: 'الأجبية',
        subtitle: 'صلوات السواعي',
        icon: Icons.access_time_rounded,
      ),
      SectionItem(
        title: 'القطمارس',
        subtitle: 'قراءات اليوم',
        icon: Icons.import_contacts_rounded,
      ),
      SectionItem(
        title: 'الخولاجي',
        subtitle: 'طقس القداس',
        icon: Icons.local_library_rounded,
      ),
      SectionItem(
        title: 'الألحان',
        subtitle: 'قريبًا',
        icon: Icons.music_note_rounded,
      ),
    ],
  ),
  AppSection(
    title: 'مدارس الأحد',
    description: 'كل المراحل السنية',
    icon: Icons.groups_rounded,
    color: Color(0xFF1E6B52),
    items: [
      SectionItem(
        title: 'حضانة',
        subtitle: 'ما قبل المدرسة',
        icon: Icons.child_care_rounded,
      ),
      SectionItem(
        title: 'ابتدائي',
        subtitle: 'المرحلة الابتدائية',
        icon: Icons.school_rounded,
      ),
      SectionItem(
        title: 'إعدادي',
        subtitle: 'المرحلة الإعدادية',
        icon: Icons.school_rounded,
      ),
      SectionItem(
        title: 'ثانوي',
        subtitle: 'المرحلة الثانوية',
        icon: Icons.school_rounded,
      ),
      SectionItem(
        title: 'جامعة',
        subtitle: 'خدمة الجامعة',
        icon: Icons.cast_for_education_rounded,
      ),
    ],
  ),
  AppSection(
    title: 'المكتبة',
    description: 'كتب الآباء والمراجع',
    icon: Icons.local_library_rounded,
    color: Color(0xFF7A4E1D),
    items: [
      SectionItem(
        title: 'كتب الآباء',
        subtitle: 'قريبًا',
        icon: Icons.book_rounded,
      ),
      SectionItem(
        title: 'السنكسار',
        subtitle: 'سِيَر القديسين',
        icon: Icons.calendar_month_rounded,
      ),
      SectionItem(
        title: 'العقيدة والتعليم',
        subtitle: 'قريبًا',
        icon: Icons.lightbulb_rounded,
      ),
    ],
  ),
];
