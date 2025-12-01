enum TodoFilter {
  all,
  completed,
  uncompleted,
}

extension TodoFilterExtension on TodoFilter {
  String get label {
    switch (this) {
      case TodoFilter.all:
        return 'All';
      case TodoFilter.completed:
        return 'Completed';
      case TodoFilter.uncompleted:
        return 'Uncompleted';
    }
  }
}



