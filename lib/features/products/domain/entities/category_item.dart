import 'package:equatable/equatable.dart';

class CategoryItem extends Equatable {
  const CategoryItem({
    required this.id,
    required this.title,
    required this.iconName,
    required this.colorHex,
  });

  final String id;
  final String title;
  final String iconName;
  final int colorHex;

  @override
  List<Object?> get props => [id, title, iconName, colorHex];
}
