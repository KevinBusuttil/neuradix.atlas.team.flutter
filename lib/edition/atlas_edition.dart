import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'edition_defaults.dart';

enum AtlasEdition {
  solo,
  team;

  String get title =>
      this == solo ? 'Neuradix Atlas Solo' : 'Neuradix Atlas Team';
}

const compiledEdition =
    atlasDefaultEdition == 'team' ? AtlasEdition.team : AtlasEdition.solo;

/// Fixed by the application repository, independent of a book's permissions
/// or the optional Owner/Accountant presentation preference.
final atlasEditionProvider = Provider<AtlasEdition>((ref) => compiledEdition);
