// Which part of a spec a generated file is rendered from, best effort: a
// table of path patterns per archetype, first match wins. It is a hint for
// the reader of an analyzer error ("the flow file: look at options.pages"),
// not a proof.

/// The spec role of module-relative [path] of an [archetype] module, or null.
String? roleOf(String archetype, String path) {
  for (final (pattern, role) in [
    ...(_byArchetype[archetype] ?? const <(RegExp, String)>[]),
    ..._common,
  ]) {
    if (pattern.hasMatch(path)) return role;
  }
  return null;
}

(RegExp, String) _r(String pattern, String role) => (RegExp(pattern), role);

final _common = [
  _r(r'\.feature$', 'bdd'),
  _r(r'^pubspec\.yaml$', 'deps, dev_deps'),
  _r(r'^lib/src/l10n/', 'l10n.strings'),
  _r(r'^lib/src/navigator/', 'navigator'),
  _r(r'^lib/src/di/', 'options.prefix'),
  _r(r'^lib/[a-z0-9_]+\.dart$', 'navigator, options.ids (the barrel)'),
  _r(r'^test/feature/step/', 'bdd (the step\'s usage), options.tests'),
  _r(r'^test/feature/util/', 'navigator, options.tests.env'),
  _r(r'^test/architecture/', 'options.tests.tags'),
  _r(r'^test/', 'options.tests'),
  _r(r'^lib/src/domain/', 'entities, endpoints'),
  _r(r'^lib/src/flow/', 'options (the flow)'),
  _r(r'^lib/src/presentation/', 'options (the page)'),
];

final _byArchetype = <String, List<(RegExp, String)>>{
  'list_detail': [
    _r(r'^lib/src/domain/model/', 'entities, options.mappers, options.ids'),
    _r(r'^lib/src/domain/', 'entities, endpoints, options.list'),
    _r(r'^lib/src/flow/', 'options.list.filters, options.preview'),
    _r(r'^lib/src/presentation/bloc/', 'options.list, options.preview'),
    _r(r'^lib/src/presentation/', 'options.list, options.preview.sections'),
  ],
  'section_detail': [
    _r(r'^lib/src/domain/model/', 'entities, options.ids, options.dto'),
    _r(
      r'^lib/src/domain/api/',
      'options.item_path, options.related, options.favourite_path',
    ),
    _r(r'^lib/src/domain/repository/', 'options.item_path, options.related'),
    _r(r'^lib/src/flow/', 'options.cover, options.analytics, options.prefix'),
    _r(
      r'^lib/src/presentation/bloc/',
      'options.opens, options.related, options.cover',
    ),
    _r(r'^lib/src/presentation/', 'options.opens, entities'),
  ],
  'search': [
    _r(r'^lib/src/domain/', 'options.skeleton, entities, endpoints'),
    _r(r'^lib/src/presentation/bloc/', 'options.facets, options.paging'),
    _r(r'^lib/src/presentation/', 'options.facets, options.skeleton'),
  ],
  'dashboard': [
    _r(r'^lib/src/presentation/bloc/', 'options.sections'),
    _r(r'^lib/src/flow/', 'options.sections, options.detail, options.flags'),
    _r(r'^lib/src/presentation/', 'options.sections, options.flags'),
  ],
  'form_wizard': [
    _r(r'^lib/src/presentation/bloc/', 'options.steps, options.fields'),
    _r(r'^lib/src/flow/', 'options.steps'),
    _r(r'^lib/src/presentation/', 'options.steps, options.fields'),
  ],
  'settings': [
    _r(r'^lib/src/flow/.*_flow_state\.dart$', 'options.flow_state'),
    _r(r'^lib/src/flow/', 'options.pages, options.prefix'),
    _r(r'^lib/src/domain/', 'options.analytics_file, options.pages'),
    _r(
      r'^lib/src/presentation/widget/settings_spacing\.dart$',
      'options.spacing',
    ),
    _r(
      r'^lib/src/presentation/',
      'options.skeleton, options.pages, options.body_key',
    ),
    _r(r'^test/feature/step/', 'bdd, options.open_step, options.skeleton'),
  ],
};
