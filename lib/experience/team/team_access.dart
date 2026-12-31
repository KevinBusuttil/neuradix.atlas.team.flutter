import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../platform/core/mercantis_core.dart';
import '../../platform/core_ui/mercantis_core_ui.dart';

/// Presentation follows the installed metadata, never the Owner/Accountant
/// preference. Unknown/loading permission information grants nothing.
class TeamAccess {
  const TeamAccess({this.operations = const {}, this.fields = const {}});
  final Map<String, Set<String>> operations;
  final Map<String, Set<String>> fields;

  bool can(String type, String operation) =>
      operations[type]?.contains(operation) ?? false;
  bool read(String type) => can(type, 'read');
  bool readFields(String type, Iterable<String> names) =>
      read(type) &&
      names.every((name) => fields[type]?.contains(name) ?? false);

  factory TeamAccess.fromMetadata(Iterable<DocType> types, Set<String> roles) {
    const engine = PermissionEngine();
    return TeamAccess(
      operations: {
        for (final type in types)
          type.id: {
            for (final op in DocumentOperation.values)
              if (engine.canPerform(operation: op, on: type, userRoles: roles))
                op.name,
          },
      },
      fields: {
        for (final type in types)
          type.id: {
            for (final field in type.fields)
              if (engine.canAccessField(
                  fieldKey: field.key,
                  on: type,
                  userRoles: roles,
                  operation: FieldOperation.read))
                field.key,
          },
      },
    );
  }
}

final teamAccessProvider = FutureProvider<TeamAccess>((ref) async {
  final user = ref.watch(currentUserProvider);
  final registry = await ref.watch(metadataRegistryProvider.future);
  return TeamAccess.fromMetadata(await registry.all(), user.roles);
});
