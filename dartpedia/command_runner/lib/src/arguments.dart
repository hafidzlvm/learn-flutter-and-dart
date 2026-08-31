enum OptionType { flag, option }

// abstract, which means it serves as a base class that other classes can extend, but it can't be instantiated on its own.
abstract class Argument {
  String get name;
  String? get help;

  // In the case of flags, the default value is a bool.
  // In other options and commands, the default value is a String.
  // NB: flags are just Option objects that don't take arguments
  Object? get defaultValue;
  String? get valueHelp;

  String get usage;
}

class Option extends Argument {
  Option(
    this.name, 
    {
    required this.type,
    this.help,
    this.abbr,
    this.defaultValue,
    this.valueHelp,
    }
  );

  @override
  final String name;

  final OptionType type;

  @override
  final String? help;

  final String? abbr;

  @override
  final Object? defaultValue;

  @override
  final String? valueHelp;

  @override
  String get usage {
    if (abbr != null) {
      return '-$abbr,--$name: $help';
    }

    return '--$name: $help';
  }
}

abstract class Commands extends Argument {
  @override
  String get name;

  String get description;

  bool get requiresArgument => false;
}